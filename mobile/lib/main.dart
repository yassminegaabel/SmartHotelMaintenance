import 'package:flutter/material.dart';

void main() => runApp(const SmartHotelApp());

class SmartHotelApp extends StatelessWidget {
  const SmartHotelApp({super.key});

  @override
  Widget build(BuildContext context) {
    const blue = Color(0xFF2563EB);
    return MaterialApp(
      title: 'Smart Hotel Maintenance',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        colorScheme: ColorScheme.fromSeed(seedColor: blue),
        scaffoldBackgroundColor: const Color(0xFFF5F7FB),
        useMaterial3: true,
        fontFamily: 'Roboto',
      ),
      home: const TechnicianHomePage(),
    );
  }
}

class TechnicianHomePage extends StatelessWidget {
  const TechnicianHomePage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        backgroundColor: Colors.white,
        title: const Row(
          children: [
            CircleAvatar(
              backgroundColor: Color(0xFFEFF5FF),
              child: Icon(Icons.handyman_outlined, color: Color(0xFF2563EB)),
            ),
            SizedBox(width: 12),
            Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text('Smart Hotel', style: TextStyle(fontSize: 15, fontWeight: FontWeight.w700)),
                Text('ESPACE TECHNICIEN', style: TextStyle(fontSize: 9, letterSpacing: 1.1, color: Color(0xFF8793A5))),
              ],
            ),
          ],
        ),
        actions: [
          IconButton(onPressed: () {}, icon: const Icon(Icons.notifications_none_outlined)),
          const Padding(
            padding: EdgeInsets.only(right: 16),
            child: CircleAvatar(
              radius: 17,
              backgroundColor: Color(0xFFEDE9FE),
              child: Text('MD', style: TextStyle(color: Color(0xFF5143AD), fontSize: 10, fontWeight: FontWeight.w700)),
            ),
          ),
        ],
      ),
      body: ListView(
        padding: const EdgeInsets.all(18),
        children: [
          const Text('Bonjour, Marc 👋', style: TextStyle(fontSize: 23, fontWeight: FontWeight.w700, color: Color(0xFF15243A))),
          const SizedBox(height: 6),
          const Text('Voici votre activité pour aujourd’hui.', style: TextStyle(fontSize: 13, color: Color(0xFF8792A4))),
          const SizedBox(height: 18),
          const Row(
            children: [
              Expanded(child: _SummaryCard(label: 'À traiter', value: '04', icon: Icons.assignment_outlined, tint: Color(0xFFEFF6FF), ink: Color(0xFF2563EB))),
              SizedBox(width: 10),
              Expanded(child: _SummaryCard(label: 'Terminées', value: '12', icon: Icons.task_alt, tint: Color(0xFFEAFaf3), ink: Color(0xFF059669))),
            ],
          ),
          const SizedBox(height: 24),
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              const Text('Mes interventions', style: TextStyle(fontSize: 16, fontWeight: FontWeight.w700)),
              TextButton(onPressed: () {}, child: const Text('Tout voir')),
            ],
          ),
          const SizedBox(height: 4),
          const _WorkOrderCard(
            reference: 'INC-2026-0412',
            title: 'Climatisation en panne',
            location: 'Chambre 204 · Bâtiment principal',
            priority: 'Haute',
            status: 'En cours',
            icon: Icons.ac_unit_outlined,
            color: Color(0xFF2563EB),
          ),
          const _WorkOrderCard(
            reference: 'INC-2026-0411',
            title: 'Fuite sous lavabo',
            location: 'Chambre 108 · Bâtiment principal',
            priority: 'Moyenne',
            status: 'À accepter',
            icon: Icons.water_drop_outlined,
            color: Color(0xFF0891B2),
          ),
        ],
      ),
      bottomNavigationBar: NavigationBar(
        selectedIndex: 0,
        destinations: const [
          NavigationDestination(icon: Icon(Icons.home_outlined), label: 'Accueil'),
          NavigationDestination(icon: Icon(Icons.assignment_outlined), label: 'Interventions'),
          NavigationDestination(icon: Icon(Icons.qr_code_scanner), label: 'Scanner'),
          NavigationDestination(icon: Icon(Icons.person_outline), label: 'Profil'),
        ],
      ),
    );
  }
}

class _SummaryCard extends StatelessWidget {
  const _SummaryCard({required this.label, required this.value, required this.icon, required this.tint, required this.ink});

  final String label;
  final String value;
  final IconData icon;
  final Color tint;
  final Color ink;

  @override
  Widget build(BuildContext context) {
    return Card(
      child: Padding(
        padding: const EdgeInsets.all(14),
        child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
          CircleAvatar(radius: 17, backgroundColor: tint, child: Icon(icon, size: 18, color: ink)),
          const SizedBox(height: 12),
          Text(value, style: const TextStyle(fontSize: 22, fontWeight: FontWeight.w700)),
          Text(label, style: const TextStyle(fontSize: 11, color: Color(0xFF8792A4))),
        ]),
      ),
    );
  }
}

class _WorkOrderCard extends StatelessWidget {
  const _WorkOrderCard({required this.reference, required this.title, required this.location, required this.priority, required this.status, required this.icon, required this.color});

  final String reference;
  final String title;
  final String location;
  final String priority;
  final String status;
  final IconData icon;
  final Color color;

  @override
  Widget build(BuildContext context) {
    return Card(
      margin: const EdgeInsets.only(bottom: 10),
      child: Padding(
        padding: const EdgeInsets.all(14),
        child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
          Row(children: [
            CircleAvatar(radius: 19, backgroundColor: const Color(0xFFF1F5F9), child: Icon(icon, color: color, size: 19)),
            const SizedBox(width: 10),
            Expanded(child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
              Text(reference, style: const TextStyle(fontSize: 10, color: Color(0xFF77849A), fontWeight: FontWeight.w600)),
              const SizedBox(height: 3),
              Text(title, style: const TextStyle(fontSize: 13, fontWeight: FontWeight.w700)),
            ])),
            const Icon(Icons.chevron_right, color: Color(0xFF9AA5B3)),
          ]),
          Padding(padding: const EdgeInsets.only(left: 48, top: 5), child: Text(location, style: const TextStyle(fontSize: 10, color: Color(0xFF8792A4)))),
          const SizedBox(height: 12),
          Row(children: [
            _Pill(label: priority, color: priority == 'Haute' ? const Color(0xFFC24136) : const Color(0xFFAD6C0E), background: priority == 'Haute' ? const Color(0xFFFFF0ED) : const Color(0xFFFFF6E5)),
            const SizedBox(width: 7),
            _Pill(label: status, color: status == 'En cours' ? const Color(0xFF1D4ED8) : const Color(0xFF7C3AED), background: status == 'En cours' ? const Color(0xFFEFF6FF) : const Color(0xFFF5F0FF)),
          ]),
        ]),
      ),
    );
  }
}

class _Pill extends StatelessWidget {
  const _Pill({required this.label, required this.color, required this.background});

  final String label;
  final Color color;
  final Color background;

  @override
  Widget build(BuildContext context) => DecoratedBox(
        decoration: BoxDecoration(color: background, borderRadius: BorderRadius.circular(20)),
        child: Padding(padding: const EdgeInsets.symmetric(horizontal: 9, vertical: 5), child: Text(label, style: TextStyle(fontSize: 9, color: color, fontWeight: FontWeight.w600))),
      );
}
