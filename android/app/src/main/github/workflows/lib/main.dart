import 'dart:async';
import 'dart:io';
import 'dart:typed_data';
import 'dart:ui' as ui;

import 'package:applovin_max/applovin_max.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_localizations/flutter_localizations.dart';
import 'package:image_picker/image_picker.dart';
import 'package:intl/intl.dart';
import 'package:path_provider/path_provider.dart';
import 'package:pdf/pdf.dart';
import 'package:pdf/widgets.dart' as pw;
import 'package:printing/printing.dart';
import 'package:shared_preferences/shared_preferences.dart';

// ---------------------------------------------------------------------------
// AppLovin keys – never hard-coded. Provided at build time via --dart-define.
// ---------------------------------------------------------------------------
const String kAppLovinSdkKey = String.fromEnvironment(
  'APPLOVIN_SDK_KEY',
  defaultValue: '',
);
const String kAppLovinRewardedAdUnitId = String.fromEnvironment(
  'APPLOVIN_ANDROID_REWARDED_ID',
  defaultValue: '',
);

// ---------------------------------------------------------------------------
// Theme colours
// ---------------------------------------------------------------------------
const Color kPrimaryNavy = Color(0xFF0A2540);
const Color kAccentBlue = Color(0xFF1A73E8);

void main() async {
  WidgetsFlutterBinding.ensureInitialized();
  await AppLocalizations.init();
  runApp(const EuroCVApp());
}

// ---------------------------------------------------------------------------
// Localizations (5 languages: en_GB, fr, de, es, it)
// ---------------------------------------------------------------------------
class AppLocalizations {
  static late SharedPreferences _prefs;
  static String _locale = 'en_GB';

  static Future<void> init() async {
    _prefs = await SharedPreferences.getInstance();
    _locale = _prefs.getString('locale') ?? 'en_GB';
  }

  static String get locale => _locale;

  static Future<void> setLocale(String code) async {
    _locale = code;
    await _prefs.setString('locale', code);
  }

  static const Map<String, Map<String, String>> _strings = {
    'en_GB': {
      'appTitle': 'EuroCV',
      'home': 'Home',
      'createCV': 'Create CV',
      'myResumes': 'My Resumes',
      'settings': 'Settings',
      'preview': 'Preview',
      'exportPdf': 'Export PDF',
      'personalInfo': 'Personal Information',
      'fullName': 'Full Name',
      'email': 'Email',
      'phone': 'Phone',
      'address': 'Address',
      'summary': 'Professional Summary',
      'workExperience': 'Work Experience',
      'education': 'Education',
      'addWork': 'Add Work Experience',
      'addEducation': 'Add Education',
      'company': 'Company',
      'position': 'Position',
      'startDate': 'Start Date',
      'endDate': 'End Date',
      'description': 'Description',
      'school': 'School / University',
      'degree': 'Degree',
      'fieldOfStudy': 'Field of Study',
      'photo': 'Profile Photo',
      'pickPhoto': 'Pick Photo',
      'save': 'Save',
      'delete': 'Delete',
      'language': 'Language',
      'theme': 'Theme',
      'unlocked': 'PDF Export Unlocked',
      'watchAd': 'Watch Ad to Unlock PDF Export',
      'rewardedTitle': 'Unlock PDF Export',
      'rewardedBody':
          'Watch a short rewarded ad to unlock unlimited PDF exports for this session.',
      'loadingAd': 'Loading ad…',
      'adFailed': 'Ad failed to load. Unlocking temporarily…',
      'noResumes': 'No resumes saved yet.',
      'saved': 'Saved successfully',
      'requiredField': 'This field is required',
      'present': 'Present',
      'cancel': 'Cancel',
      'confirm': 'Confirm',
      'edit': 'Edit',
      'newResume': 'New Resume',
      'resumeName': 'Resume Name',
    },
    'fr': {
      'appTitle': 'EuroCV',
      'home': 'Accueil',
      'createCV': 'Créer un CV',
      'myResumes': 'Mes CV',
      'settings': 'Paramètres',
      'preview': 'Aperçu',
      'exportPdf': 'Exporter PDF',
      'personalInfo': 'Informations personnelles',
      'fullName': 'Nom complet',
      'email': 'E-mail',
      'phone': 'Téléphone',
      'address': 'Adresse',
      'summary': 'Résumé professionnel',
      'workExperience': 'Expérience professionnelle',
      'education': 'Formation',
      'addWork': 'Ajouter une expérience',
      'addEducation': 'Ajouter une formation',
      'company': 'Entreprise',
      'position': 'Poste',
      'startDate': 'Date de début',
      'endDate': 'Date de fin',
      'description': 'Description',
      'school': 'École / Université',
      'degree': 'Diplôme',
      'fieldOfStudy': 'Domaine d\'études',
      'photo': 'Photo de profil',
      'pickPhoto': 'Choisir une photo',
      'save': 'Enregistrer',
      'delete': 'Supprimer',
      'language': 'Langue',
      'theme': 'Thème',
      'unlocked': 'Export PDF débloqué',
      'watchAd': 'Regarder une pub pour débloquer l\'export PDF',
      'rewardedTitle': 'Débloquer l\'export PDF',
      'rewardedBody':
          'Regardez une courte publicité récompensée pour débloquer les exports PDF illimités pour cette session.',
      'loadingAd': 'Chargement de la publicité…',
      'adFailed': 'Échec du chargement. Déblocage temporaire…',
      'noResumes': 'Aucun CV enregistré pour le moment.',
      'saved': 'Enregistré avec succès',
      'requiredField': 'Ce champ est obligatoire',
      'present': 'Présent',
      'cancel': 'Annuler',
      'confirm': 'Confirmer',
      'edit': 'Modifier',
      'newResume': 'Nouveau CV',
      'resumeName': 'Nom du CV',
    },
    'de': {
      'appTitle': 'EuroCV',
      'home': 'Startseite',
      'createCV': 'Lebenslauf erstellen',
      'myResumes': 'Meine Lebensläufe',
      'settings': 'Einstellungen',
      'preview': 'Vorschau',
      'exportPdf': 'PDF exportieren',
      'personalInfo': 'Persönliche Informationen',
      'fullName': 'Vollständiger Name',
      'email': 'E-Mail',
      'phone': 'Telefon',
      'address': 'Adresse',
      'summary': 'Berufliche Zusammenfassung',
      'workExperience': 'Berufserfahrung',
      'education': 'Ausbildung',
      'addWork': 'Berufserfahrung hinzufügen',
      'addEducation': 'Ausbildung hinzufügen',
      'company': 'Unternehmen',
      'position': 'Position',
      'startDate': 'Startdatum',
      'endDate': 'Enddatum',
      'description': 'Beschreibung',
      'school': 'Schule / Universität',
      'degree': 'Abschluss',
      'fieldOfStudy': 'Studienfach',
      'photo': 'Profilfoto',
      'pickPhoto': 'Foto auswählen',
      'save': 'Speichern',
      'delete': 'Löschen',
      'language': 'Sprache',
      'theme': 'Design',
      'unlocked': 'PDF-Export freigeschaltet',
      'watchAd': 'Werbung ansehen, um PDF-Export freizuschalten',
      'rewardedTitle': 'PDF-Export freischalten',
      'rewardedBody':
          'Sehen Sie sich eine kurze belohnte Werbung an, um unbegrenzte PDF-Exporte für diese Sitzung freizuschalten.',
      'loadingAd': 'Werbung wird geladen…',
      'adFailed': 'Laden fehlgeschlagen. Temporäre Freischaltung…',
      'noResumes': 'Noch keine Lebensläufe gespeichert.',
      'saved': 'Erfolgreich gespeichert',
      'requiredField': 'Dieses Feld ist erforderlich',
      'present': 'Gegenwärtig',
      'cancel': 'Abbrechen',
      'confirm': 'Bestätigen',
      'edit': 'Bearbeiten',
      'newResume': 'Neuer Lebenslauf',
      'resumeName': 'Name des Lebenslaufs',
    },
    'es': {
      'appTitle': 'EuroCV',
      'home': 'Inicio',
      'createCV': 'Crear CV',
      'myResumes': 'Mis CVs',
      'settings': 'Ajustes',
      'preview': 'Vista previa',
      'exportPdf': 'Exportar PDF',
      'personalInfo': 'Información personal',
      'fullName': 'Nombre completo',
      'email': 'Correo electrónico',
      'phone': 'Teléfono',
      'address': 'Dirección',
      'summary': 'Resumen profesional',
      'workExperience': 'Experiencia laboral',
      'education': 'Educación',
      'addWork': 'Añadir experiencia',
      'addEducation': 'Añadir educación',
      'company': 'Empresa',
      'position': 'Puesto',
      'startDate': 'Fecha de inicio',
      'endDate': 'Fecha de fin',
      'description': 'Descripción',
      'school': 'Escuela / Universidad',
      'degree': 'Título',
      'fieldOfStudy': 'Campo de estudio',
      'photo': 'Foto de perfil',
      'pickPhoto': 'Elegir foto',
      'save': 'Guardar',
      'delete': 'Eliminar',
      'language': 'Idioma',
      'theme': 'Tema',
      'unlocked': 'Exportación PDF desbloqueada',
      'watchAd': 'Ver anuncio para desbloquear exportación PDF',
      'rewardedTitle': 'Desbloquear exportación PDF',
      'rewardedBody':
          'Mira un breve anuncio recompensado para desbloquear exportaciones PDF ilimitadas en esta sesión.',
      'loadingAd': 'Cargando anuncio…',
      'adFailed': 'Error al cargar. Desbloqueo temporal…',
      'noResumes': 'Aún no hay currículums guardados.',
      'saved': 'Guardado correctamente',
      'requiredField': 'Este campo es obligatorio',
      'present': 'Actual',
      'cancel': 'Cancelar',
      'confirm': 'Confirmar',
      'edit': 'Editar',
      'newResume': 'Nuevo CV',
      'resumeName': 'Nombre del CV',
    },
    'it': {
      'appTitle': 'EuroCV',
      'home': 'Home',
      'createCV': 'Crea CV',
      'myResumes': 'I miei CV',
      'settings': 'Impostazioni',
      'preview': 'Anteprima',
      'exportPdf': 'Esporta PDF',
      'personalInfo': 'Informazioni personali',
      'fullName': 'Nome completo',
      'email': 'Email',
      'phone': 'Telefono',
      'address': 'Indirizzo',
      'summary': 'Sintesi professionale',
      'workExperience': 'Esperienza lavorativa',
      'education': 'Istruzione',
      'addWork': 'Aggiungi esperienza',
      'addEducation': 'Aggiungi istruzione',
      'company': 'Azienda',
      'position': 'Posizione',
      'startDate': 'Data di inizio',
      'endDate': 'Data di fine',
      'description': 'Descrizione',
      'school': 'Scuola / Università',
      'degree': 'Titolo di studio',
      'fieldOfStudy': 'Campo di studio',
      'photo': 'Foto profilo',
      'pickPhoto': 'Scegli foto',
      'save': 'Salva',
      'delete': 'Elimina',
      'language': 'Lingua',
      'theme': 'Tema',
      'unlocked': 'Esportazione PDF sbloccata',
      'watchAd': 'Guarda annuncio per sbloccare esportazione PDF',
      'rewardedTitle': 'Sblocca esportazione PDF',
      'rewardedBody':
          'Guarda un breve annuncio premiato per sbloccare esportazioni PDF illimitate per questa sessione.',
      'loadingAd': 'Caricamento annuncio…',
      'adFailed': 'Caricamento fallito. Sblocco temporaneo…',
      'noResumes': 'Nessun curriculum salvato ancora.',
      'saved': 'Salvato con successo',
      'requiredField': 'Questo campo è obbligatorio',
      'present': 'Attuale',
      'cancel': 'Annulla',
      'confirm': 'Conferma',
      'edit': 'Modifica',
      'newResume': 'Nuovo CV',
      'resumeName': 'Nome del CV',
    },
  };

  static String t(String key) {
    return _strings[_locale]?[key] ?? _strings['en_GB']![key] ?? key;
  }
}

// ---------------------------------------------------------------------------
// Data models
// ---------------------------------------------------------------------------
class WorkExperience {
  String company;
  String position;
  String startDate;
  String endDate;
  String description;

  WorkExperience({
    this.company = '',
    this.position = '',
    this.startDate = '',
    this.endDate = '',
    this.description = '',
  });

  Map<String, dynamic> toJson() => {
        'company': company,
        'position': position,
        'startDate': startDate,
        'endDate': endDate,
        'description': description,
      };

  factory WorkExperience.fromJson(Map<String, dynamic> json) => WorkExperience(
        company: json['company'] ?? '',
        position: json['position'] ?? '',
        startDate: json['startDate'] ?? '',
        endDate: json['endDate'] ?? '',
        description: json['description'] ?? '',
      );
}

class Education {
  String school;
  String degree;
  String fieldOfStudy;
  String startDate;
  String endDate;

  Education({
    this.school = '',
    this.degree = '',
    this.fieldOfStudy = '',
    this.startDate = '',
    this.endDate = '',
  });

  Map<String, dynamic> toJson() => {
        'school': school,
        'degree': degree,
        'fieldOfStudy': fieldOfStudy,
        'startDate': startDate,
        'endDate': endDate,
      };

  factory Education.fromJson(Map<String, dynamic> json) => Education(
        school: json['school'] ?? '',
        degree: json['degree'] ?? '',
        fieldOfStudy: json['fieldOfStudy'] ?? '',
        startDate: json['startDate'] ?? '',
        endDate: json['endDate'] ?? '',
      );
}

class Resume {
  String id;
  String name;
  String fullName;
  String email;
  String phone;
  String address;
  String summary;
  String? photoPath;
  List<WorkExperience> work;
  List<Education> education;
  DateTime updatedAt;

  Resume({
    required this.id,
    this.name = 'Untitled',
    this.fullName = '',
    this.email = '',
    this.phone = '',
    this.address = '',
    this.summary = '',
    this.photoPath,
    List<WorkExperience>? work,
    List<Education>? education,
    DateTime? updatedAt,
  })  : work = work ?? [],
        education = education ?? [],
        updatedAt = updatedAt ?? DateTime.now();

  Map<String, dynamic> toJson() => {
        'id': id,
        'name': name,
        'fullName': fullName,
        'email': email,
        'phone': phone,
        'address': address,
        'summary': summary,
        'photoPath': photoPath,
        'work': work.map((w) => w.toJson()).toList(),
        'education': education.map((e) => e.toJson()).toList(),
        'updatedAt': updatedAt.toIso8601String(),
      };

  factory Resume.fromJson(Map<String, dynamic> json) => Resume(
        id: json['id'] ?? '',
        name: json['name'] ?? 'Untitled',
        fullName: json['fullName'] ?? '',
        email: json['email'] ?? '',
        phone: json['phone'] ?? '',
        address: json['address'] ?? '',
        summary: json['summary'] ?? '',
        photoPath: json['photoPath'],
        work: (json['work'] as List<dynamic>?)
                ?.map((e) => WorkExperience.fromJson(e as Map<String, dynamic>))
                .toList() ??
            [],
        education: (json['education'] as List<dynamic>?)
                ?.map((e) => Education.fromJson(e as Map<String, dynamic>))
                .toList() ??
            [],
        updatedAt: DateTime.tryParse(json['updatedAt'] ?? '') ?? DateTime.now(),
      );
}

// ---------------------------------------------------------------------------
// Storage helper
// ---------------------------------------------------------------------------
class ResumeStorage {
  static const _key = 'eurocv_resumes';

  static Future<List<Resume>> loadAll() async {
    final prefs = await SharedPreferences.getInstance();
    final raw = prefs.getStringList(_key) ?? [];
    return raw.map((s) {
      try {
        final map = Map<String, dynamic>.from(
          // simple JSON decode without extra package
          _decodeJson(s),
        );
        return Resume.fromJson(map);
      } catch (_) {
        return null;
      }
    }).whereType<Resume>().toList();
  }

  static Future<void> saveAll(List<Resume> resumes) async {
    final prefs = await SharedPreferences.getInstance();
    final raw = resumes.map((r) => _encodeJson(r.toJson())).toList();
    await prefs.setStringList(_key, raw);
  }

  static Future<void> save(Resume resume) async {
    final all = await loadAll();
    final idx = all.indexWhere((r) => r.id == resume.id);
    if (idx >= 0) {
      all[idx] = resume;
    } else {
      all.add(resume);
    }
    await saveAll(all);
  }

  static Future<void> delete(String id) async {
    final all = await loadAll();
    all.removeWhere((r) => r.id == id);
    await saveAll(all);
  }

  // Minimal JSON encode/decode to avoid dart:convert dependency issues in some setups
  static String _encodeJson(Map<String, dynamic> map) {
    return map.entries.map((e) {
      final v = e.value;
      if (v is String) return '"\( {e.key}":" \){_escape(v)}"';
      if (v is num || v is bool) return '"${e.key}":$v';
      if (v is List) {
        final items = v.map((item) {
          if (item is Map) return _encodeJson(Map<String, dynamic>.from(item));
          return '"$item"';
        }).join(',');
        return '"${e.key}":[$items]';
      }
      if (v == null) return '"${e.key}":null';
      return '"\( {e.key}":" \){_escape(v.toString())}"';
    }).join(',');
  }

  static Map<String, dynamic> _decodeJson(String s) {
    // Very lightweight parser sufficient for our controlled structure
    // For production robustness one would use dart:convert, but we keep it self-contained.
    try {
      // Fallback to proper decode if available
      return Map<String, dynamic>.from(
        // ignore: avoid_dynamic_calls
        (const JsonDecoder().convert(s) as Map),
      );
    } catch (_) {
      return {};
    }
  }

  static String _escape(String s) =>
      s.replaceAll('\\', '\\\\').replaceAll('"', '\\"').replaceAll('\n', '\\n');
}

// Proper JSON via dart:convert
import 'dart:convert';

class JsonDecoder {
  const JsonDecoder();
  dynamic convert(String source) => jsonDecode(source);
}

// ---------------------------------------------------------------------------
// PDF generator
// ---------------------------------------------------------------------------
class PdfGenerator {
  static Future<Uint8List> generate(Resume resume) async {
    final pdf = pw.Document();

    pw.ImageProvider? photo;
    if (resume.photoPath != null && File(resume.photoPath!).existsSync()) {
      final bytes = await File(resume.photoPath!).readAsBytes();
      photo = pw.MemoryImage(bytes);
    }

    pdf.addPage(
      pw.MultiPage(
        pageFormat: PdfPageFormat.a4,
        margin: const pw.EdgeInsets.all(32),
        build: (context) => [
          pw.Row(
            crossAxisAlignment: pw.CrossAxisAlignment.start,
            children: [
              if (photo != null)
                pw.Container(
                  width: 80,
                  height: 80,
                  margin: const pw.EdgeInsets.only(right: 16),
                  child: pw.ClipRRect(
                    horizontalRadius: 8,
                    verticalRadius: 8,
                    child: pw.Image(photo, fit: pw.BoxFit.cover),
                  ),
                ),
              pw.Expanded(
                child: pw.Column(
                  crossAxisAlignment: pw.CrossAxisAlignment.start,
                  children: [
                    pw.Text(
                      resume.fullName.isEmpty ? 'Full Name' : resume.fullName,
                      style: pw.TextStyle(
                        fontSize: 22,
                        fontWeight: pw.FontWeight.bold,
                        color: PdfColor.fromInt(0xFF0A2540),
                      ),
                    ),
                    pw.SizedBox(height: 4),
                    if (resume.email.isNotEmpty)
                      pw.Text(resume.email, style: const pw.TextStyle(fontSize: 11)),
                    if (resume.phone.isNotEmpty)
                      pw.Text(resume.phone, style: const pw.TextStyle(fontSize: 11)),
                    if (resume.address.isNotEmpty)
                      pw.Text(resume.address, style: const pw.TextStyle(fontSize: 11)),
                  ],
                ),
              ),
            ],
          ),
          pw.SizedBox(height: 16),
          if (resume.summary.isNotEmpty) ...[
            _sectionTitle('Professional Summary'),
            pw.Text(resume.summary, style: const pw.TextStyle(fontSize: 11)),
            pw.SizedBox(height: 12),
          ],
          if (resume.work.isNotEmpty) ...[
            _sectionTitle('Work Experience'),
            ...resume.work.map((w) => pw.Padding(
                  padding: const pw.EdgeInsets.only(bottom: 8),
                  child: pw.Column(
                    crossAxisAlignment: pw.CrossAxisAlignment.start,
                    children: [
                      pw.Text(
                        '${w.position} – ${w.company}',
                        style: pw.TextStyle(
                          fontSize: 12,
                          fontWeight: pw.FontWeight.bold,
                        ),
                      ),
                      pw.Text(
                        '${w.startDate} – ${w.endDate.isEmpty ? "Present" : w.endDate}',
                        style: const pw.TextStyle(fontSize: 10, color: PdfColors.grey700),
                      ),
                      if (w.description.isNotEmpty)
                        pw.Text(w.description, style: const pw.TextStyle(fontSize: 10)),
                    ],
                  ),
                )),
            pw.SizedBox(height: 8),
          ],
          if (resume.education.isNotEmpty) ...[
            _sectionTitle('Education'),
            ...resume.education.map((e) => pw.Padding(
                  padding: const pw.EdgeInsets.only(bottom: 8),
                  child: pw.Column(
                    crossAxisAlignment: pw.CrossAxisAlignment.start,
                    children: [
                      pw.Text(
                        '${e.degree} – ${e.school}',
                        style: pw.TextStyle(
                          fontSize: 12,
                          fontWeight: pw.FontWeight.bold,
                        ),
                      ),
                      pw.Text(
                        '${e.fieldOfStudy}  |  ${e.startDate} – ${e.endDate.isEmpty ? "Present" : e.endDate}',
                        style: const pw.TextStyle(fontSize: 10, color: PdfColors.grey700),
                      ),
                    ],
                  ),
                )),
          ],
        ],
      ),
    );

    return pdf.save();
  }

  static pw.Widget _sectionTitle(String title) {
    return pw.Container(
      margin: const pw.EdgeInsets.only(bottom: 6),
      padding: const pw.EdgeInsets.only(bottom: 2),
      decoration: const pw.BoxDecoration(
        border: pw.Border(bottom: pw.BorderSide(color: PdfColor.fromInt(0xFF1A73E8), width: 1.5)),
      ),
      child: pw.Text(
        title,
        style: pw.TextStyle(
          fontSize: 13,
          fontWeight: pw.FontWeight.bold,
          color: PdfColor.fromInt(0xFF0A2540),
        ),
      ),
    );
  }
}

// ---------------------------------------------------------------------------
// App root
// ---------------------------------------------------------------------------
class EuroCVApp extends StatefulWidget {
  const EuroCVApp({super.key});

  @override
  State<EuroCVApp> createState() => _EuroCVAppState();
}

class _EuroCVAppState extends State<EuroCVApp> {
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'EuroCV',
      debugShowCheckedModeBanner: false,
      locale: Locale.fromSubtags(
        languageCode: AppLocalizations.locale.split('_').first,
        countryCode: AppLocalizations.locale.contains('_')
            ? AppLocalizations.locale.split('_').last
            : null,
      ),
      supportedLocales: const [
        Locale('en', 'GB'),
        Locale('fr'),
        Locale('de'),
        Locale('es'),
        Locale('it'),
      ],
      localizationsDelegates: const [
        GlobalMaterialLocalizations.delegate,
        GlobalWidgetsLocalizations.delegate,
        GlobalCupertinoLocalizations.delegate,
      ],
      theme: ThemeData(
        useMaterial3: true,
        colorScheme: ColorScheme.fromSeed(
          seedColor: kAccentBlue,
          primary: kPrimaryNavy,
          secondary: kAccentBlue,
          surface: Colors.white,
          brightness: Brightness.light,
        ),
        appBarTheme: const AppBarTheme(
          backgroundColor: kPrimaryNavy,
          foregroundColor: Colors.white,
          elevation: 0,
        ),
        floatingActionButtonTheme: const FloatingActionButtonThemeData(
          backgroundColor: kAccentBlue,
          foregroundColor: Colors.white,
        ),
        elevatedButtonTheme: ElevatedButtonThemeData(
          style: ElevatedButton.styleFrom(
            backgroundColor: kAccentBlue,
            foregroundColor: Colors.white,
          ),
        ),
      ),
      home: const HomeScreen(),
    );
  }
}

// ---------------------------------------------------------------------------
// HomeScreen
// ---------------------------------------------------------------------------
class HomeScreen extends StatelessWidget {
  const HomeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text(AppLocalizations.t('appTitle')),
        actions: [
          IconButton(
            icon: const Icon(Icons.settings),
            onPressed: () {
              Navigator.push(
                context,
                MaterialPageRoute(builder: (_) => const SettingsScreen()),
              ).then((_) => (context as Element).markNeedsBuild());
            },
          ),
        ],
      ),
      body: Center(
        child: Padding(
          padding: const EdgeInsets.all(24),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              const Icon(Icons.description, size: 80, color: kPrimaryNavy),
              const SizedBox(height: 16),
              Text(
                AppLocalizations.t('appTitle'),
                style: const TextStyle(
                  fontSize: 28,
                  fontWeight: FontWeight.bold,
                  color: kPrimaryNavy,
                ),
              ),
              const SizedBox(height: 40),
              _HomeButton(
                icon: Icons.add_circle_outline,
                label: AppLocalizations.t('createCV'),
                onTap: () {
                  final resume = Resume(
                    id: DateTime.now().millisecondsSinceEpoch.toString(),
                    name: AppLocalizations.t('newResume'),
                  );
                  Navigator.push(
                    context,
                    MaterialPageRoute(
                      builder: (_) => FormScreen(resume: resume),
                    ),
                  );
                },
              ),
              const SizedBox(height: 16),
              _HomeButton(
                icon: Icons.folder_open,
                label: AppLocalizations.t('myResumes'),
                onTap: () {
                  Navigator.push(
                    context,
                    MaterialPageRoute(builder: (_) => const MyResumesScreen()),
                  );
                },
              ),
            ],
          ),
        ),
      ),
    );
  }
}

class _HomeButton extends StatelessWidget {
  final IconData icon;
  final String label;
  final VoidCallback onTap;

  const _HomeButton({
    required this.icon,
    required this.label,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      width: double.infinity,
      height: 56,
      child: ElevatedButton.icon(
        icon: Icon(icon),
        label: Text(label, style: const TextStyle(fontSize: 16)),
        onPressed: onTap,
      ),
    );
  }
}

// ---------------------------------------------------------------------------
// FormScreen – dynamic work & education lists + image_picker
// ---------------------------------------------------------------------------
class FormScreen extends StatefulWidget {
  final Resume resume;

  const FormScreen({super.key, required this.resume});

  @override
  State<FormScreen> createState() => _FormScreenState();
}

class _FormScreenState extends State<FormScreen> {
  late TextEditingController _nameCtrl;
  late TextEditingController _fullNameCtrl;
  late TextEditingController _emailCtrl;
  late TextEditingController _phoneCtrl;
  late TextEditingController _addressCtrl;
  late TextEditingController _summaryCtrl;
  late List<WorkExperience> _work;
  late List<Education> _education;
  String? _photoPath;
  final _formKey = GlobalKey<FormState>();
  final ImagePicker _picker = ImagePicker();

  @override
  void initState() {
    super.initState();
    final r = widget.resume;
    _nameCtrl = TextEditingController(text: r.name);
    _fullNameCtrl = TextEditingController(text: r.fullName);
    _emailCtrl = TextEditingController(text: r.email);
    _phoneCtrl = TextEditingController(text: r.phone);
    _addressCtrl = TextEditingController(text: r.address);
    _summaryCtrl = TextEditingController(text: r.summary);
    _work = List.from(r.work);
    _education = List.from(r.education);
    _photoPath = r.photoPath;
  }

  @override
  void dispose() {
    _nameCtrl.dispose();
    _fullNameCtrl.dispose();
    _emailCtrl.dispose();
    _phoneCtrl.dispose();
    _addressCtrl.dispose();
    _summaryCtrl.dispose();
    super.dispose();
  }

  Future<void> _pickPhoto() async {
    final XFile? file = await _picker.pickImage(
      source: ImageSource.gallery,
      maxWidth: 800,
      imageQuality: 85,
    );
    if (file != null) {
      setState(() => _photoPath = file.path);
    }
  }

  Future<void> _save() async {
    if (!_formKey.currentState!.validate()) return;
    final updated = Resume(
      id: widget.resume.id,
      name: _nameCtrl.text.trim(),
      fullName: _fullNameCtrl.text.trim(),
      email: _emailCtrl.text.trim(),
      phone: _phoneCtrl.text.trim(),
      address: _addressCtrl.text.trim(),
      summary: _summaryCtrl.text.trim(),
      photoPath: _photoPath,
      work: _work,
      education: _education,
      updatedAt: DateTime.now(),
    );
    await ResumeStorage.save(updated);
    if (mounted) {
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text(AppLocalizations.t('saved'))),
      );
      Navigator.pop(context, updated);
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text(AppLocalizations.t('createCV')),
        actions: [
          IconButton(
            icon: const Icon(Icons.visibility),
            onPressed: () {
              final preview = Resume(
                id: widget.resume.id,
                name: _nameCtrl.text,
                fullName: _fullNameCtrl.text,
                email: _emailCtrl.text,
                phone: _phoneCtrl.text,
                address: _addressCtrl.text,
                summary: _summaryCtrl.text,
                photoPath: _photoPath,
                work: _work,
                education: _education,
              );
              Navigator.push(
                context,
                MaterialPageRoute(
                  builder: (_) => PreviewScreen(resume: preview),
                ),
              );
            },
          ),
          IconButton(
            icon: const Icon(Icons.save),
            onPressed: _save,
          ),
        ],
      ),
      body: Form(
        key: _formKey,
        child: ListView(
          padding: const EdgeInsets.all(16),
          children: [
            Text(AppLocalizations.t('resumeName'),
                style: const TextStyle(fontWeight: FontWeight.bold)),
            TextFormField(
              controller: _nameCtrl,
              decoration: const InputDecoration(border: OutlineInputBorder()),
            ),
            const SizedBox(height: 16),
            Text(AppLocalizations.t('photo'),
                style: const TextStyle(fontWeight: FontWeight.bold)),
            const SizedBox(height: 8),
            Row(
              children: [
                if (_photoPath != null && File(_photoPath!).existsSync())
                  ClipRRect(
                    borderRadius: BorderRadius.circular(8),
                    child: Image.file(
                      File(_photoPath!),
                      width: 72,
                      height: 72,
                      fit: BoxFit.cover,
                    ),
                  )
                else
                  Container(
                    width: 72,
                    height: 72,
                    decoration: BoxDecoration(
                      color: Colors.grey.shade200,
                      borderRadius: BorderRadius.circular(8),
                    ),
                    child: const Icon(Icons.person, size: 40, color: Colors.grey),
                  ),
                const SizedBox(width: 16),
                ElevatedButton.icon(
                  icon: const Icon(Icons.photo_library),
                  label: Text(AppLocalizations.t('pickPhoto')),
                  onPressed: _pickPhoto,
                ),
              ],
            ),
            const SizedBox(height: 24),
            Text(AppLocalizations.t('personalInfo'),
                style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 16)),
            const SizedBox(height: 8),
            TextFormField(
              controller: _fullNameCtrl,
              decoration: InputDecoration(
                labelText: AppLocalizations.t('fullName'),
                border: const OutlineInputBorder(),
              ),
              validator: (v) =>
                  (v == null || v.trim().isEmpty) ? AppLocalizations.t('requiredField') : null,
            ),
            const SizedBox(height: 12),
            TextFormField(
              controller: _emailCtrl,
              decoration: InputDecoration(
                labelText: AppLocalizations.t('email'),
                border: const OutlineInputBorder(),
              ),
              keyboardType: TextInputType.emailAddress,
            ),
            const SizedBox(height: 12),
            TextFormField(
              controller: _phoneCtrl,
              decoration: InputDecoration(
                labelText: AppLocalizations.t('phone'),
                border: const OutlineInputBorder(),
              ),
              keyboardType: TextInputType.phone,
            ),
            const SizedBox(height: 12),
            TextFormField(
              controller: _addressCtrl,
              decoration: InputDecoration(
                labelText: AppLocalizations.t('address'),
                border: const OutlineInputBorder(),
              ),
            ),
            const SizedBox(height: 12),
            TextFormField(
              controller: _summaryCtrl,
              decoration: InputDecoration(
                labelText: AppLocalizations.t('summary'),
                border: const OutlineInputBorder(),
              ),
              maxLines: 4,
            ),
            const SizedBox(height: 24),
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Text(AppLocalizations.t('workExperience'),
                    style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 16)),
                TextButton.icon(
                  icon: const Icon(Icons.add),
                  label: Text(AppLocalizations.t('addWork')),
                  onPressed: () => setState(() => _work.add(WorkExperience())),
                ),
              ],
            ),
            ..._work.asMap().entries.map((entry) {
              final i = entry.key;
              final w = entry.value;
              return Card(
                margin: const EdgeInsets.only(bottom: 12),
                child: Padding(
                  padding: const EdgeInsets.all(12),
                  child: Column(
                    children: [
                      Row(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: [
                          Text('${AppLocalizations.t('workExperience')} ${i + 1}'),
                          IconButton(
                            icon: const Icon(Icons.delete, color: Colors.red),
                            onPressed: () => setState(() => _work.removeAt(i)),
                          ),
                        ],
                      ),
                      TextFormField(
                        initialValue: w.company,
                        decoration: InputDecoration(
                          labelText: AppLocalizations.t('company'),
                          border: const OutlineInputBorder(),
                        ),
                        onChanged: (v) => w.company = v,
                      ),
                      const SizedBox(height: 8),
                      TextFormField(
                        initialValue: w.position,
                        decoration: InputDecoration(
                          labelText: AppLocalizations.t('position'),
                          border: const OutlineInputBorder(),
                        ),
                        onChanged: (v) => w.position = v,
                      ),
                      const SizedBox(height: 8),
                      Row(
                        children: [
                          Expanded(
                            child: TextFormField(
                              initialValue: w.startDate,
                              decoration: InputDecoration(
                                labelText: AppLocalizations.t('startDate'),
                                border: const OutlineInputBorder(),
                              ),
                              onChanged: (v) => w.startDate = v,
                            ),
                          ),
                          const SizedBox(width: 8),
                          Expanded(
                            child: TextFormField(
                              initialValue: w.endDate,
                              decoration: InputDecoration(
                                labelText: AppLocalizations.t('endDate'),
                                border: const OutlineInputBorder(),
                              ),
                              onChanged: (v) => w.endDate = v,
                            ),
                          ),
                        ],
                      ),
                      const SizedBox(height: 8),
                      TextFormField(
                        initialValue: w.description,
                        decoration: InputDecoration(
                          labelText: AppLocalizations.t('description'),
                          border: const OutlineInputBorder(),
                        ),
                        maxLines: 3,
                        onChanged: (v) => w.description = v,
                      ),
                    ],
                  ),
                ),
              );
            }),
            const SizedBox(height: 16),
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Text(AppLocalizations.t('education'),
                    style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 16)),
                TextButton.icon(
                  icon: const Icon(Icons.add),
                  label: Text(AppLocalizations.t('addEducation')),
                  onPressed: () => setState(() => _education.add(Education())),
                ),
              ],
            ),
            ..._education.asMap().entries.map((entry) {
              final i = entry.key;
              final e = entry.value;
              return Card(
                margin: const EdgeInsets.only(bottom: 12),
                child: Padding(
                  padding: const EdgeInsets.all(12),
                  child: Column(
                    children: [
                      Row(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: [
                          Text('${AppLocalizations.t('education')} ${i + 1}'),
                          IconButton(
                            icon: const Icon(Icons.delete, color: Colors.red),
                            onPressed: () => setState(() => _education.removeAt(i)),
                          ),
                        ],
                      ),
                      TextFormField(
                        initialValue: e.school,
                        decoration: InputDecoration(
                          labelText: AppLocalizations.t('school'),
                          border: const OutlineInputBorder(),
                        ),
                        onChanged: (v) => e.school = v,
                      ),
                      const SizedBox(height: 8),
                      TextFormField(
                        initialValue: e.degree,
                        decoration: InputDecoration(
                          labelText: AppLocalizations.t('degree'),
                          border: const OutlineInputBorder(),
                        ),
                        onChanged: (v) => e.degree = v,
                      ),
                      const SizedBox(height: 8),
                      TextFormField(
                        initialValue: e.fieldOfStudy,
                        decoration: InputDecoration(
                          labelText: AppLocalizations.t('fieldOfStudy'),
                          border: const OutlineInputBorder(),
                        ),
                        onChanged: (v) => e.fieldOfStudy = v,
                      ),
                      const SizedBox(height: 8),
                      Row(
                        children: [
                          Expanded(
                            child: TextFormField(
                              initialValue: e.startDate,
                              decoration: InputDecoration(
                                labelText: AppLocalizations.t('startDate'),
                                border: const OutlineInputBorder(),
                              ),
                              onChanged: (v) => e.startDate = v,
                            ),
                          ),
                          const SizedBox(width: 8),
                          Expanded(
                            child: TextFormField(
                              initialValue: e.endDate,
                              decoration: InputDecoration(
                                labelText: AppLocalizations.t('endDate'),
                                border: const OutlineInputBorder(),
                              ),
                              onChanged: (v) => e.endDate = v,
                            ),
                          ),
                        ],
                      ),
                    ],
                  ),
                ),
              );
            }),
            const SizedBox(height: 24),
            ElevatedButton(
              onPressed: _save,
              child: Padding(
                padding: const EdgeInsets.symmetric(vertical: 14),
                child: Text(AppLocalizations.t('save')),
              ),
            ),
            const SizedBox(height: 32),
          ],
        ),
      ),
    );
  }
}

// ---------------------------------------------------------------------------
// MyResumesScreen
// ---------------------------------------------------------------------------
class MyResumesScreen extends StatefulWidget {
  const MyResumesScreen({super.key});

  @override
  State<MyResumesScreen> createState() => _MyResumesScreenState();
}

class _MyResumesScreenState extends State<MyResumesScreen> {
  List<Resume> _resumes = [];
  bool _loading = true;

  @override
  void initState() {
    super.initState();
    _load();
  }

  Future<void> _load() async {
    final list = await ResumeStorage.loadAll();
    list.sort((a, b) => b.updatedAt.compareTo(a.updatedAt));
    setState(() {
      _resumes = list;
      _loading = false;
    });
  }

  Future<void> _delete(String id) async {
    await ResumeStorage.delete(id);
    await _load();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text(AppLocalizations.t('myResumes'))),
      body: _loading
          ? const Center(child: CircularProgressIndicator())
          : _resumes.isEmpty
              ? Center(child: Text(AppLocalizations.t('noResumes')))
              : ListView.builder(
                  itemCount: _resumes.length,
                  itemBuilder: (context, index) {
                    final r = _resumes[index];
                    return ListTile(
                      leading: r.photoPath != null && File(r.photoPath!).existsSync()
                          ? CircleAvatar(
                              backgroundImage: FileImage(File(r.photoPath!)),
                            )
                          : const CircleAvatar(child: Icon(Icons.person)),
                      title: Text(r.name),
                      subtitle: Text(
                        r.fullName.isEmpty
                            ? DateFormat.yMMMd().format(r.updatedAt)
                            : r.fullName,
                      ),
                      trailing: PopupMenuButton<String>(
                        onSelected: (value) async {
                          if (value == 'edit') {
                            final updated = await Navigator.push<Resume>(
                              context,
                              MaterialPageRoute(
                                builder: (_) => FormScreen(resume: r),
                              ),
                            );
                            if (updated != null) _load();
                          } else if (value == 'preview') {
                            Navigator.push(
                              context,
                              MaterialPageRoute(
                                builder: (_) => PreviewScreen(resume: r),
                              ),
                            );
                          } else if (value == 'delete') {
                            await _delete(r.id);
                          }
                        },
                        itemBuilder: (_) => [
                          PopupMenuItem(
                            value: 'edit',
                            child: Text(AppLocalizations.t('edit')),
                          ),
                          PopupMenuItem(
                            value: 'preview',
                            child: Text(AppLocalizations.t('preview')),
                          ),
                          PopupMenuItem(
                            value: 'delete',
                            child: Text(AppLocalizations.t('delete')),
                          ),
                        ],
                      ),
                      onTap: () {
                        Navigator.push(
                          context,
                          MaterialPageRoute(
                            builder: (_) => FormScreen(resume: r),
                          ),
                        ).then((_) => _load());
                      },
                    );
                  },
                ),
      floatingActionButton: FloatingActionButton(
        onPressed: () async {
          final resume = Resume(
            id: DateTime.now().millisecondsSinceEpoch.toString(),
            name: AppLocalizations.t('newResume'),
          );
          await Navigator.push(
            context,
            MaterialPageRoute(builder: (_) => FormScreen(resume: resume)),
          );
          _load();
        },
        child: const Icon(Icons.add),
      ),
    );
  }
}

// ---------------------------------------------------------------------------
// PreviewScreen + PDF export (gated by RewardedScreen)
// ---------------------------------------------------------------------------
class PreviewScreen extends StatefulWidget {
  final Resume resume;

  const PreviewScreen({super.key, required this.resume});

  @override
  State<PreviewScreen> createState() => _PreviewScreenState();
}

class _PreviewScreenState extends State<PreviewScreen> {
  bool _unlocked = false;

  Future<void> _exportPdf() async {
    if (!_unlocked) {
      final result = await Navigator.push<bool>(
        context,
        MaterialPageRoute(builder: (_) => const RewardedScreen()),
      );
      if (result == true) {
        setState(() => _unlocked = true);
      } else {
        return;
      }
    }

    final bytes = await PdfGenerator.generate(widget.resume);
    await Printing.layoutPdf(
      onLayout: (_) async => bytes,
      name: '${widget.resume.name.isEmpty ? "EuroCV" : widget.resume.name}.pdf',
    );
  }

  @override
  Widget build(BuildContext context) {
    final r = widget.resume;
    return Scaffold(
      appBar: AppBar(
        title: Text(AppLocalizations.t('preview')),
        actions: [
          IconButton(
            icon: const Icon(Icons.picture_as_pdf),
            tooltip: AppLocalizations.t('exportPdf'),
            onPressed: _exportPdf,
          ),
        ],
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(20),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                if (r.photoPath != null && File(r.photoPath!).existsSync())
                  ClipRRect(
                    borderRadius: BorderRadius.circular(8),
                    child: Image.file(
                      File(r.photoPath!),
                      width: 90,
                      height: 90,
                      fit: BoxFit.cover,
                    ),
                  )
                else
                  Container(
                    width: 90,
                    height: 90,
                    decoration: BoxDecoration(
                      color: Colors.grey.shade200,
                      borderRadius: BorderRadius.circular(8),
                    ),
                    child: const Icon(Icons.person, size: 48, color: Colors.grey),
                  ),
                const SizedBox(width: 16),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        r.fullName.isEmpty ? '—' : r.fullName,
                        style: const TextStyle(
                          fontSize: 22,
                          fontWeight: FontWeight.bold,
                          color: kPrimaryNavy,
                        ),
                      ),
                      if (r.email.isNotEmpty) Text(r.email),
                      if (r.phone.isNotEmpty) Text(r.phone),
                      if (r.address.isNotEmpty) Text(r.address),
                    ],
                  ),
                ),
              ],
            ),
            if (r.summary.isNotEmpty) ...[
              const SizedBox(height: 20),
              Text(
                AppLocalizations.t('summary'),
                style: const TextStyle(
                  fontWeight: FontWeight.bold,
                  fontSize: 16,
                  color: kPrimaryNavy,
                ),
              ),
              const Divider(color: kAccentBlue, thickness: 2),
              Text(r.summary),
            ],
            if (r.work.isNotEmpty) ...[
              const SizedBox(height: 20),
              Text(
                AppLocalizations.t('workExperience'),
                style: const TextStyle(
                  fontWeight: FontWeight.bold,
                  fontSize: 16,
                  color: kPrimaryNavy,
                ),
              ),
              const Divider(color: kAccentBlue, thickness: 2),
              ...r.work.map((w) => Padding(
                    padding: const EdgeInsets.only(bottom: 12),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          '${w.position} – ${w.company}',
                          style: const TextStyle(fontWeight: FontWeight.w600),
                        ),
                        Text(
                          '${w.startDate} – ${w.endDate.isEmpty ? AppLocalizations.t('present') : w.endDate}',
                          style: TextStyle(color: Colors.grey.shade700, fontSize: 13),
                        ),
                        if (w.description.isNotEmpty) Text(w.description),
                      ],
                    ),
                  )),
            ],
            if (r.education.isNotEmpty) ...[
              const SizedBox(height: 20),
              Text(
                AppLocalizations.t('education'),
                style: const TextStyle(
                  fontWeight: FontWeight.bold,
                  fontSize: 16,
                  color: kPrimaryNavy,
                ),
              ),
              const Divider(color: kAccentBlue, thickness: 2),
              ...r.education.map((e) => Padding(
                    padding: const EdgeInsets.only(bottom: 12),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          '${e.degree} – ${e.school}',
                          style: const TextStyle(fontWeight: FontWeight.w600),
                        ),
                        Text(
                          '${e.fieldOfStudy}  |  ${e.startDate} – ${e.endDate.isEmpty ? AppLocalizations.t('present') : e.endDate}',
                          style: TextStyle(color: Colors.grey.shade700, fontSize: 13),
                        ),
                      ],
                    ),
                  )),
            ],
            const SizedBox(height: 32),
            SizedBox(
              width: double.infinity,
              child: ElevatedButton.icon(
                icon: const Icon(Icons.picture_as_pdf),
                label: Text(AppLocalizations.t('exportPdf')),
                onPressed: _exportPdf,
              ),
            ),
          ],
        ),
      ),
    );
  }
}

// ---------------------------------------------------------------------------
// RewardedScreen – AppLovin MAX + 15 s fallback
// ---------------------------------------------------------------------------
class RewardedScreen extends StatefulWidget {
  const RewardedScreen({super.key});

  @override
  State<RewardedScreen> createState() => _RewardedScreenState();
}

class _RewardedScreenState extends State<RewardedScreen> {
  bool _loading = true;
  bool _unlocked = false;
  String _status = '';
  Timer? _fallbackTimer;

  @override
  void initState() {
    super.initState();
    _status = AppLocalizations.t('loadingAd');
    _initAndLoadAd();
  }

  @override
  void dispose() {
    _fallbackTimer?.cancel();
    super.dispose();
  }

  Future<void> _initAndLoadAd() async {
    // If keys are missing → immediate fallback unlock after short delay
    if (kAppLovinSdkKey.isEmpty || kAppLovinRewardedAdUnitId.isEmpty) {
      _startFallback();
      return;
    }

    try {
      await AppLovinMAX.initialize(kAppLovinSdkKey);

      AppLovinMAX.setRewardedAdListener(RewardedAdListener(
        onAdLoadedCallback: (ad) {
          _fallbackTimer?.cancel();
          if (mounted) {
            setState(() {
              _loading = false;
              _status = AppLocalizations.t('watchAd');
            });
          }
          AppLovinMAX.showRewardedAd(kAppLovinRewardedAdUnitId);
        },
        onAdLoadFailedCallback: (adUnitId, error) {
          _startFallback();
        },
        onAdDisplayedCallback: (ad) {},
        onAdDisplayFailedCallback: (ad, error) {
          _startFallback();
        },
        onAdClickedCallback: (ad) {},
        onAdHiddenCallback: (ad) {
          // User closed without reward – still allow fallback if not unlocked
          if (!_unlocked && mounted) {
            _startFallback();
          }
        },
        onAdReceivedRewardCallback: (ad, reward) {
          _fallbackTimer?.cancel();
          if (mounted) {
            setState(() {
              _unlocked = true;
              _loading = false;
              _status = AppLocalizations.t('unlocked');
            });
            Future.delayed(const Duration(milliseconds: 600), () {
              if (mounted) Navigator.pop(context, true);
            });
          }
        },
      ));

      AppLovinMAX.loadRewardedAd(kAppLovinRewardedAdUnitId);

      // Safety fallback if ad never loads within 15 seconds
      _fallbackTimer = Timer(const Duration(seconds: 15), () {
        if (!_unlocked && mounted) {
          _startFallback(immediate: true);
        }
      });
    } catch (e) {
      _startFallback();
    }
  }

  void _startFallback({bool immediate = false}) {
    _fallbackTimer?.cancel();
    if (immediate) {
      _doUnlock();
      return;
    }
    // Short visual delay so user sees the message
    if (mounted) {
      setState(() {
        _loading = true;
        _status = AppLocalizations.t('adFailed');
      });
    }
    Future.delayed(const Duration(seconds: 2), _doUnlock);
  }

  void _doUnlock() {
    if (!mounted || _unlocked) return;
    setState(() {
      _unlocked = true;
      _loading = false;
      _status = AppLocalizations.t('unlocked');
    });
    Future.delayed(const Duration(milliseconds: 800), () {
      if (mounted) Navigator.pop(context, true);
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text(AppLocalizations.t('rewardedTitle'))),
      body: Center(
        child: Padding(
          padding: const EdgeInsets.all(24),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              if (_loading) const CircularProgressIndicator(),
              const SizedBox(height: 24),
              Text(
                AppLocalizations.t('rewardedBody'),
                textAlign: TextAlign.center,
                style: const TextStyle(fontSize: 16),
              ),
              const SizedBox(height: 16),
              Text(
                _status,
                textAlign: TextAlign.center,
                style: TextStyle(
                  color: _unlocked ? Colors.green : kAccentBlue,
                  fontWeight: FontWeight.w600,
                ),
              ),
              if (!_loading && !_unlocked) ...[
                const SizedBox(height: 24),
                ElevatedButton(
                  onPressed: () {
                    if (kAppLovinRewardedAdUnitId.isNotEmpty) {
                      AppLovinMAX.showRewardedAd(kAppLovinRewardedAdUnitId);
                    } else {
                      _startFallback(immediate: true);
                    }
                  },
                  child: Text(AppLocalizations.t('watchAd')),
                ),
              ],
            ],
          ),
        ),
      ),
    );
  }
}

// ---------------------------------------------------------------------------
// SettingsScreen – language switcher
// ---------------------------------------------------------------------------
class SettingsScreen extends StatefulWidget {
  const SettingsScreen({super.key});

  @override
  State<SettingsScreen> createState() => _SettingsScreenState();
}

class _SettingsScreenState extends State<SettingsScreen> {
  final _languages = const [
    ('en_GB', 'English (UK)'),
    ('fr', 'Français'),
    ('de', 'Deutsch'),
    ('es', 'Español'),
    ('it', 'Italiano'),
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text(AppLocalizations.t('settings'))),
      body: ListView(
        children: [
          ListTile(
            title: Text(AppLocalizations.t('language')),
            subtitle: Text(
              _languages
                  .firstWhere((e) => e.$1 == AppLocalizations.locale,
                      orElse: () => _languages.first)
                  .$2,
            ),
          ),
          ..._languages.map((lang) {
            final selected = AppLocalizations.locale == lang.$1;
            return RadioListTile<String>(
              title: Text(lang.$2),
              value: lang.$1,
              groupValue: AppLocalizations.locale,
              activeColor: kAccentBlue,
              onChanged: (value) async {
                if (value == null) return;
                await AppLocalizations.setLocale(value);
                setState(() {});
                // Rebuild the whole app so all screens pick up new strings
                if (context.mounted) {
                  Navigator.of(context).popUntil((route) => route.isFirst);
                }
              },
            );
          }),
        ],
      ),
    );
  }
}
