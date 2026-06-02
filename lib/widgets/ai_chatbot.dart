import 'dart:convert';

import 'package:flutter/material.dart';
import 'package:http/http.dart' as http;
import 'package:shared_preferences/shared_preferences.dart';

import '../screens/workers_screen.dart';

enum _ConversationStep {
  idle,
  waitingForWorker,
  waitingForDate,
  waitingForTime,
  waitingForAddress,
  waitingForDescription,
  confirmingBooking,
}

class _BookingDraft {
  String? profession;
  Map<String, dynamic>? worker;
  DateTime? date;
  String? address;
  String? description;

  void clear() {
    profession = null;
    worker = null;
    date = null;
    address = null;
    description = null;
  }
}

class _ParsedDateTime {
  const _ParsedDateTime({required this.value, required this.hasTime});

  final DateTime value;
  final bool hasTime;
}

class AIChatbot extends StatefulWidget {
  const AIChatbot({super.key});

  @override
  State<AIChatbot> createState() => _AIChatbotState();
}

class _AIChatbotState extends State<AIChatbot> {
  static const String _apiBaseUrl = 'http://127.0.0.1:5023/api';

  final controller = TextEditingController();
  final List<Map<String, dynamic>> messages = [];
  final _BookingDraft _bookingDraft = _BookingDraft();

  bool isOpen = false;
  bool _isThinking = false;
  String userName = 'Korisnik';
  _ConversationStep _conversationStep = _ConversationStep.idle;
  List<Map<String, dynamic>> _suggestedWorkers = [];

  final Map<String, List<String>> _professionAliases = const {
    'Električar': [
      'elektr',
      'struj',
      'osigurac',
      'utičnic',
      'uticnic',
      'rasvjet',
      'prekidac',
      'instalacij',
    ],
    'Vodoinstalater': [
      'vodoinstal',
      'vod',
      'cijev',
      'slavin',
      'wc',
      'bojler',
      'kupatil',
      'curi',
    ],
    'Moler': ['moler', 'farban', 'krecen', 'krečen', 'zid', 'bojen'],
    'Keramičar': ['keram', 'ploc', 'ploč', 'kupatil', 'fuga'],
    'Serviser klima': ['klima', 'servis klima', 'hlad', 'grijanj'],
    'Stolar': ['stolar', 'namjestaj', 'namještaj', 'vrata', 'ormar', 'kuhinj'],
  };

  @override
  void initState() {
    super.initState();
    loadUser();
  }

  @override
  void dispose() {
    controller.dispose();
    super.dispose();
  }

  Future<void> loadUser() async {
    final prefs = await SharedPreferences.getInstance();
    final fullName = prefs.getString('fullName');

    setState(() {
      userName = (fullName == null || fullName.trim().isEmpty)
          ? 'Korisnik'
          : fullName.trim();
      messages.clear();
      messages.add({
        'isBot': true,
        'text':
            'Zdravo $userName! Ja sam Majstorluk asistent. Mogu pomoći oko pronalaska majstora, rezervacije termina, cijena, hitnih situacija ili opštih pitanja.',
      });
    });
  }

  Future<void> sendMessage() async {
    final text = controller.text.trim();
    if (text.isEmpty || _isThinking) return;

    setState(() {
      messages.add({'isBot': false, 'text': text});
      _isThinking = true;
    });

    controller.clear();

    try {
      await _handleUserMessage(text);
    } finally {
      if (mounted) {
        setState(() {
          _isThinking = false;
        });
      }
    }
  }

  Future<void> _handleUserMessage(String text) async {
    final normalized = _normalize(text);

    if (_isCancelMessage(normalized)) {
      _resetBooking();
      _addBotMessage(
        'U redu, poništio sam trenutni zahtjev. Možete mi napisati šta dalje treba, npr. "treba mi električar sutra u 10".',
      );
      return;
    }

    if (_conversationStep != _ConversationStep.idle) {
      await _continueBookingFlow(text);
      return;
    }

    final profession = _detectProfession(text);
    final wantsBooking = _wantsBooking(normalized);

    if (wantsBooking) {
      await _startBookingFlow(text, profession);
      return;
    }

    if (profession != null) {
      _addBotMessage(
        'Naravno. Otvaram listu za: $profession. Tamo možete filtrirati po gradu, ocjeni i pogledati profile prije rezervacije.',
      );
      _openWorkersScreen(profession: profession);
      return;
    }

    _addBotMessage(_answerGeneralQuestion(text));
  }

  Future<void> _startBookingFlow(
    String text,
    String? detectedProfession,
  ) async {
    _bookingDraft.clear();
    _bookingDraft.profession = detectedProfession;

    final parsedDate = _extractDateTime(text);
    if (parsedDate != null) {
      _bookingDraft.date = parsedDate.value;
    }

    final address = _extractAddress(text);
    if (address != null) {
      _bookingDraft.address = address;
    }

    List<Map<String, dynamic>> workers;
    try {
      workers = await _fetchWorkers();
    } catch (_) {
      _addBotMessage(
        'Trenutno ne mogu dohvatiti listu majstora. Provjerite da li je backend pokrenut na portu 5023 pa pokušajte ponovo.',
      );
      _resetBooking();
      return;
    }

    final worker = _findWorkerFromText(text, workers);
    if (worker != null) {
      _bookingDraft.worker = worker;
      _bookingDraft.profession = worker['profession']?.toString();
      _askForNextMissingBookingField(parsedDateHasTime: parsedDate?.hasTime);
      return;
    }

    if (detectedProfession == null) {
      _conversationStep = _ConversationStep.waitingForWorker;
      _suggestedWorkers = workers.take(5).toList();
      _addBotMessage(
        'Može. Kojeg majstora ili koju struku želite? Napišite npr. "električar", "vodoinstalater" ili ime majstora ako ga već znate.',
      );
      return;
    }

    final professionWorkers = _workersForProfession(
      workers,
      detectedProfession,
    );
    if (professionWorkers.isEmpty) {
      _addBotMessage(
        'Za struku "$detectedProfession" trenutno ne vidim dostupne majstore. Mogu otvoriti pretragu da provjerite ručno.',
      );
      _openWorkersScreen(profession: detectedProfession);
      _resetBooking();
      return;
    }

    if (professionWorkers.length == 1) {
      _bookingDraft.worker = professionWorkers.first;
      _askForNextMissingBookingField(parsedDateHasTime: parsedDate?.hasTime);
      return;
    }

    _conversationStep = _ConversationStep.waitingForWorker;
    _suggestedWorkers = _sortWorkersByRating(
      professionWorkers,
    ).take(5).toList();
    _addBotMessage(
      'Našao sam više majstora za "$detectedProfession". Koga želite rezervisati?\n\n${_formatWorkerOptions(_suggestedWorkers)}\n\nMožete napisati broj ili ime.',
    );
  }

  Future<void> _continueBookingFlow(String text) async {
    switch (_conversationStep) {
      case _ConversationStep.waitingForWorker:
        await _handleWorkerChoice(text);
        break;
      case _ConversationStep.waitingForDate:
        _handleDateChoice(text);
        break;
      case _ConversationStep.waitingForTime:
        _handleTimeChoice(text);
        break;
      case _ConversationStep.waitingForAddress:
        _bookingDraft.address = _looksLikeSkip(text) ? 'Nije uneseno' : text;
        _conversationStep = _ConversationStep.waitingForDescription;
        _addBotMessage(
          'Kratko mi opišite posao. Na primjer: "zamjena utičnice", "curi cijev ispod sudopera" ili "krečenje dnevne sobe".',
        );
        break;
      case _ConversationStep.waitingForDescription:
        _bookingDraft.description = _looksLikeSkip(text)
            ? 'Rezervacija preko AI asistenta'
            : text;
        _conversationStep = _ConversationStep.confirmingBooking;
        _addBotMessage(_bookingSummary());
        break;
      case _ConversationStep.confirmingBooking:
        if (_isPositive(text)) {
          await _createBooking();
        } else if (_isNegative(text)) {
          _resetBooking();
          _addBotMessage(
            'Nema problema. Rezervacija nije poslana. Napišite ponovo kada želite izmijeniti termin ili majstora.',
          );
        } else {
          _addBotMessage(
            'Samo mi potvrdite sa "da" da pošaljem rezervaciju ili "ne" da je otkažem.',
          );
        }
        break;
      case _ConversationStep.idle:
        break;
    }
  }

  Future<void> _handleWorkerChoice(String text) async {
    Map<String, dynamic>? worker = _findWorkerInSuggestions(text);

    if (worker == null) {
      try {
        final workers = await _fetchWorkers();
        worker = _findWorkerFromText(text, workers);

        final profession = _detectProfession(text);
        if (worker == null && profession != null) {
          final matches = _workersForProfession(workers, profession);
          if (matches.length == 1) {
            worker = matches.first;
          } else if (matches.isNotEmpty) {
            _bookingDraft.profession = profession;
            _suggestedWorkers = _sortWorkersByRating(matches).take(5).toList();
            _addBotMessage(
              'Može, za "$profession" imam ove opcije:\n\n${_formatWorkerOptions(_suggestedWorkers)}\n\nNapišite broj ili ime majstora.',
            );
            return;
          }
        }
      } catch (_) {
        _addBotMessage(
          'Ne mogu trenutno dohvatiti majstore. Pokušajte ponovo malo kasnije.',
        );
        return;
      }
    }

    if (worker == null) {
      _addBotMessage(
        'Nisam siguran kojeg majstora mislite. Napišite ime majstora ili odaberite broj iz liste:\n\n${_formatWorkerOptions(_suggestedWorkers)}',
      );
      return;
    }

    _bookingDraft.worker = worker;
    _bookingDraft.profession = worker['profession']?.toString();
    _askForNextMissingBookingField();
  }

  void _handleDateChoice(String text) {
    final parsedDate = _extractDateTime(text);
    if (parsedDate == null) {
      _addBotMessage(
        'Nisam uspio pročitati datum. Možete napisati npr. "sutra u 10", "15.06. u 14:30" ili "ponedjeljak u 9".',
      );
      return;
    }

    _bookingDraft.date = parsedDate.value;
    if (!parsedDate.hasTime) {
      _conversationStep = _ConversationStep.waitingForTime;
      _addBotMessage('Koje vrijeme vam odgovara za taj datum?');
      return;
    }

    _askForNextMissingBookingField(parsedDateHasTime: true);
  }

  void _handleTimeChoice(String text) {
    final date = _bookingDraft.date;
    if (date == null) {
      _conversationStep = _ConversationStep.waitingForDate;
      _addBotMessage('Napišite datum i vrijeme termina.');
      return;
    }

    final time = _extractTime(text);
    if (time == null) {
      _addBotMessage(
        'Nisam siguran koje vrijeme želite. Napišite npr. "10", "14:30" ili "u 9".',
      );
      return;
    }

    _bookingDraft.date = DateTime(
      date.year,
      date.month,
      date.day,
      time.$1,
      time.$2,
    );
    _askForNextMissingBookingField(parsedDateHasTime: true);
  }

  void _askForNextMissingBookingField({bool? parsedDateHasTime}) {
    final worker = _bookingDraft.worker;
    if (worker == null) {
      _conversationStep = _ConversationStep.waitingForWorker;
      _addBotMessage('Kojeg majstora želite rezervisati?');
      return;
    }

    if (_bookingDraft.date == null) {
      _conversationStep = _ConversationStep.waitingForDate;
      _addBotMessage(
        'Odlično, odabrali ste ${worker['fullName']}. Koji datum i vrijeme želite?',
      );
      return;
    }

    if (parsedDateHasTime == false) {
      _conversationStep = _ConversationStep.waitingForTime;
      _addBotMessage('Imam datum. Koje vrijeme želite za termin?');
      return;
    }

    if (_bookingDraft.address == null) {
      _conversationStep = _ConversationStep.waitingForAddress;
      _addBotMessage(
        'Koja je adresa ili lokacija posla? Ako ne želite unositi adresu sada, napišite "preskoči".',
      );
      return;
    }

    if (_bookingDraft.description == null) {
      _conversationStep = _ConversationStep.waitingForDescription;
      _addBotMessage(
        'Kratko opišite šta treba uraditi. Ako nemate detalje, napišite "preskoči".',
      );
      return;
    }

    _conversationStep = _ConversationStep.confirmingBooking;
    _addBotMessage(_bookingSummary());
  }

  Future<void> _createBooking() async {
    final worker = _bookingDraft.worker;
    final date = _bookingDraft.date;
    if (worker == null || date == null) {
      _resetBooking();
      _addBotMessage(
        'Nedostaje mi dio podataka za rezervaciju. Hajde da krenemo ponovo.',
      );
      return;
    }

    final prefs = await SharedPreferences.getInstance();
    final userId = prefs.getInt('userId') ?? 1;
    final url = Uri.parse('$_apiBaseUrl/Booking/create');

    try {
      final response = await http.post(
        url,
        headers: {'Content-Type': 'application/json'},
        body: jsonEncode({
          'userId': userId,
          'workerProfileId': worker['id'],
          'date': date.toIso8601String(),
          'description':
              _bookingDraft.description ?? 'Rezervacija preko AI asistenta',
          'address': _bookingDraft.address ?? 'Nije uneseno',
          'serviceType':
              worker['profession'] ?? _bookingDraft.profession ?? 'Usluga',
        }),
      );

      if (response.statusCode == 200 || response.statusCode == 201) {
        await _trackWorkerBooking(worker['id']);
        _addBotMessage(
          'Rezervacija je poslana za ${worker['fullName']} (${_formatDate(date)}). Majstor će dobiti podatke o terminu i opisu posla.',
        );
        _resetBooking();
      } else {
        _addBotMessage(
          'Backend je odbio rezervaciju (status ${response.statusCode}). Provjerite podatke ili pokušajte ponovo.',
        );
      }
    } catch (_) {
      _addBotMessage(
        'Ne mogu poslati rezervaciju jer nema konekcije sa backendom. Provjerite da li API radi na portu 5023.',
      );
    }
  }

  Future<void> _trackWorkerBooking(dynamic workerId) async {
    try {
      await http.post(Uri.parse('$_apiBaseUrl/Worker/booking/$workerId'));
    } catch (_) {
      // Rezervacija je već kreirana; tracking klik nije kritičan.
    }
  }

  Future<List<Map<String, dynamic>>> _fetchWorkers() async {
    final response = await http.get(Uri.parse('$_apiBaseUrl/Worker/all'));
    if (response.statusCode != 200) {
      throw Exception('Worker API returned ${response.statusCode}');
    }

    final decoded = jsonDecode(response.body);
    if (decoded is! List) return [];

    return decoded
        .whereType<Map>()
        .map((worker) => Map<String, dynamic>.from(worker))
        .toList();
  }

  String _answerGeneralQuestion(String text) {
    final normalized = _normalize(text);

    if (_containsAny(normalized, [
      'cao',
      'zdravo',
      'pozdrav',
      'dobar dan',
      'hej',
    ])) {
      return 'Zdravo! Recite mi šta vam treba: mogu pronaći majstora, otvoriti pretragu ili pomoći da rezervišete termin.';
    }

    if (_containsAny(normalized, ['hvala', 'fala', 'super', 'odlicno'])) {
      return 'Nema na čemu. Tu sam ako želite pronaći majstora ili završiti rezervaciju.';
    }

    if (_containsAny(normalized, [
      'kako radi',
      'kako funkcionise',
      'kako funkcioniše',
    ])) {
      return 'Platforma radi jednostavno: kažete koju uslugu trebate, ja predložim majstore, vi izaberete termin i pošaljete rezervaciju. Profile možete provjeriti po ocjeni, lokaciji i recenzijama.';
    }

    if (_containsAny(normalized, [
      'cijena',
      'cijene',
      'koliko kosta',
      'koliko košta',
    ])) {
      return 'Tačna cijena zavisi od obima posla, lokacije i materijala. Najbolje je u opisu rezervacije napisati šta tačno treba uraditi, pa majstor može dati realnu procjenu.';
    }

    if (_containsAny(normalized, [
      'hitno',
      'odmah',
      'curi voda',
      'nema struje',
      'iskra',
    ])) {
      return 'Ako je hitno ili opasno, prvo isključite vodu/struju ako to možete sigurno uraditi. Zatim mi napišite struku i lokaciju, npr. "hitno električar Sarajevo", pa ću vas usmjeriti na majstore.';
    }

    if (_containsAny(normalized, ['recenz', 'ocjen', 'pouzdan', 'siguran'])) {
      return 'Prije rezervacije pogledajte profil majstora, ocjenu, broj završenih poslova i recenzije. Ako niste sigurni, mogu otvoriti listu majstora za traženu struku.';
    }

    if (_containsAny(normalized, ['moje rezervacije', 'rezervacije'])) {
      return 'Pregled rezervacija još nije povezan u ovom chatu. Za sada mogu pomoći da napravite novu rezervaciju ili pronađete majstora.';
    }

    if (_containsAny(normalized, ['ko si', 'sta si', 'šta si', 'ai', 'bot'])) {
      return 'Ja sam AI asistent za Majstorluk. Nisam pravi čovjek, ali mogu voditi razgovor, prepoznati šta tražite i pomoći oko pronalaska ili rezervacije majstora.';
    }

    return 'Mogu pokušati pomoći. Ako se pitanje odnosi na majstore, napišite struku, grad, ime majstora ili termin. Primjeri: "treba mi električar sutra u 10", "pronađi vodoinstalatera u Sarajevu" ili "koliko bi mogla koštati zamjena slavine".';
  }

  String? _detectProfession(String text) {
    final normalized = _normalize(text);

    for (final entry in _professionAliases.entries) {
      for (final alias in entry.value) {
        if (normalized.contains(_normalize(alias))) {
          return entry.key;
        }
      }
    }

    return null;
  }

  List<Map<String, dynamic>> _workersForProfession(
    List<Map<String, dynamic>> workers,
    String profession,
  ) {
    return workers.where((worker) {
      final workerProfession = worker['profession']?.toString() ?? '';
      return _normalize(workerProfession).contains(_normalize(profession)) ||
          _normalize(profession).contains(_normalize(workerProfession));
    }).toList();
  }

  Map<String, dynamic>? _findWorkerFromText(
    String text,
    List<Map<String, dynamic>> workers,
  ) {
    final normalized = _normalize(text);
    Map<String, dynamic>? partialMatch;

    for (final worker in workers) {
      final name = worker['fullName']?.toString() ?? '';
      final normalizedName = _normalize(name);
      if (normalizedName.isEmpty) continue;

      if (normalized.contains(normalizedName)) {
        return worker;
      }

      final nameParts = normalizedName
          .split(' ')
          .where((part) => part.length >= 3)
          .toList();
      final matchedParts = nameParts.where(normalized.contains).length;
      if (nameParts.isNotEmpty &&
          matchedParts >= nameParts.length.clamp(1, 2)) {
        partialMatch ??= worker;
      }
    }

    return partialMatch;
  }

  Map<String, dynamic>? _findWorkerInSuggestions(String text) {
    final selectedNumber = int.tryParse(text.trim());
    if (selectedNumber != null &&
        selectedNumber >= 1 &&
        selectedNumber <= _suggestedWorkers.length) {
      return _suggestedWorkers[selectedNumber - 1];
    }

    return _findWorkerFromText(text, _suggestedWorkers);
  }

  List<Map<String, dynamic>> _sortWorkersByRating(
    List<Map<String, dynamic>> workers,
  ) {
    final sorted = [...workers];
    sorted.sort((a, b) {
      final ratingA = double.tryParse(a['rating']?.toString() ?? '') ?? 0;
      final ratingB = double.tryParse(b['rating']?.toString() ?? '') ?? 0;
      return ratingB.compareTo(ratingA);
    });
    return sorted;
  }

  _ParsedDateTime? _extractDateTime(String text) {
    final normalized = _normalize(text);
    final now = DateTime.now();
    DateTime? date;

    if (normalized.contains('prekosutra')) {
      date = now.add(const Duration(days: 2));
    } else if (normalized.contains('sutra')) {
      date = now.add(const Duration(days: 1));
    } else if (normalized.contains('danas')) {
      date = now;
    } else {
      date = _extractExplicitDate(text) ?? _extractWeekday(normalized, now);
    }

    if (date == null && normalized.contains('vikend')) {
      date = _nextWeekday(now, DateTime.saturday);
    }

    if (date == null) return null;

    final time = _extractTime(text);
    final hour = time?.$1 ?? 9;
    final minute = time?.$2 ?? 0;

    return _ParsedDateTime(
      value: DateTime(date.year, date.month, date.day, hour, minute),
      hasTime: time != null,
    );
  }

  DateTime? _extractExplicitDate(String text) {
    final now = DateTime.now();

    final isoMatch = RegExp(
      r'\b(\d{4})[-/.](\d{1,2})[-/.](\d{1,2})\b',
    ).firstMatch(text);
    if (isoMatch != null) {
      return _safeDate(
        int.parse(isoMatch.group(1)!),
        int.parse(isoMatch.group(2)!),
        int.parse(isoMatch.group(3)!),
      );
    }

    final localMatch = RegExp(
      r'\b(\d{1,2})[./-](\d{1,2})(?:[./-](\d{2,4}))?\.?\b',
    ).firstMatch(text);
    if (localMatch == null) return null;

    final day = int.parse(localMatch.group(1)!);
    final month = int.parse(localMatch.group(2)!);
    var year = localMatch.group(3) == null
        ? now.year
        : int.parse(localMatch.group(3)!);
    if (year < 100) year += 2000;

    var date = _safeDate(year, month, day);
    if (date != null && date.isBefore(DateTime(now.year, now.month, now.day))) {
      date = _safeDate(year + 1, month, day);
    }

    return date;
  }

  DateTime? _safeDate(int year, int month, int day) {
    try {
      final date = DateTime(year, month, day);
      if (date.year == year && date.month == month && date.day == day) {
        return date;
      }
    } catch (_) {
      return null;
    }
    return null;
  }

  DateTime? _extractWeekday(String normalized, DateTime now) {
    const weekdays = {
      'ponedjeljak': DateTime.monday,
      'ponedeljak': DateTime.monday,
      'utorak': DateTime.tuesday,
      'srijeda': DateTime.wednesday,
      'sreda': DateTime.wednesday,
      'cetvrtak': DateTime.thursday,
      'petak': DateTime.friday,
      'subota': DateTime.saturday,
      'nedjelja': DateTime.sunday,
      'nedelja': DateTime.sunday,
    };

    for (final entry in weekdays.entries) {
      if (normalized.contains(entry.key)) {
        return _nextWeekday(now, entry.value);
      }
    }

    return null;
  }

  DateTime _nextWeekday(DateTime from, int weekday) {
    var daysToAdd = weekday - from.weekday;
    if (daysToAdd <= 0) daysToAdd += 7;
    return from.add(Duration(days: daysToAdd));
  }

  (int, int)? _extractTime(String text) {
    final normalized = _normalize(text);
    final patterns = [
      RegExp(r'\b(?:u|oko|od)\s*(\d{1,2})(?::(\d{2}))?\s*(?:h|sati)?\b'),
      RegExp(r'\b(\d{1,2}):(\d{2})\b'),
      RegExp(r'\b(\d{1,2})\s*h\b'),
      RegExp(r'\b(\d{1,2})\s*sati\b'),
    ];

    for (final pattern in patterns) {
      final match = pattern.firstMatch(normalized);
      if (match == null) continue;

      final hour = int.tryParse(match.group(1) ?? '');
      final minute = int.tryParse(
        match.groupCount >= 2 ? (match.group(2) ?? '0') : '0',
      );

      if (hour == null || minute == null) continue;
      if (hour < 0 || hour > 23 || minute < 0 || minute > 59) continue;

      return (hour, minute);
    }

    final plainHour = int.tryParse(normalized.trim());
    if (plainHour != null && plainHour >= 0 && plainHour <= 23) {
      return (plainHour, 0);
    }

    return null;
  }

  String? _extractAddress(String text) {
    final match = RegExp(
      r'\b(?:adresa|lokacija)\s*[:\-]?\s*(.+)$',
      caseSensitive: false,
    ).firstMatch(text);

    final value = match?.group(1)?.trim();
    if (value == null || value.length < 4) return null;
    return value;
  }

  String _bookingSummary() {
    final worker = _bookingDraft.worker;
    final date = _bookingDraft.date;

    return 'Da potvrdim rezervaciju:\n\n'
        'Majstor: ${worker?['fullName'] ?? 'Nije odabran'}\n'
        'Usluga: ${worker?['profession'] ?? _bookingDraft.profession ?? 'Nije navedeno'}\n'
        'Termin: ${date == null ? 'Nije naveden' : _formatDate(date)}\n'
        'Adresa: ${_bookingDraft.address ?? 'Nije uneseno'}\n'
        'Opis: ${_bookingDraft.description ?? 'Rezervacija preko AI asistenta'}\n\n'
        'Da li da pošaljem rezervaciju?';
  }

  String _formatWorkerOptions(List<Map<String, dynamic>> workers) {
    if (workers.isEmpty) return 'Nema dostupnih opcija.';

    return workers
        .asMap()
        .entries
        .map((entry) {
          final index = entry.key + 1;
          final worker = entry.value;
          final rating = worker['rating']?.toString() ?? 'bez ocjene';
          final location =
              worker['location']?.toString() ?? 'lokacija nije navedena';
          return '$index. ${worker['fullName']} - $location, ocjena $rating';
        })
        .join('\n');
  }

  String _formatDate(DateTime date) {
    final day = date.day.toString().padLeft(2, '0');
    final month = date.month.toString().padLeft(2, '0');
    final year = date.year.toString();
    final hour = date.hour.toString().padLeft(2, '0');
    final minute = date.minute.toString().padLeft(2, '0');
    return '$day.$month.$year. u $hour:$minute';
  }

  bool _wantsBooking(String normalized) {
    return _containsAny(normalized, [
      'rezervis',
      'rezerv',
      'zakaz',
      'termin',
      'naruci',
      'naruci',
      'hocu majstora',
      'treba mi majstor',
      'poslati majstora',
    ]);
  }

  bool _isCancelMessage(String normalized) {
    return _containsAny(normalized, [
      'odustani',
      'otkazi',
      'otkaži',
      'ponisti',
      'poništi',
      'prekini',
      'cancel',
    ]);
  }

  bool _isPositive(String text) {
    final normalized = _normalize(text);
    return _containsAny(normalized, [
      'da',
      'moze',
      'može',
      'potvrdi',
      'posalji',
      'pošalji',
      'ok',
    ]);
  }

  bool _isNegative(String text) {
    final normalized = _normalize(text);
    return _containsAny(normalized, [
      'ne',
      'nemoj',
      'otkazi',
      'otkaži',
      'stop',
    ]);
  }

  bool _looksLikeSkip(String text) {
    return _containsAny(_normalize(text), [
      'preskoci',
      'preskoči',
      'nemam',
      'ne znam',
      'nije bitno',
    ]);
  }

  bool _containsAny(String value, List<String> needles) {
    return needles.any((needle) => value.contains(_normalize(needle)));
  }

  String _normalize(String value) {
    return value
        .toLowerCase()
        .replaceAll('č', 'c')
        .replaceAll('ć', 'c')
        .replaceAll('š', 's')
        .replaceAll('đ', 'dj')
        .replaceAll('ž', 'z');
  }

  void _resetBooking() {
    _bookingDraft.clear();
    _conversationStep = _ConversationStep.idle;
    _suggestedWorkers = [];
  }

  void _addBotMessage(String text) {
    if (!mounted) return;
    setState(() {
      messages.add({'isBot': true, 'text': text});
    });
  }

  void _openWorkersScreen({String? profession, String? search}) {
    Future.delayed(const Duration(milliseconds: 350), () {
      if (!mounted) return;
      Navigator.push(
        context,
        MaterialPageRoute(
          builder: (_) => WorkersScreen(
            initialProfession: profession,
            initialSearch: search,
          ),
        ),
      );
    });
  }

  @override
  Widget build(BuildContext context) {
    return Positioned(
      bottom: 25,
      right: 25,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.end,
        children: [
          if (isOpen)
            Container(
              width: 370,
              height: 520,
              decoration: BoxDecoration(
                color: const Color(0xFFFCFCFD),
                borderRadius: BorderRadius.circular(24),
                boxShadow: [
                  BoxShadow(
                    color: Colors.black.withOpacity(0.15),
                    blurRadius: 25,
                  ),
                ],
              ),
              child: Column(
                children: [
                  Container(
                    padding: const EdgeInsets.all(18),
                    decoration: const BoxDecoration(
                      gradient: LinearGradient(
                        colors: [Color(0xFF0F172A), Color(0xFF1E293B)],
                      ),
                      borderRadius: BorderRadius.vertical(
                        top: Radius.circular(24),
                      ),
                    ),
                    child: Row(
                      children: [
                        Container(
                          padding: const EdgeInsets.all(10),
                          decoration: BoxDecoration(
                            color: Colors.orange,
                            borderRadius: BorderRadius.circular(14),
                          ),
                          child: const Icon(
                            Icons.support_agent,
                            color: Colors.white,
                          ),
                        ),
                        const SizedBox(width: 14),
                        Expanded(
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              const Text(
                                'Majstorluk AI asistent',
                                style: TextStyle(
                                  color: Colors.white,
                                  fontWeight: FontWeight.bold,
                                  fontSize: 18,
                                ),
                              ),
                              const SizedBox(height: 4),
                              Row(
                                children: [
                                  Container(
                                    width: 10,
                                    height: 10,
                                    decoration: const BoxDecoration(
                                      color: Colors.greenAccent,
                                      shape: BoxShape.circle,
                                    ),
                                  ),
                                  const SizedBox(width: 8),
                                  Text(
                                    _isThinking ? 'Piše odgovor...' : 'Online',
                                    style: const TextStyle(
                                      color: Colors.white70,
                                      fontSize: 13,
                                    ),
                                  ),
                                ],
                              ),
                            ],
                          ),
                        ),
                        IconButton(
                          tooltip: 'Zatvori',
                          onPressed: () {
                            setState(() {
                              isOpen = false;
                            });
                          },
                          icon: const Icon(Icons.close, color: Colors.white),
                        ),
                      ],
                    ),
                  ),
                  Expanded(
                    child: ListView.builder(
                      padding: const EdgeInsets.all(16),
                      itemCount: messages.length,
                      itemBuilder: (context, index) {
                        final msg = messages[index];
                        final isBot = msg['isBot'] == true;

                        return Align(
                          alignment: isBot
                              ? Alignment.centerLeft
                              : Alignment.centerRight,
                          child: Container(
                            margin: const EdgeInsets.only(bottom: 12),
                            padding: const EdgeInsets.all(14),
                            constraints: const BoxConstraints(maxWidth: 260),
                            decoration: BoxDecoration(
                              color: isBot
                                  ? const Color(0xFFF8FAFC)
                                  : Colors.orange,
                              borderRadius: BorderRadius.circular(18),
                            ),
                            child: Text(
                              msg['text'].toString(),
                              style: TextStyle(
                                color: isBot
                                    ? const Color(0xFF0F172A)
                                    : Colors.white,
                                height: 1.5,
                              ),
                            ),
                          ),
                        );
                      },
                    ),
                  ),
                  Container(
                    padding: const EdgeInsets.all(14),
                    decoration: const BoxDecoration(
                      border: Border(top: BorderSide(color: Color(0xFFE2E8F0))),
                    ),
                    child: Row(
                      children: [
                        Expanded(
                          child: TextField(
                            controller: controller,
                            enabled: !_isThinking,
                            onSubmitted: (_) {
                              sendMessage();
                            },
                            decoration: InputDecoration(
                              hintText:
                                  _conversationStep == _ConversationStep.idle
                                  ? 'Napišite šta trebate...'
                                  : 'Odgovorite asistentu...',
                              filled: true,
                              fillColor: const Color(0xFFF1F5F9),
                              border: OutlineInputBorder(
                                borderRadius: BorderRadius.circular(14),
                                borderSide: BorderSide.none,
                              ),
                            ),
                          ),
                        ),
                        const SizedBox(width: 10),
                        GestureDetector(
                          onTap: _isThinking ? null : sendMessage,
                          child: Container(
                            padding: const EdgeInsets.all(14),
                            decoration: BoxDecoration(
                              color: _isThinking ? Colors.grey : Colors.orange,
                              borderRadius: BorderRadius.circular(14),
                            ),
                            child: const Icon(Icons.send, color: Colors.white),
                          ),
                        ),
                      ],
                    ),
                  ),
                ],
              ),
            ),
          const SizedBox(height: 16),
          FloatingActionButton.extended(
            backgroundColor: Colors.orange,
            onPressed: () {
              setState(() {
                isOpen = !isOpen;
              });
            },
            icon: const Icon(Icons.support_agent, color: Colors.white),
            label: const Text(
              'Razgovaraj sa AI',
              style: TextStyle(
                color: Colors.white,
                fontWeight: FontWeight.bold,
              ),
            ),
          ),
        ],
      ),
    );
  }
}
