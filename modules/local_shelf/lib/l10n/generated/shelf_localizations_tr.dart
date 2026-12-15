// ignore: unused_import
import 'package:intl/intl.dart' as intl;

import 'shelf_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Turkish (`tr`).
class ShelfLocalizationsTr extends ShelfLocalizations {
  ShelfLocalizationsTr([String locale = 'tr']) : super(locale);

  @override
  String get title => 'Geçici raf';

  @override
  String get barEmpty => 'Sonrası için buraya bırak';

  @override
  String get barDropOver => 'Saklamak için bırak';

  @override
  String barCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count öğe',
      one: '1 öğe',
    );
    return '$_temp0';
  }

  @override
  String barHidden(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count öğe, gizli',
      one: '1 öğe, gizli',
    );
    return '$_temp0';
  }

  @override
  String get barOpen => 'Listeyi aç';

  @override
  String dragAll(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count öğenin hepsini dışarı sürükle',
      one: 'Dışarı sürükle',
    );
    return '$_temp0';
  }

  @override
  String allTile(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Hepsi $count',
    );
    return '$_temp0';
  }

  @override
  String get clear => 'Temizle';

  @override
  String get clearTooltip => 'Her şeyi raftan kaldır';

  @override
  String clearConfirm(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count öğeyi temizle',
    );
    return '$_temp0';
  }

  @override
  String clearConfirmTooltip(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other:
          '$count öğenin hepsini raftan kaldır. Dosyalar olduğu yerde kalır.',
      one: 'Raftan kaldır. Dosya olduğu yerde kalır.',
    );
    return '$_temp0';
  }

  @override
  String get cancel => 'Vazgeç';

  @override
  String get remove => 'Kaldır';

  @override
  String removeTooltip(String name) {
    return '$name öğesini raftan kaldır';
  }

  @override
  String get quickLook => 'Hızlı Bak';

  @override
  String get showInFinder => 'Finder’da göster';

  @override
  String get copy => 'Kopyala';

  @override
  String get missing => 'Taşındı veya silindi';

  @override
  String get kindFile => 'Dosya';

  @override
  String get kindFolder => 'Klasör';

  @override
  String get kindImage => 'Resim';

  @override
  String get kindText => 'Metin';

  @override
  String get kindLink => 'Bağlantı';

  @override
  String get copiedHere => 'Kopyalandı';

  @override
  String get droppedHere => 'Bırakıldı';

  @override
  String fromDevice(String name) {
    return '$name cihazından';
  }

  @override
  String get hiddenItem => 'Gizli';

  @override
  String get empty => 'Rafta henüz bir şey yok';

  @override
  String get emptyNote =>
      'Dosyaları, fotoğrafları, metinleri veya bağlantıları alttaki kutuya bırak. Hepsi bu bilgisayarda kalır.';

  @override
  String get hiddenNote => 'Bu bilgisayarda özel önizlemeler kapalıyken gizli.';

  @override
  String get dragNote =>
      'Herhangi bir şeyi başka bir uygulamaya sürükle veya göndermek için bir cihaza bırak. Boşluk tuşu önizleme gösterir.';

  @override
  String selectedCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count seçili',
    );
    return '$_temp0';
  }

  @override
  String get keepCopies => 'Kopyaları sakla';

  @override
  String keepCopiesBody(String keep) {
    String _temp0 = intl.Intl.selectLogic(
      keep,
      {
        'untilQuit': 'Burada veya diğer cihazlarında kopyaladıkların da, Ferret’ten çıkana kadar rafa gelir. Parolalar asla gelmez.',
        'day': 'Burada veya diğer cihazlarında kopyaladıkların da bir gün boyunca rafa gelir. Parolalar asla gelmez.',
        'other': 'Burada veya diğer cihazlarında kopyaladıkların da 7 gün boyunca rafa gelir. Parolalar asla gelmez.',
      },
    );
    return '$_temp0';
  }

  @override
  String get keepCopiesOffBody =>
      'Burada yalnızca bıraktıkların kalır. Ferret, raf için panonu izlemez.';

  @override
  String get copiesFor => 'Saklama süresi';

  @override
  String get copiesForTooltip =>
      'Kopyaların rafta ne kadar kalacağı. Bıraktıkların sen kaldırana kadar kalır.';

  @override
  String copiesForShort(String keep) {
    String _temp0 = intl.Intl.selectLogic(
      keep,
      {
        'untilQuit': 'Çıkışa kadar',
        'day': '1 gün',
        'other': '7 gün',
      },
    );
    return '$_temp0';
  }

  @override
  String copiesForChoice(String keep) {
    String _temp0 = intl.Intl.selectLogic(
      keep,
      {
        'untilQuit': 'Ferret’ten çıkana kadar',
        'day': 'Bir gün',
        'other': '7 gün',
      },
    );
    return '$_temp0';
  }

  @override
  String get summaryCopies => 'Kopyaları saklar';

  @override
  String get summaryDropped => 'Yalnızca bıraktıkların';

  @override
  String get back => 'Geri';

  @override
  String get reachTitle => 'Sürüklerken';

  @override
  String get springOpen => 'Üzerine gelince aç';

  @override
  String get springOpenBody =>
      'Sürüklediğin şeyi menü çubuğu simgesinde beklet; Mac’inin klasör açma gecikmesinden sonra Ferret rafla birlikte açılır.';

  @override
  String get boxOnDrag => 'Sürüklerken kutu';

  @override
  String get boxOnDragBody =>
      'Dosya veya fotoğraf sürüklerken ekranın kenarından küçük bir raf kayarak gelir. Bir kez atlamak için fn’e basılı tut.';

  @override
  String get boxShows => 'Gösterim';

  @override
  String get boxShowsTooltip =>
      'Kutunun ne zaman kayarak geleceği: sürüklediğin şey ekranın kenarına yaklaşınca veya sürüklemeye başlar başlamaz.';

  @override
  String boxShowsShort(String when) {
    String _temp0 = intl.Intl.selectLogic(
      when,
      {
        'atEdge': 'Kenarda',
        'other': 'Hemen',
      },
    );
    return '$_temp0';
  }

  @override
  String boxShowsChoice(String when) {
    String _temp0 = intl.Intl.selectLogic(
      when,
      {
        'atEdge': 'Kenara sürüklediğimde',
        'other': 'Sürüklemeye başlar başlamaz',
      },
    );
    return '$_temp0';
  }

  @override
  String get shake => 'Sallayarak göster';

  @override
  String get shakeBody =>
      'Sürüklerken imleci salla, raf hemen yanında belirsin.';

  @override
  String get sensitivity => 'Hassasiyet';

  @override
  String get sensitivityTooltip =>
      'Ne kadar sallamak gerektiği. Yüksek, en az sallamayı ister.';

  @override
  String sensitivityChoice(String level) {
    String _temp0 = intl.Intl.selectLogic(
      level,
      {
        'low': 'Düşük',
        'normal': 'Normal',
        'other': 'Yüksek',
      },
    );
    return '$_temp0';
  }

  @override
  String get shiftSummons => 'Bunun yerine ⇧’e bas';

  @override
  String get shiftSummonsBody =>
      'Sallamadan rafı getirmek için sürüklerken ⇧’e basılı tut.';

  @override
  String get ignoredTitle => 'Şuradan sürüklemeleri yok say';

  @override
  String get ignoredNone =>
      'Uygulama yok. Her uygulamadan sürüklemeler rafı getirebilir.';

  @override
  String get ignoredAdd => 'Uygulama ekle';

  @override
  String get ignoredAddTooltip =>
      'Sürüklemelerinin rafı hiç getirmeyeceği açık bir uygulama seç.';

  @override
  String ignoredRemove(String app) {
    return '$app uygulamasını yok saymayı bırak';
  }

  @override
  String get iconDropTitle => 'Simgeye bırakma';

  @override
  String get iconDropTooltip =>
      'Menü çubuğu simgesinin açılmasını beklemeden bıraktığında ne olacağı.';

  @override
  String iconDropShort(String mode) {
    String _temp0 = intl.Intl.selectLogic(
      mode,
      {
        'sendToLast': 'Son cihaz',
        'shelf': 'Raf',
        'other': 'Sor',
      },
    );
    return '$_temp0';
  }

  @override
  String iconDropChoice(String mode) {
    String _temp0 = intl.Intl.selectLogic(
      mode,
      {
        'sendToLast': 'Son cihazıma gönder',
        'shelf': 'Rafa koy',
        'other': 'Her seferinde sor',
      },
    );
    return '$_temp0';
  }

  @override
  String iconDropBody(String mode) {
    String _temp0 = intl.Intl.selectLogic(
      mode,
      {
        'sendToLast': 'Dosyalar, bağlı tek cihazına veya en son kullandığına gider; geri almak için 3 saniyen olur. Metinler ve bağlantılar rafa gider.',
        'shelf': 'Bıraktığın her şey bu Mac’te, rafta kalır.',
        'other': 'Sürüklediğin şey simgeye ulaşır ulaşmaz Ferret açılır; böylece bir cihaz veya rafı seçersin.',
      },
    );
    return '$_temp0';
  }
}
