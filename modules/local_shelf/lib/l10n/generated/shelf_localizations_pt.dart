// ignore: unused_import
import 'package:intl/intl.dart' as intl;

import 'shelf_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Portuguese (`pt`).
class ShelfLocalizationsPt extends ShelfLocalizations {
  ShelfLocalizationsPt([String locale = 'pt']) : super(locale);

  @override
  String get title => 'Área temporária';

  @override
  String get barEmpty => 'Solte aqui para guardar para depois';

  @override
  String get barDropOver => 'Solte para guardar';

  @override
  String barCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count itens',
      one: '1 item',
    );
    return '$_temp0';
  }

  @override
  String barHidden(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count itens, ocultos',
      one: '1 item, oculto',
    );
    return '$_temp0';
  }

  @override
  String get barOpen => 'Abrir a lista';

  @override
  String dragAll(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Arraste os $count para fora',
      one: 'Arraste para fora',
    );
    return '$_temp0';
  }

  @override
  String allTile(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Todos ($count)',
    );
    return '$_temp0';
  }

  @override
  String get clear => 'Limpar';

  @override
  String get clearTooltip => 'Tirar tudo da área temporária';

  @override
  String clearConfirm(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Limpar $count',
    );
    return '$_temp0';
  }

  @override
  String clearConfirmTooltip(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other:
          'Tira os $count da área temporária. Os arquivos continuam onde estão.',
      one: 'Tira da área temporária. O arquivo continua onde está.',
    );
    return '$_temp0';
  }

  @override
  String get cancel => 'Cancelar';

  @override
  String get remove => 'Remover';

  @override
  String removeTooltip(String name) {
    return 'Tirar $name da área temporária';
  }

  @override
  String get quickLook => 'Visualização Rápida';

  @override
  String get showInFinder => 'Mostrar no Finder';

  @override
  String get copy => 'Copiar';

  @override
  String get missing => 'Movido ou excluído';

  @override
  String get kindFile => 'Arquivo';

  @override
  String get kindFolder => 'Pasta';

  @override
  String get kindImage => 'Imagem';

  @override
  String get kindText => 'Texto';

  @override
  String get kindLink => 'Link';

  @override
  String get copiedHere => 'Copiado';

  @override
  String get droppedHere => 'Solto';

  @override
  String fromDevice(String name) {
    return 'De $name';
  }

  @override
  String get hiddenItem => 'Oculto';

  @override
  String get empty => 'Nada na área temporária ainda';

  @override
  String get emptyNote =>
      'Solte arquivos, fotos, texto ou links na caixa lá embaixo. Tudo fica neste computador.';

  @override
  String get hiddenNote =>
      'Oculto enquanto as prévias privadas estão desativadas neste computador.';

  @override
  String get dragNote =>
      'Arraste qualquer item para outro app, ou para um dispositivo para enviá-lo. A barra de espaço mostra uma prévia.';

  @override
  String selectedCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count selecionados',
    );
    return '$_temp0';
  }

  @override
  String get keepCopies => 'Manter cópias';

  @override
  String keepCopiesBody(String keep) {
    String _temp0 = intl.Intl.selectLogic(
      keep,
      {
        'untilQuit': 'O que você copia aqui ou nos seus outros dispositivos também vai para a área temporária, até você fechar o Ferret. Senhas nunca vão.',
        'day': 'O que você copia aqui ou nos seus outros dispositivos também vai para a área temporária, por um dia. Senhas nunca vão.',
        'other': 'O que você copia aqui ou nos seus outros dispositivos também vai para a área temporária, por 7 dias. Senhas nunca vão.',
      },
    );
    return '$_temp0';
  }

  @override
  String get keepCopiesOffBody =>
      'Só o que você solta fica aqui. O Ferret não observa sua área de transferência para a área temporária.';

  @override
  String get copiesFor => 'Manter por';

  @override
  String get copiesForTooltip =>
      'Por quanto tempo as cópias ficam na área temporária. O que você solta fica até você tirar.';

  @override
  String copiesForShort(String keep) {
    String _temp0 = intl.Intl.selectLogic(
      keep,
      {
        'untilQuit': 'Até fechar',
        'day': '1 dia',
        'other': '7 dias',
      },
    );
    return '$_temp0';
  }

  @override
  String copiesForChoice(String keep) {
    String _temp0 = intl.Intl.selectLogic(
      keep,
      {
        'untilQuit': 'Até você fechar o Ferret',
        'day': 'Por um dia',
        'other': 'Por 7 dias',
      },
    );
    return '$_temp0';
  }

  @override
  String get summaryCopies => 'Mantém cópias';

  @override
  String get summaryDropped => 'Só o que você solta';

  @override
  String get back => 'Voltar';

  @override
  String get reachTitle => 'Ao arrastar';

  @override
  String get springOpen => 'Abrir ao passar';

  @override
  String get springOpenBody =>
      'Segure um arraste sobre o ícone da barra de menus e o Ferret abre com a área temporária, após o atraso de abertura automática do seu Mac.';

  @override
  String get boxOnDrag => 'Caixa ao arrastar';

  @override
  String get boxOnDragBody =>
      'Uma pequena área temporária surge na lateral da tela enquanto você arrasta arquivos ou fotos. Segure fn para ignorá-la uma vez.';

  @override
  String get boxShows => 'Aparece';

  @override
  String get boxShowsTooltip =>
      'Quando a caixa surge: quando o arraste chega perto da lateral da tela, ou assim que você começa a arrastar.';

  @override
  String boxShowsShort(String when) {
    String _temp0 = intl.Intl.selectLogic(
      when,
      {
        'atEdge': 'Na borda',
        'other': 'Na hora',
      },
    );
    return '$_temp0';
  }

  @override
  String boxShowsChoice(String when) {
    String _temp0 = intl.Intl.selectLogic(
      when,
      {
        'atEdge': 'Quando eu arrasto até a borda',
        'other': 'Assim que eu arrasto',
      },
    );
    return '$_temp0';
  }

  @override
  String get shake => 'Agitar para mostrar';

  @override
  String get shakeBody =>
      'Agite o ponteiro enquanto arrasta e a área temporária aparece bem ao lado dele.';

  @override
  String get sensitivity => 'Sensibilidade';

  @override
  String get sensitivityTooltip =>
      'O quanto é preciso agitar. Alta exige o mínimo.';

  @override
  String sensitivityChoice(String level) {
    String _temp0 = intl.Intl.selectLogic(
      level,
      {
        'low': 'Baixa',
        'normal': 'Normal',
        'other': 'Alta',
      },
    );
    return '$_temp0';
  }

  @override
  String get shiftSummons => 'Segurar ⇧ em vez disso';

  @override
  String get shiftSummonsBody =>
      'Segure ⇧ ao arrastar para trazer a área temporária sem agitar.';

  @override
  String get ignoredTitle => 'Ignorar arrastes de';

  @override
  String get ignoredNone =>
      'Nenhum app. Arrastes de qualquer app podem trazer a área temporária.';

  @override
  String get ignoredAdd => 'Adicionar app';

  @override
  String get ignoredAddTooltip =>
      'Escolha um app aberto cujos arrastes nunca trazem a área temporária.';

  @override
  String ignoredRemove(String app) {
    return 'Parar de ignorar $app';
  }

  @override
  String get iconDropTitle => 'Soltar no ícone';

  @override
  String get iconDropTooltip =>
      'O que acontece quando você solta no ícone da barra de menus sem esperar ele abrir.';

  @override
  String iconDropShort(String mode) {
    String _temp0 = intl.Intl.selectLogic(
      mode,
      {
        'sendToLast': 'Último dispositivo',
        'shelf': 'Área temporária',
        'other': 'Perguntar',
      },
    );
    return '$_temp0';
  }

  @override
  String iconDropChoice(String mode) {
    String _temp0 = intl.Intl.selectLogic(
      mode,
      {
        'sendToLast': 'Enviar para meu último dispositivo',
        'shelf': 'Colocar na área temporária',
        'other': 'Perguntar sempre',
      },
    );
    return '$_temp0';
  }

  @override
  String iconDropBody(String mode) {
    String _temp0 = intl.Intl.selectLogic(
      mode,
      {
        'sendToLast': 'Os arquivos vão para o seu único dispositivo conectado, ou para o que você usou por último, com 3 segundos para desfazer. Texto e links vão para a área temporária.',
        'shelf': 'Tudo que você solta fica neste Mac, na área temporária.',
        'other': 'O Ferret abre assim que o arraste chega ao ícone, para você escolher um dispositivo ou a área temporária.',
      },
    );
    return '$_temp0';
  }
}
