import 'dart:async';
import 'dart:math';
import 'package:flutter/material.dart';

void main() => runApp(const SpeedRushApp());

const bg = Color(0xFF070A10);
const panel = Color(0xFF111722);
const red = Color(0xFFFF2438);
const yellow = Color(0xFFFFC400);
const blue = Color(0xFF25A7FF);
const purple = Color(0xFF9B4DFF);

class SpeedRushApp extends StatelessWidget {
  const SpeedRushApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Speed Rush',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        brightness: Brightness.dark,
        scaffoldBackgroundColor: bg,
        colorScheme: ColorScheme.fromSeed(seedColor: red, brightness: Brightness.dark),
        fontFamily: 'Arial',
      ),
      home: const GameShell(),
    );
  }
}

class GameShell extends StatefulWidget {
  const GameShell({super.key});
  @override
  State<GameShell> createState() => _GameShellState();
}

class _GameShellState extends State<GameShell> {
  int tab = 0;
  int coins = 25680;
  int gems = 320;
  String car = 'Blaze X';

  void go(int i) => setState(() => tab = i);

  @override
  Widget build(BuildContext context) {
    final pages = [
      HomePage(coins: coins, gems: gems, onPlay: () => go(1)),
      RacePage(onFinish: (reward) {
        setState(() => coins += reward);
      }),
      GaragePage(car: car, onCarChanged: (v) => setState(() => car = v)),
      LeaderboardPage(),
      ProfilePage(car: car),
    ];

    return Scaffold(
      body: SafeArea(child: pages[tab]),
      bottomNavigationBar: BottomNavigationBar(
        currentIndex: tab,
        onTap: go,
        type: BottomNavigationBarType.fixed,
        backgroundColor: const Color(0xFF0C111A),
        selectedItemColor: red,
        unselectedItemColor: Colors.white38,
        items: const [
          BottomNavigationBarItem(icon: Icon(Icons.home_rounded), label: 'Home'),
          BottomNavigationBarItem(icon: Icon(Icons.flag_rounded), label: 'Race'),
          BottomNavigationBarItem(icon: Icon(Icons.directions_car_rounded), label: 'Garage'),
          BottomNavigationBarItem(icon: Icon(Icons.emoji_events_rounded), label: 'Rank'),
          BottomNavigationBarItem(icon: Icon(Icons.person_rounded), label: 'Profile'),
        ],
      ),
    );
  }
}

class TopBar extends StatelessWidget {
  final int coins, gems;
  const TopBar({super.key, this.coins = 25680, this.gems = 320});

  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        const Icon(Icons.menu, color: Colors.white70),
        const Spacer(),
        _currency(Icons.monetization_on, '$coins', yellow),
        const SizedBox(width: 10),
        _currency(Icons.diamond, '$gems', purple),
        const SizedBox(width: 8),
        const CircleAvatar(
          radius: 15,
          backgroundColor: panel,
          child: Icon(Icons.add, size: 18),
        )
      ],
    );
  }

  Widget _currency(IconData icon, String value, Color color) => Row(
    children: [
      Icon(icon, size: 18, color: color),
      const SizedBox(width: 3),
      Text(value, style: const TextStyle(fontWeight: FontWeight.bold)),
    ],
  );
}

class HomePage extends StatelessWidget {
  final int coins, gems;
  final VoidCallback onPlay;
  const HomePage({super.key, required this.coins, required this.gems, required this.onPlay});

  @override
  Widget build(BuildContext context) {
    return SingleChildScrollView(
      padding: const EdgeInsets.fromLTRB(16, 12, 16, 24),
      child: Column(
        children: [
          TopBar(coins: coins, gems: gems),
          const SizedBox(height: 18),
          Row(children: [
            const CircleAvatar(radius: 27, child: Icon(Icons.person)),
            const SizedBox(width: 12),
            const Expanded(child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
              Text('RACER', style: TextStyle(fontSize: 17, fontWeight: FontWeight.w800)),
              Text('LEVEL 12   •   1200 / 2500 XP', style: TextStyle(color: Colors.white54, fontSize: 11)),
            ])),
            IconButton(onPressed: () {}, icon: const Icon(Icons.card_giftcard, color: yellow)),
          ]),
          const SizedBox(height: 18),
          Container(
            height: 340,
            decoration: BoxDecoration(
              borderRadius: BorderRadius.circular(26),
              gradient: const LinearGradient(begin: Alignment.topCenter, end: Alignment.bottomCenter,
                colors: [Color(0xFF18293B), Color(0xFF080B10)]),
              border: Border.all(color: Colors.white10),
            ),
            child: Stack(children: [
              Positioned.fill(child: CustomPaint(painter: SpeedLinesPainter())),
              const Center(child: CarIllustration(color: red, size: 230)),
              const Positioned(
                top: 20, left: 20,
                child: Text('SPEED\nRUSH', style: TextStyle(fontSize: 38, fontWeight: FontWeight.w900,
                  fontStyle: FontStyle.italic, height: .9)),
              ),
              Positioned(
                bottom: 20, left: 22, right: 22,
                child: SizedBox(height: 58, child: ElevatedButton(
                  onPressed: onPlay,
                  style: ElevatedButton.styleFrom(backgroundColor: yellow, foregroundColor: Colors.black,
                    shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16))),
                  child: const Text('PLAY  ››', style: TextStyle(fontSize: 22, fontWeight: FontWeight.w900)),
                )),
              )
            ]),
          ),
          const SizedBox(height: 18),
          Row(children: [
            _homeCard(Icons.flag, 'CAREER', '12%', blue),
            const SizedBox(width: 10),
            _homeCard(Icons.people, 'MULTIPLAYER', 'ONLINE', purple),
          ]),
          const SizedBox(height: 10),
          Row(children: [
            _homeCard(Icons.local_fire_department, 'EVENTS', '3 ACTIVE', yellow),
            const SizedBox(width: 10),
            _homeCard(Icons.card_giftcard, 'DAILY', 'REWARD', red),
          ]),
        ],
      ),
    );
  }

  Widget _homeCard(IconData icon, String title, String sub, Color c) => Expanded(
    child: Container(
      padding: const EdgeInsets.all(14),
      decoration: BoxDecoration(color: panel, borderRadius: BorderRadius.circular(16)),
      child: Row(children: [
        Icon(icon, color: c),
        const SizedBox(width: 8),
        Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
          Text(title, style: const TextStyle(fontSize: 11, fontWeight: FontWeight.bold)),
          Text(sub, style: TextStyle(fontSize: 10, color: c)),
        ])
      ]),
    ),
  );
}

class RacePage extends StatefulWidget {
  final void Function(int) onFinish;
  const RacePage({super.key, required this.onFinish});
  @override
  State<RacePage> createState() => _RacePageState();
}

class _RacePageState extends State<RacePage> {
  double speed = 0;
  double progress = .35;
  int position = 2;
  bool nitro = false;
  Timer? timer;

  @override
  void initState() {
    super.initState();
    timer = Timer.periodic(const Duration(milliseconds: 180), (_) {
      if (!mounted) return;
      setState(() {
        speed += nitro ? 10 : 4;
        if (speed > 278) speed = 278;
        progress += nitro ? .012 : .004;
        if (progress >= 1) {
          progress = 1;
          timer?.cancel();
          widget.onFinish(1200);
          _showFinish();
        }
      });
    });
  }

  void _showFinish() {
    Future.delayed(const Duration(milliseconds: 200), () {
      if (!mounted) return;
      showDialog(context: context, builder: (_) => AlertDialog(
        backgroundColor: panel,
        title: const Text('🏁 FINISH!'),
        content: const Text('You finished the race and earned 1,200 coins.'),
        actions: [TextButton(onPressed: () => Navigator.pop(context), child: const Text('OK'))],
      ));
    });
  }

  @override
  void dispose() { timer?.cancel(); super.dispose(); }

  @override
  Widget build(BuildContext context) {
    return Stack(children: [
      Positioned.fill(child: CustomPaint(painter: RoadPainter(progress))),
      Padding(
        padding: const EdgeInsets.all(14),
        child: Column(children: [
          Row(children: [
            _badge('POS', '$position/6'),
            const SizedBox(width: 8),
            _badge('DIST', '${(progress * 100).round()}%'),
            const Spacer(),
            Text('${speed.round()}', style: const TextStyle(fontSize: 40, fontWeight: FontWeight.w900)),
            const Text(' KM/H', style: TextStyle(color: Colors.white60)),
          ]),
          const Spacer(),
          Row(crossAxisAlignment: CrossAxisAlignment.end, children: [
            IconButton(onPressed: () {}, icon: const Icon(Icons.chevron_left, size: 42)),
            const Spacer(),
            Speedometer(speed: speed),
            const Spacer(),
            GestureDetector(
              onTapDown: (_) => setState(() => nitro = true),
              onTapUp: (_) => setState(() => nitro = false),
              onTapCancel: () => setState(() => nitro = false),
              child: Container(
                width: 76, height: 76,
                decoration: BoxDecoration(shape: BoxShape.circle, color: blue, boxShadow: [
                  BoxShadow(color: blue.withOpacity(.55), blurRadius: 20)
                ]),
                child: const Icon(Icons.local_gas_station, size: 38),
              ),
            ),
          ]),
          const SizedBox(height: 18),
          LinearProgressIndicator(value: progress, minHeight: 7,
            backgroundColor: Colors.white12, color: red),
          const SizedBox(height: 8),
          Text(nitro ? 'NITRO BOOST!' : 'HOLD THE LINE', style: const TextStyle(
            fontWeight: FontWeight.w800, letterSpacing: 2)),
        ])
      )
    ]);
  }

  Widget _badge(String a, String b) => Container(
    padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
    decoration: BoxDecoration(color: Colors.black54, borderRadius: BorderRadius.circular(10)),
    child: Column(children: [Text(a, style: const TextStyle(fontSize: 9, color: Colors.white54)),
      Text(b, style: const TextStyle(fontWeight: FontWeight.w900))]),
  );
}

class GaragePage extends StatefulWidget {
  final String car;
  final void Function(String) onCarChanged;
  const GaragePage({super.key, required this.car, required this.onCarChanged});
  @override
  State<GaragePage> createState() => _GaragePageState();
}

class _GaragePageState extends State<GaragePage> {
  final cars = ['Blaze X', 'Phantom GT', 'Inferno', 'Thunder'];
  int selected = 0;

  @override
  void initState() {
    super.initState();
    selected = max(0, cars.indexOf(widget.car));
  }

  @override
  Widget build(BuildContext context) {
    return SingleChildScrollView(padding: const EdgeInsets.all(16), child: Column(children: [
      const TopBar(),
      const SizedBox(height: 16),
      const Text('GARAGE', style: TextStyle(fontSize: 24, fontWeight: FontWeight.w900)),
      const SizedBox(height: 12),
      Container(height: 310, decoration: BoxDecoration(
        color: panel, borderRadius: BorderRadius.circular(24),
        border: Border.all(color: Colors.white10)),
        child: Column(children: [
          const SizedBox(height: 12),
          Text(cars[selected], style: const TextStyle(fontSize: 22, fontWeight: FontWeight.w900)),
          const Expanded(child: Center(child: CarIllustration(color: blue, size: 240))),
          const Padding(
            padding: EdgeInsets.symmetric(horizontal: 20),
            child: Stats(),
          ),
          const SizedBox(height: 14),
        ]),
      ),
      const SizedBox(height: 18),
      Row(children: [
        _button(Icons.brush, 'PAINT', purple),
        _button(Icons.upgrade, 'UPGRADE', blue),
        _button(Icons.tune, 'CUSTOM', yellow),
      ]),
      const SizedBox(height: 18),
      SizedBox(height: 95, child: ListView.separated(
        scrollDirection: Axis.horizontal, itemCount: cars.length,
        separatorBuilder: (_, __) => const SizedBox(width: 10),
        itemBuilder: (_, i) => GestureDetector(
          onTap: () {
            setState(() => selected = i);
            widget.onCarChanged(cars[i]);
          },
          child: Container(width: 120, decoration: BoxDecoration(
            color: i == selected ? const Color(0xFF172B3D) : panel,
            borderRadius: BorderRadius.circular(14),
            border: Border.all(color: i == selected ? blue : Colors.white10)),
            child: Center(child: CarMini(color: [red, blue, purple, Colors.white][i]))),
        ),
      )),
    ]));
  }

  Widget _button(IconData icon, String text, Color color) => Expanded(
    child: Container(margin: const EdgeInsets.symmetric(horizontal: 4), padding: const EdgeInsets.all(13),
      decoration: BoxDecoration(color: panel, borderRadius: BorderRadius.circular(14)),
      child: Column(children: [Icon(icon, color: color), const SizedBox(height: 5),
        Text(text, style: const TextStyle(fontSize: 10, fontWeight: FontWeight.bold))])),
  );
}

class LeaderboardPage extends StatelessWidget {
  final players = const [
    ['1', 'SpeedKing', '2:15.45'],
    ['2', 'MaxGhost', '2:16.32'],
    ['3', 'NitroBoy', '2:17.81'],
    ['4', 'FastLane', '2:18.67'],
    ['5', 'DarkRider', '2:19.04'],
    ['12', 'You (Racer)', '2:25.67'],
  ];
  const LeaderboardPage({super.key});

  @override
  Widget build(BuildContext context) => ListView(
    padding: const EdgeInsets.all(16),
    children: [
      const TopBar(),
      const SizedBox(height: 20),
      const Text('LEADERBOARD', style: TextStyle(fontSize: 24, fontWeight: FontWeight.w900)),
      const SizedBox(height: 14),
      Row(children: ['GLOBAL', 'FRIENDS', 'COUNTRY'].map((x) => Expanded(
        child: Container(margin: const EdgeInsets.all(3), padding: const EdgeInsets.all(10),
          decoration: BoxDecoration(color: x == 'GLOBAL' ? red : panel, borderRadius: BorderRadius.circular(10)),
          child: Center(child: Text(x, style: const TextStyle(fontSize: 10, fontWeight: FontWeight.bold)))),
      )).toList()),
      const SizedBox(height: 12),
      ...players.map((p) => Container(
        margin: const EdgeInsets.only(bottom: 8),
        padding: const EdgeInsets.all(15),
        decoration: BoxDecoration(color: p[0] == '12' ? const Color(0xFF32151A) : panel,
          borderRadius: BorderRadius.circular(14)),
        child: Row(children: [
          SizedBox(width: 35, child: Text(p[0], style: const TextStyle(fontWeight: FontWeight.w900))),
          const CircleAvatar(radius: 16, child: Icon(Icons.person, size: 17)),
          const SizedBox(width: 12),
          Expanded(child: Text(p[1], style: const TextStyle(fontWeight: FontWeight.bold))),
          Text(p[2], style: const TextStyle(color: yellow, fontWeight: FontWeight.w900)),
        ]),
      )),
    ],
  );
}

class ProfilePage extends StatelessWidget {
  final String car;
  const ProfilePage({super.key, required this.car});

  @override
  Widget build(BuildContext context) => ListView(padding: const EdgeInsets.all(16), children: [
    const TopBar(),
    const SizedBox(height: 20),
    const Center(child: CircleAvatar(radius: 45, child: Icon(Icons.person, size: 45))),
    const SizedBox(height: 10),
    const Center(child: Text('RACER', style: TextStyle(fontSize: 24, fontWeight: FontWeight.w900))),
    const Center(child: Text('LEVEL 12', style: TextStyle(color: yellow))),
    const SizedBox(height: 22),
    Row(children: [
      _stat('RACES', '128'), _stat('WINS', '85'), _stat('WIN RATE', '66%'),
    ]),
    const SizedBox(height: 10),
    Row(children: [
      _stat('EARNINGS', '250,680'), _stat('CARS', '12/28'), _stat('BEST RANK', '#12'),
    ]),
    const SizedBox(height: 20),
    Container(padding: const EdgeInsets.all(18), decoration: BoxDecoration(color: panel, borderRadius: BorderRadius.circular(18)),
      child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
        const Text('FAVORITE CAR', style: TextStyle(color: Colors.white54, fontSize: 11)),
        const SizedBox(height: 6),
        Text(car, style: const TextStyle(fontSize: 20, fontWeight: FontWeight.w900)),
        const Center(child: CarIllustration(color: Colors.green, size: 210)),
      ]))
  ]);

  Widget _stat(String a, String b) => Expanded(child: Container(margin: const EdgeInsets.all(4),
    padding: const EdgeInsets.all(14), decoration: BoxDecoration(color: panel, borderRadius: BorderRadius.circular(14)),
    child: Column(children: [Text(b, style: const TextStyle(fontSize: 17, fontWeight: FontWeight.w900)),
      const SizedBox(height: 4), Text(a, style: const TextStyle(fontSize: 9, color: Colors.white54))])));
}

class Stats extends StatelessWidget {
  const Stats({super.key});
  @override
  Widget build(BuildContext context) => Column(children: [
    _s('TOP SPEED', .82, '420 KM/H'), _s('ACCELERATION', .71, '4.1 S'),
    _s('HANDLING', .62, '8.3'), _s('NITRO', .77, '9.2'),
  ]);
  Widget _s(String name, double v, String value) => Padding(
    padding: const EdgeInsets.symmetric(vertical: 3),
    child: Row(children: [
      SizedBox(width: 90, child: Text(name, style: const TextStyle(fontSize: 9, color: Colors.white60))),
      Expanded(child: LinearProgressIndicator(value: v, color: yellow, backgroundColor: Colors.white10, minHeight: 5)),
      const SizedBox(width: 8), SizedBox(width: 65, child: Text(value, textAlign: TextAlign.right,
        style: const TextStyle(fontSize: 10, fontWeight: FontWeight.bold))),
    ]),
  );
}

class Speedometer extends StatelessWidget {
  final double speed;
  const Speedometer({super.key, required this.speed});
  @override
  Widget build(BuildContext context) => SizedBox(width: 135, height: 90,
    child: CustomPaint(painter: SpeedometerPainter(speed)));
}

class SpeedometerPainter extends CustomPainter {
  final double speed;
  SpeedometerPainter(this.speed);
  @override
  void paint(Canvas c, Size s) {
    final p = Paint()..style = PaintingStyle.stroke..strokeWidth = 8..color = Colors.white12;
    final center = Offset(s.width / 2, s.height);
    final r = s.width * .42;
    c.drawArc(Rect.fromCircle(center: center, radius: r), pi, pi, false, p);
    p.color = red;
    c.drawArc(Rect.fromCircle(center: center, radius: r), pi, pi * (speed / 300).clamp(0, 1), false, p);
    final tp = TextPainter(text: TextSpan(text: '${speed.round()}', style: const TextStyle(fontSize: 22, fontWeight: FontWeight.w900)),
      textDirection: TextDirection.ltr)..layout();
    tp.paint(c, Offset(center.dx - tp.width/2, center.dy - 34));
  }
  @override bool shouldRepaint(covariant SpeedometerPainter old) => old.speed != speed;
}

class CarIllustration extends StatelessWidget {
  final Color color;
  final double size;
  const CarIllustration({super.key, required this.color, required this.size});
  @override
  Widget build(BuildContext context) => CustomPaint(size: Size(size, size * .55), painter: CarPainter(color));
}

class CarMini extends StatelessWidget {
  final Color color;
  const CarMini({super.key, required this.color});
  @override
  Widget build(BuildContext context) => CustomPaint(size: const Size(100, 55), painter: CarPainter(color));
}

class CarPainter extends CustomPainter {
  final Color color;
  CarPainter(this.color);
  @override
  void paint(Canvas c, Size s) {
    final body = Paint()..color = color;
    final dark = Paint()..color = Colors.black87;
    final glass = Paint()..color = const Color(0xFF182638);
    final y = s.height * .35;
    final path = Path()
      ..moveTo(s.width*.08, y+s.height*.30)
      ..quadraticBezierTo(s.width*.20, y, s.width*.36, y)
      ..lineTo(s.width*.50, y-s.height*.20)
      ..quadraticBezierTo(s.width*.63, y-s.height*.22, s.width*.77, y)
      ..quadraticBezierTo(s.width*.92, y+s.height*.04, s.width*.96, y+s.height*.30)
      ..lineTo(s.width*.88, y+s.height*.48)
      ..lineTo(s.width*.13, y+s.height*.48)
      ..close();
    c.drawPath(path, body);
    final window = Path()
      ..moveTo(s.width*.39, y)
      ..lineTo(s.width*.50, y-s.height*.16)
      ..lineTo(s.width*.61, y-s.height*.16)
      ..lineTo(s.width*.70, y)
      ..close();
    c.drawPath(window, glass);
    c.drawOval(Rect.fromCenter(center: Offset(s.width*.22, y+s.height*.46), width: s.width*.18, height: s.height*.22), dark);
    c.drawOval(Rect.fromCenter(center: Offset(s.width*.78, y+s.height*.46), width: s.width*.18, height: s.height*.22), dark);
    final light = Paint()..color = Colors.white70;
    c.drawOval(Rect.fromCenter(center: Offset(s.width*.16, y+s.height*.28), width: s.width*.07, height: s.height*.04), light);
    c.drawOval(Rect.fromCenter(center: Offset(s.width*.84, y+s.height*.28), width: s.width*.07, height: s.height*.04), light);
  }
  @override bool shouldRepaint(covariant CarPainter old) => old.color != color;
}

class SpeedLinesPainter extends CustomPainter {
  @override
  void paint(Canvas c, Size s) {
    final p = Paint()..color = Colors.white12..strokeWidth = 2;
    for (int i=0;i<35;i++) {
      final x = (i * 71.0) % s.width;
      final y = (i * 43.0) % s.height;
      c.drawLine(Offset(x,y), Offset(x+20,y+45), p);
    }
  }
  @override bool shouldRepaint(covariant CustomPainter old) => false;
}

class RoadPainter extends CustomPainter {
  final double progress;
  RoadPainter(this.progress);
  @override
  void paint(Canvas c, Size s) {
    final sky = Paint()..color = const Color(0xFF19344B);
    c.drawRect(Offset.zero & s, sky);
    final road = Paint()..color = const Color(0xFF22262D);
    final roadPath = Path()
      ..moveTo(s.width*.38, s.height*.45)
      ..lineTo(s.width*.62, s.height*.45)
      ..lineTo(s.width, s.height)
      ..lineTo(0, s.height)..close();
    c.drawPath(roadPath, road);
    final lane = Paint()..color = Colors.white24..strokeWidth = 6;
    c.drawLine(Offset(s.width*.5, s.height*.5), Offset(s.width*.5, s.height), lane);
    final car = CarPainter(red);
    car.paint(c, Size(s.width*.48, s.width*.25));
    c.save();
    c.translate(s.width*.26, s.height*.68);
    c.scale(1.0);
    c.restore();
  }
  @override bool shouldRepaint(covariant RoadPainter old) => old.progress != progress;
}
