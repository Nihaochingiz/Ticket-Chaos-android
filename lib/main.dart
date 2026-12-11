import 'package:material_ui/material_ui.dart';
import 'package:shared_preferences/shared_preferences.dart';

const navy = Color(0xFF111827);
const cyan = Color(0xFF22D3EE);
const orange = Color(0xFFFF7A45);
const lime = Color(0xFFA3E635);
const paper = Color(0xFFF8FAFC);

void main() => runApp(const TicketHellApp());

class TicketHellApp extends StatelessWidget {
  const TicketHellApp({super.key});

  @override
  Widget build(BuildContext context) => MaterialApp(
    debugShowCheckedModeBanner: false,
    title: 'Тикетный Ад',
    theme: ThemeData(
      useMaterial3: true,
      brightness: Brightness.light,
      scaffoldBackgroundColor: paper,
      colorScheme: ColorScheme.fromSeed(
        seedColor: cyan,
        brightness: Brightness.light,
        surface: Colors.white,
      ),
      filledButtonTheme: FilledButtonThemeData(
        style: FilledButton.styleFrom(
          backgroundColor: navy,
          foregroundColor: Colors.white,
          padding: const EdgeInsets.symmetric(horizontal: 18, vertical: 15),
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(18),
          ),
        ),
      ),
    ),
    home: const GamePage(),
  );
}

class Choice {
  const Choice(
    this.text,
    this.next, {
    this.sanity = 0,
    this.patience = 0,
    this.coffee = 0,
    this.reputation = 0,
    this.result = '',
  });
  final String text;
  final String next;
  final int sanity;
  final int patience;
  final int coffee;
  final int reputation;
  final String result;
}

class Scene {
  const Scene({
    required this.id,
    required this.chapter,
    required this.speaker,
    required this.title,
    required this.text,
    required this.choices,
    this.ending = false,
  });
  final String id;
  final String chapter;
  final String speaker;
  final String title;
  final String text;
  final List<Choice> choices;
  final bool ending;
}

const scenes = <String, Scene>{
  'intro': Scene(
    id: 'intro',
    chapter: "Понедельник, 09:00",
    speaker: "ПЕРВАЯ ЛИНИЯ",
    title: "Тихая смена",
    text: "Геннадий обещал Николаю тихую смену: «Там всего пять задач». Николай уточнил, сложные ли. Геннадий сказал, что уже назначил их на него, и вышел из чата.",
    choices: [Choice('Открыть первое задание', 'school')],
  ),
  'school': Scene(
    id: 'school',
    chapter: "Задание 1 из 5",
    speaker: "ДИРЕКТОР ШКОЛЫ",
    title: "Поздравить директора с открытием",
    text: "В понедельник сайт школы английского завис. Николай предположил, что проблема в коде. «Исключено. У нас профессиональная Python-разработчица». Через несколько дней сайт снова лёг. Николай повторил свою версию: проблема наверняка в коде. Директор повторил, что у них профессиональная разработчица и проблемы в коде быть не может.\n\nНа третий раз директор звонит сам: «Я нашёл проблему. Сам. Смотрите на экран, пусть вам будет стыдно».\n\nОн открывает папку и показывает на index.py: «Вот в этом файле проблема. А вы всё про какой-то код».",
    choices: [
      Choice(
        "Отлично, что нашли. Теперь откроем файл.",
        'folder',
        reputation: 1,
        patience: -1,
        result: "Внутри код. Директор смотрит пару секунд: «Ну вот. Теперь и вы нашли».",
      ),
      Choice(
        "Это и есть код, про который я говорил в понедельник.",
        'folder',
        sanity: 2,
        result: "«В понедельник это была ваша версия. Сегодня я вам файл показываю».",
      ),
      Choice(
        "Дать директору самому подвести итог.",
        'folder',
        reputation: -1,
        sanity: 2,
        result: "Директор диктует: «Я локализовал проблему в файле. Техподдержка подтвердила наличие кода». Николай добавляет ссылку на понедельник. «Уберите. Зачем людям читать расследование с середины?»",
      ),
    ],
  ),
  'folder': Scene(
    id: 'folder',
    chapter: "Задание 2 из 5",
    speaker: "СЕМЁН, ИТ-ОТДЕЛ",
    title: "Найти файлик",
    text:
        "Пётр получил бумажный документ, и ему нужен файлик, чтобы упаковать его. "
        "Приходит он в IT-отдел к своему знакомому Семёну.\n\n"
        "— Сём, у тебя файлик есть?\n"
        "— Нет.\n"
        "— Ну поищи, мне там нужно…\n\n"
        "Семён сворачивает окна. Ищет нужный файл на рабочем столе.\n\n"
        "— Ну нет его, — говорит Семён.\n"
        "— Ну был же тут когда-то у тебя у рабочего стола. Точно нет? Я видел его неделю назад.\n\n"
        "Семён отвечает:\n\n"
        "— ДА Я НЕ ЕБУ, КАКОЙ ФАЙЛ ТЕБЕ НУЖЕН. МНЕ НИЧЕГО НЕ ПРИХОДИЛО "
        "ни на почту, ни в мессенджер. СКАЖИ ХОТЬ РАСШИРЕНИЕ ФАЙЛА ИЛИ НАЗВАНИЕ!\n\n"
        "Коллега вытаскивает из-под кружки прозрачный файлик для бумаг: «Вот этот. Можно?»",
    choices: [
      Choice(
        "Молча подать чистый файлик.",
        'one_c',
        sanity: 2,
        result: "Коллега берёт его: «А папка у вас есть?» Семён, глядя ему прямо в глаза, медленно убирает руку с мыши.",
      ),
      Choice(
        "Спросить Семёна, зачем он проверял почту.",
        'one_c',
        sanity: 1,
        result: "«Потому что он сказал “у тебя”. У меня, блядь, кроме почты, уже ничего своего нет». Коллега возвращает кружку: «Кружка вроде твоя».",
      ),
      Choice(
        "Написать в общий чат «Файл найден».",
        'one_c',
        reputation: 1,
        patience: -1,
        result: "Геннадий просит скинуть ему тоже. Николай фотографирует файлик. Геннадий просит переслать оригинал.",
      ),
    ],
  ),
  'one_c': Scene(
    id: 'one_c',
    chapter: "Задание 3 из 5",
    speaker: "БУХГАЛТЕРИЯ",
    title: "Вернуть круглый одинэс",
    text: "«У меня был одинэс круглый и одинэс квадратный, а теперь они оба белые и квадратные, и я в них запуталась».\n\nНиколай подключается. На экране два белых ярлыка: «1С» и «1С новая». Новая была новой при прошлом главбухе. Какой из них круглый, пользовательница готова показать рукой. Камера у неё выключена.",
    choices: [
      Choice(
        "Восстановить иконки.",
        'meeting',
        reputation: 1,
        patience: -1,
        result: "«Ага, теперь вижу. Мне нужен третий». Третий — калькулятор. Она называла его «одинэс без пароля».",
      ),
      Choice(
        "Переименовать нужный ярлык в «Рабочая база».",
        'meeting',
        reputation: 1,
        result: "Через пять минут новый тикет: «У меня пропал одинэс, зато появилась какая-то рабочая база».",
      ),
      Choice(
        "Спросить, не пробовала ли она читать подписи.",
        'meeting',
        sanity: 1,
        patience: -1,
        result: "В черепной коробке Николая эта реплика звучит идеально. Вслух он успевает сказать только «Не пробовали…». «Перезагружать? Конечно. Я монитор два раза выключила».",
      ),
    ],
  ),
  'meeting': Scene(
    id: 'meeting',
    chapter: "Задание 4 из 5",
    speaker: "ДИМА, ОБЩИЙ СОЗВОН",
    title: "Прекратить дуть в руководство",
    text: "Дима нажимает кнопку на гарнитуре. Решает, что выключил микрофон, и выдувает из него пыль. Дует старательно, с перерывами на вдох. Первые десять секунд все думают, что это директор тяжело реагирует на квартальный отчёт.\n\n— Дима. Хватит дуть мне в ухо.\n— А как вы поняли, что это я?\n— У вас камера включена.",
    choices: [
      Choice(
        "Выключить Диме микрофон и написать в личку.",
        'sound',
        reputation: 1,
        patience: -1,
        result: "Дима благодарит. Через минуту встаёт и начинает протирать камеру футболкой. Николай пишет второе сообщение.",
      ),
      Choice(
        "Спросить про шумоподавление.",
        'sound',
        sanity: 2,
        result: "«Да, включено. Слышно только меня, да?» Руководитель вздыхает: «Дима, я слышал, как ты набираешь воздух».",
      ),
      Choice(
        "Записать в протоколе «Помехи устранены».",
        'sound',
        reputation: 1,
        result: "Руководитель возвращает документ: «Добавьте, кем созданы. А то Дима опять запишет себе устранение».",
      ),
    ],
  ),
  'sound': Scene(
    id: 'sound',
    chapter: "Задание 5 из 5",
    speaker: "ПОЛЬЗОВАТЕЛЬ, 17:59",
    title: "Сделать погромче",
    text: "— У меня не работает звук!\n— Воткните колонки в зелёный разъём.\n— Всё равно не работает.\n— Сделайте погромче.\n— Спасибо, заработало.\n\nИз трубки раздаётся голос самого Николая: «Сделайте погромче». С задержкой. Пользователь поставил телефон на громкую связь и поднёс его к колонкам, чтобы Николай тоже убедился.",
    choices: [
      Choice(
        "Попросить выключить громкую связь.",
        'shift_done',
        patience: -1,
        result: "Пользователь выключает колонки. После паузы: «Так. Звук опять не работает. Хорошо, что вы ещё на линии».",
      ),
      Choice(
        "Закрыть тикет с причиной «Громкость стояла на нуле».",
        'shift_done',
        reputation: 2,
        result: "Пять звёзд: «До звонка мы тоже крутили колёсико. Мастер подсказал в другую сторону».",
      ),
      Choice(
        "Выдохнуть «Блядь» и завершить звонок.",
        'shift_done',
        sanity: 2,
        result: "В отзыве: «Мастер искренне обрадовался, что всё получилось».",
      ),
    ],
  ),
  'shift_done': Scene(
    id: 'shift_done',
    chapter: "Смена завершена",
    speaker: "ПЕРВАЯ ЛИНИЯ",
    title: "Закрыто обращений: 5 из 5",
    text: "Геннадий пишет: «Видишь, говорил же, тихая смена». Николай уже надел куртку. Из открытого ноутбука вдруг доносится голос Димы: «Коллеги, меня теперь не слышно?»",
    choices: [],
    ending: true,
  ),
};

class GamePage extends StatefulWidget {
  const GamePage({super.key});
  @override
  State<GamePage> createState() => _GamePageState();
}

class _GamePageState extends State<GamePage> {
  String _sceneId = 'intro';
  int _sanity = 7;
  int _patience = 7;
  int _coffee = 3;
  int _reputation = 5;
  int _tickets = 0;
  String _lastResult = '';
  bool _ready = false;
  bool _started = false;
  bool _hasSave = false;

  @override
  void initState() {
    super.initState();
    _load();
  }

  Future<void> _load() async {
    final prefs = await SharedPreferences.getInstance();
    final saved = prefs.getString('fiveQuestScene');
    if (!mounted) return;
    setState(() {
      _hasSave = saved != null && scenes.containsKey(saved);
      if (saved != null && _hasSave) {
        _sceneId = saved;
        _sanity = prefs.getInt('sanity') ?? 7;
        _patience = prefs.getInt('patience') ?? 7;
        _coffee = prefs.getInt('coffee') ?? 3;
        _reputation = prefs.getInt('reputation') ?? 5;
        _tickets = prefs.getInt('tickets') ?? 0;
        _lastResult = prefs.getString('lastResult') ?? '';
      }
      _ready = true;
    });
  }

  Future<void> _save() async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.setString('fiveQuestScene', _sceneId);
    await prefs.setString('lastResult', _lastResult);
    await prefs.setInt('sanity', _sanity);
    await prefs.setInt('patience', _patience);
    await prefs.setInt('coffee', _coffee);
    await prefs.setInt('reputation', _reputation);
    await prefs.setInt('tickets', _tickets);
  }

  void _newGame() {
    setState(() {
      _sceneId = 'intro';
      _sanity = 7;
      _patience = 7;
      _coffee = 3;
      _reputation = 5;
      _tickets = 0;
      _lastResult = '';
      _started = true;
      _hasSave = true;
    });
    _save();
  }

  void _choose(Choice choice) {
    setState(() {
      _sanity = (_sanity + choice.sanity).clamp(0, 10);
      _patience = (_patience + choice.patience).clamp(0, 10);
      _coffee = (_coffee + choice.coffee).clamp(0, 10);
      _reputation = (_reputation + choice.reputation).clamp(0, 10);
      if (_sceneId != 'intro') {
        _tickets++;
      }
      _lastResult = choice.result;
      _sceneId = choice.next;
    });
    _save();
  }

  @override
  Widget build(BuildContext context) {
    if (!_ready) {
      return const Scaffold(body: Center(child: CircularProgressIndicator()));
    }
    if (!_started) {
      return _StartScreen(
        hasSave: _hasSave,
        onNew: _newGame,
        onContinue: () => setState(() => _started = true),
      );
    }
    final scene = scenes[_sceneId]!;
    return Scaffold(
      body: SafeArea(
        child: Column(
          children: [
            _Header(
              tickets: _tickets,
              onExit: () => setState(() => _started = false),
            ),
            _Stats(
              sanity: _sanity,
              patience: _patience,
              coffee: _coffee,
              reputation: _reputation,
            ),
            Expanded(
              child: ListView(
                key: ValueKey(scene.id),
                padding: const EdgeInsets.fromLTRB(16, 10, 16, 24),
                children: [
                  ClipRRect(
                    borderRadius: BorderRadius.circular(24),
                    child: SizedBox(
                      height: 190,
                      child: Image.asset(
                        'assets/images/support_chaos.png',
                        fit: BoxFit.cover,
                        alignment: const Alignment(-0.45, -0.15),
                      ),
                    ),
                  ),
                  const SizedBox(height: 14),
                  if (_lastResult.isNotEmpty)
                    Container(
                      padding: const EdgeInsets.all(12),
                      decoration: BoxDecoration(
                        color: const Color(0xFFE7F9FC),
                        borderRadius: BorderRadius.circular(16),
                        border: Border.all(color: cyan.withValues(alpha: .5)),
                      ),
                      child: Row(
                        children: [
                          const Icon(Icons.terminal, color: navy),
                          const SizedBox(width: 10),
                          Expanded(
                            child: Text(
                              _lastResult,
                              style: const TextStyle(
                                fontSize: 13,
                                fontWeight: FontWeight.w600,
                              ),
                            ),
                          ),
                        ],
                      ),
                    ),
                  const SizedBox(height: 14),
                  Container(
                    padding: const EdgeInsets.all(20),
                    decoration: BoxDecoration(
                      color: Colors.white,
                      borderRadius: BorderRadius.circular(24),
                      boxShadow: const [
                        BoxShadow(
                          color: Color(0x140F172A),
                          blurRadius: 20,
                          offset: Offset(0, 8),
                        ),
                      ],
                    ),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          scene.chapter.toUpperCase(),
                          style: const TextStyle(
                            color: orange,
                            fontWeight: FontWeight.w900,
                            letterSpacing: 1.2,
                            fontSize: 11,
                          ),
                        ),
                        const SizedBox(height: 6),
                        Text(
                          scene.speaker,
                          style: const TextStyle(
                            color: Color(0xFF0891B2),
                            fontWeight: FontWeight.w800,
                            fontSize: 12,
                          ),
                        ),
                        const SizedBox(height: 8),
                        Text(
                          scene.title,
                          style: const TextStyle(
                            color: navy,
                            fontWeight: FontWeight.w900,
                            fontSize: 24,
                            height: 1.08,
                          ),
                        ),
                        const SizedBox(height: 14),
                        Text(
                          scene.text,
                          style: const TextStyle(
                            color: Color(0xFF374151),
                            fontSize: 16,
                            height: 1.48,
                          ),
                        ),
                      ],
                    ),
                  ),
                  const SizedBox(height: 16),
                  if (scene.ending) ...[
                    FilledButton.icon(
                      onPressed: _newGame,
                      icon: const Icon(Icons.replay),
                      label: const Text('НАЧАТЬ НОВУЮ СМЕНУ'),
                    ),
                  ] else ...[
                    const Text(
                      'ВАШ ОТВЕТ',
                      style: TextStyle(
                        color: navy,
                        fontWeight: FontWeight.w900,
                        letterSpacing: 1.1,
                        fontSize: 12,
                      ),
                    ),
                    const SizedBox(height: 9),
                    for (var i = 0; i < scene.choices.length; i++)
                      Padding(
                        padding: const EdgeInsets.only(bottom: 10),
                        child: OutlinedButton(
                          onPressed: () => _choose(scene.choices[i]),
                          style: OutlinedButton.styleFrom(
                            backgroundColor: Colors.white,
                            foregroundColor: navy,
                            side: const BorderSide(color: Color(0xFFD8DEE9)),
                            padding: const EdgeInsets.all(16),
                            alignment: Alignment.centerLeft,
                            shape: RoundedRectangleBorder(
                              borderRadius: BorderRadius.circular(18),
                            ),
                          ),
                          child: Row(
                            children: [
                              Container(
                                width: 29,
                                height: 29,
                                alignment: Alignment.center,
                                decoration: BoxDecoration(
                                  color: i == 0
                                      ? cyan
                                      : i == 1
                                      ? orange
                                      : lime,
                                  borderRadius: BorderRadius.circular(9),
                                ),
                                child: Text(
                                  '${i + 1}',
                                  style: const TextStyle(
                                    color: navy,
                                    fontWeight: FontWeight.w900,
                                  ),
                                ),
                              ),
                              const SizedBox(width: 12),
                              Expanded(
                                child: Text(
                                  scene.choices[i].text,
                                  style: const TextStyle(
                                    fontWeight: FontWeight.w700,
                                    height: 1.25,
                                  ),
                                ),
                              ),
                            ],
                          ),
                        ),
                      ),
                  ],
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class _StartScreen extends StatelessWidget {
  const _StartScreen({
    required this.hasSave,
    required this.onNew,
    required this.onContinue,
  });
  final bool hasSave;
  final VoidCallback onNew;
  final VoidCallback onContinue;
  @override
  Widget build(BuildContext context) => Scaffold(
    body: Stack(
      fit: StackFit.expand,
      children: [
        Image.asset(
          'assets/images/support_chaos.png',
          fit: BoxFit.cover,
          alignment: const Alignment(-0.55, -0.1),
        ),
        const DecoratedBox(
          decoration: BoxDecoration(
            gradient: LinearGradient(
              begin: Alignment.topCenter,
              end: Alignment.bottomCenter,
              colors: [Color(0x22000000), Color(0xF2111827)],
              stops: [.25, .78],
            ),
          ),
        ),
        SafeArea(
          child: Padding(
            padding: const EdgeInsets.all(24),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                const Spacer(),
                Container(
                  padding: const EdgeInsets.symmetric(
                    horizontal: 12,
                    vertical: 7,
                  ),
                  decoration: BoxDecoration(
                    color: cyan,
                    borderRadius: BorderRadius.circular(12),
                  ),
                  child: const Text(
                    'ТЕКСТОВАЯ RPG',
                    style: TextStyle(
                      color: navy,
                      fontWeight: FontWeight.w900,
                      letterSpacing: 1.3,
                    ),
                  ),
                ),
                const SizedBox(height: 14),
                const Text(
                  'ТИКЕТНЫЙ\nАД',
                  style: TextStyle(
                    color: Colors.white,
                    fontWeight: FontWeight.w900,
                    fontSize: 55,
                    height: .88,
                    letterSpacing: -2,
                  ),
                ),
                const SizedBox(height: 12),
                const Text(
                  '18+  •  Первая линия. Последняя нервная клетка.',
                  style: TextStyle(color: Colors.white70, fontSize: 17),
                ),
                const SizedBox(height: 28),
                SizedBox(
                  width: double.infinity,
                  child: FilledButton.icon(
                    onPressed: onNew,
                    icon: const Icon(Icons.play_arrow),
                    label: const Text('НОВАЯ СМЕНА'),
                  ),
                ),
                if (hasSave) ...[
                  const SizedBox(height: 10),
                  SizedBox(
                    width: double.infinity,
                    child: OutlinedButton.icon(
                      onPressed: onContinue,
                      icon: const Icon(Icons.history),
                      label: const Text('ПРОДОЛЖИТЬ'),
                      style: OutlinedButton.styleFrom(
                        foregroundColor: Colors.white,
                        side: const BorderSide(color: Colors.white54),
                        padding: const EdgeInsets.symmetric(vertical: 15),
                      ),
                    ),
                  ),
                ],
              ],
            ),
          ),
        ),
      ],
    ),
  );
}

class _Header extends StatelessWidget {
  const _Header({required this.tickets, required this.onExit});
  final int tickets;
  final VoidCallback onExit;
  @override
  Widget build(BuildContext context) => Padding(
    padding: const EdgeInsets.fromLTRB(12, 8, 12, 4),
    child: Row(
      children: [
        IconButton(onPressed: onExit, icon: const Icon(Icons.menu)),
        const Expanded(
          child: Text(
            'ТИКЕТНЫЙ АД',
            style: TextStyle(
              color: navy,
              fontWeight: FontWeight.w900,
              letterSpacing: .6,
            ),
          ),
        ),
        Container(
          padding: const EdgeInsets.symmetric(horizontal: 11, vertical: 7),
          decoration: BoxDecoration(
            color: navy,
            borderRadius: BorderRadius.circular(12),
          ),
          child: Row(
            children: [
              const Icon(Icons.confirmation_number, color: cyan, size: 17),
              const SizedBox(width: 5),
              Text(
                '$tickets',
                style: const TextStyle(
                  color: Colors.white,
                  fontWeight: FontWeight.w800,
                ),
              ),
            ],
          ),
        ),
      ],
    ),
  );
}

class _Stats extends StatelessWidget {
  const _Stats({
    required this.sanity,
    required this.patience,
    required this.coffee,
    required this.reputation,
  });
  final int sanity, patience, coffee, reputation;
  @override
  Widget build(BuildContext context) => SizedBox(
    height: 52,
    child: ListView(
      scrollDirection: Axis.horizontal,
      padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 5),
      children: [
        _Stat('Психика', sanity, Icons.psychology, cyan),
        _Stat('Терпение', patience, Icons.hourglass_bottom, orange),
        _Stat('Кофе', coffee, Icons.coffee, const Color(0xFFB7791F)),
        _Stat(
          'Репутация',
          reputation,
          Icons.workspace_premium,
          const Color(0xFF7C3AED),
        ),
      ],
    ),
  );
}

class _Stat extends StatelessWidget {
  const _Stat(this.label, this.value, this.icon, this.color);
  final String label;
  final int value;
  final IconData icon;
  final Color color;
  @override
  Widget build(BuildContext context) => Container(
    margin: const EdgeInsets.only(right: 8),
    padding: const EdgeInsets.symmetric(horizontal: 10),
    decoration: BoxDecoration(
      color: Colors.white,
      borderRadius: BorderRadius.circular(14),
      border: Border.all(color: const Color(0xFFE5E7EB)),
    ),
    child: Row(
      children: [
        Icon(icon, size: 18, color: color),
        const SizedBox(width: 5),
        Text(
          '$label $value',
          style: const TextStyle(
            color: navy,
            fontWeight: FontWeight.w700,
            fontSize: 12,
          ),
        ),
      ],
    ),
  );
}
