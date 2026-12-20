import 'package:flutter/material.dart';
import 'data/hamwe_data.dart';

void main() {
  runApp(const HamweMuMahoroApp());
}

class HamweMuMahoroApp extends StatefulWidget {
  const HamweMuMahoroApp({super.key});

  @override
  State<HamweMuMahoroApp> createState() => _HamweMuMahoroAppState();
}

class _HamweMuMahoroAppState extends State<HamweMuMahoroApp> {
  bool _isKirundi = false;
  bool _entered = false;
  String _userName = 'Citoyen';
  final List<HamweActivity> _activities = initialHamweActivities
      .map((a) => HamweActivity(
            id: a.id,
            titleFr: a.titleFr,
            titleRn: a.titleRn,
            category: a.category,
            location: a.location,
            date: a.date,
            organizer: a.organizer,
            participants: a.participants,
            joined: a.joined,
          ))
      .toList();
  final List<String> _reports = [];

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Hamwe Mu Mahoro',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        colorScheme: ColorScheme.fromSeed(
          seedColor: const Color(0xFF00695C),
          primary: const Color(0xFF00695C),
          secondary: const Color(0xFFFF8F00),
        ),
        useMaterial3: true,
        scaffoldBackgroundColor: const Color(0xFFF3F8F7),
      ),
      home: !_entered
          ? HamweWelcomeScreen(
              isKirundi: _isKirundi,
              onLanguageChanged: (v) => setState(() => _isKirundi = v),
              onEnter: (name) {
                setState(() {
                  _userName = name.isEmpty ? 'Citoyen' : name;
                  _entered = true;
                });
              },
            )
          : HamweMainShell(
              isKirundi: _isKirundi,
              userName: _userName,
              activities: _activities,
              reports: _reports,
              onLanguageChanged: (v) => setState(() => _isKirundi = v),
              onToggleJoin: (i) {
                setState(() {
                  final a = _activities[i];
                  a.joined = !a.joined;
                  a.participants += a.joined ? 1 : -1;
                });
              },
              onAddReport: (msg) => setState(() => _reports.insert(0, msg)),
              onBackHome: () => setState(() => _entered = false),
            ),
    );
  }
}

class HamweWelcomeScreen extends StatefulWidget {
  final bool isKirundi;
  final ValueChanged<bool> onLanguageChanged;
  final ValueChanged<String> onEnter;

  const HamweWelcomeScreen({
    super.key,
    required this.isKirundi,
    required this.onLanguageChanged,
    required this.onEnter,
  });

  @override
  State<HamweWelcomeScreen> createState() => _HamweWelcomeScreenState();
}

class _HamweWelcomeScreenState extends State<HamweWelcomeScreen> {
  final _nameCtrl = TextEditingController();

  @override
  void dispose() {
    _nameCtrl.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final rn = widget.isKirundi;
    return Scaffold(
      body: SafeArea(
        child: ListView(
          padding: const EdgeInsets.all(20),
          children: [
            const SizedBox(height: 12),
            Container(
              padding: const EdgeInsets.all(22),
              decoration: BoxDecoration(
                gradient: const LinearGradient(
                  colors: [Color(0xFF004D40), Color(0xFF00796B)],
                  begin: Alignment.topLeft,
                  end: Alignment.bottomRight,
                ),
                borderRadius: BorderRadius.circular(18),
              ),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  const Text(
                    'HAMWE MU MAHORO',
                    style: TextStyle(color: Colors.white, fontSize: 23, fontWeight: FontWeight.bold),
                  ),
                  const SizedBox(height: 8),
                  Text(
                    rn
                        ? '« Ivyo twemera birashobora gutandukana, ariko kazoza kacu n’igihugu cacu ni bimwe. »'
                        : '« Nos croyances peuvent être différentes, mais notre avenir et notre communauté sont communs. »',
                    style: const TextStyle(color: Color(0xFFFFE082), fontSize: 13.5, fontWeight: FontWeight.w600),
                  ),
                  const SizedBox(height: 10),
                  Text(
                    rn
                        ? 'Kaze kuri Hamwe Mu Mahoro. Umuntu wese arafise ikibanza ngaha. Twubake hamwe amahoro n’ugufashanya.'
                        : 'Ici, chaque personne a sa place. Construisons ensemble une communauté fondée sur le respect, la solidarité et la paix.',
                    style: const TextStyle(color: Colors.white70, fontSize: 13, height: 1.35),
                  ),
                ],
              ),
            ),
            const SizedBox(height: 18),
            Text(
              rn ? 'Hitamwo ururimi' : 'Choisir la langue',
              style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 15),
            ),
            const SizedBox(height: 8),
            SegmentedButton<bool>(
              segments: const [
                ButtonSegment(value: false, label: Text('Français'), icon: Icon(Icons.language)),
                ButtonSegment(value: true, label: Text('Kirundi'), icon: Icon(Icons.translate)),
              ],
              selected: {rn},
              onSelectionChanged: (s) => widget.onLanguageChanged(s.first),
            ),
            const SizedBox(height: 16),
            TextField(
              controller: _nameCtrl,
              decoration: InputDecoration(
                labelText: rn ? 'Izina canke pseudonyme' : 'Nom ou pseudonyme (sans religion demandée)',
                border: const OutlineInputBorder(),
                filled: true,
                fillColor: Colors.white,
              ),
            ),
            const SizedBox(height: 18),
            SizedBox(
              height: 54,
              child: ElevatedButton.icon(
                style: ElevatedButton.styleFrom(
                  backgroundColor: const Color(0xFF00695C),
                  foregroundColor: Colors.white,
                  shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(14)),
                ),
                icon: const Icon(Icons.handshake),
                label: Text(
                  rn ? 'TANGURA' : 'COMMENCER',
                  style: const TextStyle(fontSize: 15, fontWeight: FontWeight.bold),
                ),
                onPressed: () => widget.onEnter(_nameCtrl.text.trim()),
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class HamweMainShell extends StatefulWidget {
  final bool isKirundi;
  final String userName;
  final List<HamweActivity> activities;
  final List<String> reports;
  final ValueChanged<bool> onLanguageChanged;
  final ValueChanged<int> onToggleJoin;
  final ValueChanged<String> onAddReport;
  final VoidCallback onBackHome;

  const HamweMainShell({
    super.key,
    required this.isKirundi,
    required this.userName,
    required this.activities,
    required this.reports,
    required this.onLanguageChanged,
    required this.onToggleJoin,
    required this.onAddReport,
    required this.onBackHome,
  });

  @override
  State<HamweMainShell> createState() => _HamweMainShellState();
}

class _HamweMainShellState extends State<HamweMainShell> {
  int _tab = 0;

  @override
  Widget build(BuildContext context) {
    final rn = widget.isKirundi;
    final pages = [
      HamweActivitiesScreen(
        isKirundi: rn,
        activities: widget.activities,
        onToggleJoin: widget.onToggleJoin,
      ),
      HamweDialogueScreen(isKirundi: rn),
      HamwePeaceAcademyScreen(isKirundi: rn),
      HamweReportAndAdminScreen(
        isKirundi: rn,
        activities: widget.activities,
        reports: widget.reports,
        onAddReport: widget.onAddReport,
      ),
    ];

    return Scaffold(
      appBar: AppBar(
        backgroundColor: const Color(0xFF00695C),
        foregroundColor: Colors.white,
        title: const Text('Hamwe Mu Mahoro', style: TextStyle(fontSize: 17, fontWeight: FontWeight.bold)),
        actions: [
          IconButton(icon: const Icon(Icons.home_outlined), onPressed: widget.onBackHome),
          TextButton(
            onPressed: () => widget.onLanguageChanged(!rn),
            child: Container(
              padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 4),
              decoration: BoxDecoration(color: Colors.white, borderRadius: BorderRadius.circular(8)),
              child: Text(
                rn ? 'FR' : 'RN',
                style: const TextStyle(color: Color(0xFF00695C), fontWeight: FontWeight.bold, fontSize: 12),
              ),
            ),
          ),
        ],
      ),
      body: pages[_tab],
      bottomNavigationBar: NavigationBar(
        selectedIndex: _tab,
        onDestinationSelected: (i) => setState(() => _tab = i),
        destinations: [
          NavigationDestination(
            icon: const Icon(Icons.groups_outlined),
            selectedIcon: const Icon(Icons.groups),
            label: rn ? 'Ibikorwa' : 'Activités',
          ),
          NavigationDestination(
            icon: const Icon(Icons.forum_outlined),
            selectedIcon: const Icon(Icons.forum),
            label: rn ? 'Ikiyago' : 'Dialogue',
          ),
          NavigationDestination(
            icon: const Icon(Icons.school_outlined),
            selectedIcon: const Icon(Icons.school),
            label: rn ? 'Amahoro' : 'Académie',
          ),
          NavigationDestination(
            icon: const Icon(Icons.shield_outlined),
            selectedIcon: const Icon(Icons.shield),
            label: rn ? 'Suivi' : 'Suivi',
          ),
        ],
      ),
    );
  }
}

class HamweActivitiesScreen extends StatelessWidget {
  final bool isKirundi;
  final List<HamweActivity> activities;
  final ValueChanged<int> onToggleJoin;

  const HamweActivitiesScreen({
    super.key,
    required this.isKirundi,
    required this.activities,
    required this.onToggleJoin,
  });

  @override
  Widget build(BuildContext context) {
    final rn = isKirundi;
    return ListView.builder(
      padding: const EdgeInsets.all(16),
      itemCount: activities.length,
      itemBuilder: (context, i) {
        final a = activities[i];
        return Card(
          margin: const EdgeInsets.only(bottom: 12),
          child: Padding(
            padding: const EdgeInsets.all(14),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Row(
                  children: [
                    Container(
                      padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 3),
                      decoration: BoxDecoration(
                        color: const Color(0xFFE0F2F1),
                        borderRadius: BorderRadius.circular(6),
                      ),
                      child: Text(a.category, style: const TextStyle(fontSize: 11.5, fontWeight: FontWeight.bold, color: Color(0xFF004D40))),
                    ),
                    const Spacer(),
                    Text(a.date, style: const TextStyle(fontSize: 12, color: Colors.black54)),
                  ],
                ),
                const SizedBox(height: 8),
                Text(rn ? a.titleRn : a.titleFr, style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 15.5)),
                const SizedBox(height: 4),
                Text('📍 ${a.location} · ${a.organizer}', style: const TextStyle(fontSize: 12.5, color: Colors.black54)),
                const SizedBox(height: 10),
                Row(
                  children: [
                    Text('${a.participants} ${rn ? 'abitavye' : 'participants'}', style: const TextStyle(fontWeight: FontWeight.w600, fontSize: 13)),
                    const Spacer(),
                    ElevatedButton(
                      style: ElevatedButton.styleFrom(
                        backgroundColor: a.joined ? Colors.grey.shade700 : const Color(0xFF00695C),
                        foregroundColor: Colors.white,
                      ),
                      onPressed: () => onToggleJoin(i),
                      child: Text(a.joined ? (rn ? 'Uraryitabiriye ✓' : 'Inscrit ✓') : (rn ? 'Kwitaba' : 'Participer')),
                    ),
                  ],
                ),
              ],
            ),
          ),
        );
      },
    );
  }
}

class HamweDialogueScreen extends StatelessWidget {
  final bool isKirundi;
  const HamweDialogueScreen({super.key, required this.isKirundi});

  @override
  Widget build(BuildContext context) {
    final rn = isKirundi;
    return ListView.builder(
      padding: const EdgeInsets.all(16),
      itemCount: hamweDialogueTopics.length,
      itemBuilder: (context, i) {
        final t = hamweDialogueTopics[i];
        final qs = rn ? t.questionsRn : t.questionsFr;
        return Card(
          margin: const EdgeInsets.only(bottom: 12),
          child: Padding(
            padding: const EdgeInsets.all(16),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(rn ? t.titleRn : t.titleFr, style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 15.5, color: Color(0xFF004D40))),
                const SizedBox(height: 8),
                ...qs.map((q) => Padding(
                      padding: const EdgeInsets.only(top: 6),
                      child: Text('• $q', style: const TextStyle(fontSize: 13.5, height: 1.35)),
                    )),
              ],
            ),
          ),
        );
      },
    );
  }
}

class HamwePeaceAcademyScreen extends StatelessWidget {
  final bool isKirundi;
  const HamwePeaceAcademyScreen({super.key, required this.isKirundi});

  @override
  Widget build(BuildContext context) {
    final rn = isKirundi;
    return ListView.builder(
      padding: const EdgeInsets.all(16),
      itemCount: hamwePeaceLessons.length,
      itemBuilder: (context, i) {
        final l = hamwePeaceLessons[i];
        final points = rn ? l.pointsRn : l.pointsFr;
        return Card(
          margin: const EdgeInsets.only(bottom: 12),
          child: ExpansionTile(
            initiallyExpanded: i == 0,
            leading: Text(l.icon, style: const TextStyle(fontSize: 26)),
            title: Text(rn ? l.titleRn : l.titleFr, style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 15)),
            children: [
              Padding(
                padding: const EdgeInsets.fromLTRB(16, 0, 16, 14),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: points
                      .map((p) => Padding(
                            padding: const EdgeInsets.only(top: 6),
                            child: Text('• $p', style: const TextStyle(fontSize: 13.5, height: 1.35)),
                          ))
                      .toList(),
                ),
              ),
            ],
          ),
        );
      },
    );
  }
}

class HamweReportAndAdminScreen extends StatefulWidget {
  final bool isKirundi;
  final List<HamweActivity> activities;
  final List<String> reports;
  final ValueChanged<String> onAddReport;

  const HamweReportAndAdminScreen({
    super.key,
    required this.isKirundi,
    required this.activities,
    required this.reports,
    required this.onAddReport,
  });

  @override
  State<HamweReportAndAdminScreen> createState() => _HamweReportAndAdminScreenState();
}

class _HamweReportAndAdminScreenState extends State<HamweReportAndAdminScreen> {
  final _ctrl = TextEditingController();

  @override
  void dispose() {
    _ctrl.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final rn = widget.isKirundi;
    final totalParticipants = widget.activities.fold<int>(0, (s, a) => s + a.participants);

    return ListView(
      padding: const EdgeInsets.all(16),
      children: [
        Card(
          color: const Color(0xFFE0F2F1),
          child: Padding(
            padding: const EdgeInsets.all(16),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(rn ? 'IBIHARURO (DEMO)' : 'TABLEAU DE BORD (DÉMO)', style: const TextStyle(fontWeight: FontWeight.bold, color: Color(0xFF004D40))),
                const SizedBox(height: 6),
                Text('${widget.activities.length} ${rn ? 'ibikorwa' : 'activités ouvertes'} · $totalParticipants ${rn ? 'abitavye' : 'participants mobilisés'}'),
                Text('${widget.reports.length} ${rn ? 'ivyamenyeshejwe mu ibanga' : 'signalements confidentiels'}'),
              ],
            ),
          ),
        ),
        const SizedBox(height: 16),
        Text(
          rn ? 'MENYESHA IVANGURA MU IBANGA' : 'SIGNALER UNE DISCRIMINATION (CONFIDENTIEL)',
          style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 14, color: Color(0xFF00695C)),
        ),
        const SizedBox(height: 8),
        TextField(
          controller: _ctrl,
          maxLines: 3,
          decoration: InputDecoration(
            hintText: rn ? 'Andika icabaye...' : 'Décrivez la situation ou demandez un facilitateur...',
            border: const OutlineInputBorder(),
            filled: true,
            fillColor: Colors.white,
          ),
        ),
        const SizedBox(height: 10),
        ElevatedButton.icon(
          style: ElevatedButton.styleFrom(
            backgroundColor: const Color(0xFF00695C),
            foregroundColor: Colors.white,
            minimumSize: const Size(double.infinity, 48),
          ),
          icon: const Icon(Icons.lock_outline),
          label: Text(rn ? 'RUNGIKA MU IBANGA' : 'ENVOYER EN CONFIDENTIALITÉ'),
          onPressed: () {
            final text = _ctrl.text.trim();
            if (text.isEmpty) return;
            widget.onAddReport(text);
            _ctrl.clear();
          },
        ),
        if (widget.reports.isNotEmpty) ...[
          const SizedBox(height: 14),
          ...widget.reports.map((r) => Card(
                margin: const EdgeInsets.only(bottom: 8),
                child: ListTile(
                  leading: const Icon(Icons.shield, color: Color(0xFF00695C)),
                  title: Text(r, style: const TextStyle(fontSize: 13.5)),
                  subtitle: Text(rn ? 'Statut : Reçu (hors-ligne)' : 'Statut : Reçu (mode démo hors-ligne)'),
                ),
              )),
        ],
      ],
    );
  }
}
