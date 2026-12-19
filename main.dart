import 'package:flutter/material.dart';

void main() => runApp(const VyoraApp());

const brand = Color(0xFF3020A8);
const accent = Color(0xFFFF8A00);

class VyoraApp extends StatelessWidget {
  const VyoraApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'VYORA',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        useMaterial3: true,
        colorScheme: ColorScheme.fromSeed(seedColor: brand),
        scaffoldBackgroundColor: const Color(0xFFF7F7FC),
        appBarTheme: const AppBarTheme(
          backgroundColor: brand,
          foregroundColor: Colors.white,
          centerTitle: false,
        ),
      ),
      home: const PhoneLoginPage(),
    );
  }
}

class PhoneLoginPage extends StatefulWidget {
  const PhoneLoginPage({super.key});
  @override
  State<PhoneLoginPage> createState() => _PhoneLoginPageState();
}

class _PhoneLoginPageState extends State<PhoneLoginPage> {
  final phone = TextEditingController();
  final otp = TextEditingController();
  bool otpStep = false;

  @override
  void dispose() {
    phone.dispose();
    otp.dispose();
    super.dispose();
  }

  void continueFlow() {
    if (!otpStep) {
      if (phone.text.trim().length != 10) {
        ScaffoldMessenger.of(context).showSnackBar(
          const SnackBar(content: Text('कृपया 10 अंकों का मोबाइल नंबर लिखें।')),
        );
        return;
      }
      setState(() => otpStep = true);
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(
          content: Text('यह डेमो है: असली OTP अभी SMS से नहीं भेजा जाता।'),
        ),
      );
    } else {
      Navigator.pushReplacement(
        context,
        MaterialPageRoute(builder: (_) => const VyoraHomePage()),
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SafeArea(
        child: Center(
          child: SingleChildScrollView(
            padding: const EdgeInsets.all(24),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                const SizedBox(height: 30),
                Container(
                  padding: const EdgeInsets.symmetric(vertical: 28),
                  decoration: BoxDecoration(
                    gradient: const LinearGradient(
                      colors: [Color(0xFF211080), Color(0xFF5140D5)],
                    ),
                    borderRadius: BorderRadius.circular(28),
                  ),
                  child: const Column(
                    children: [
                      Icon(Icons.play_circle_fill, color: accent, size: 58),
                      SizedBox(height: 8),
                      Text('VYORA',
                          style: TextStyle(
                              color: Colors.white,
                              fontSize: 36,
                              fontWeight: FontWeight.w900,
                              letterSpacing: 2)),
                      Text('WATCH • CREATE • SHOP • EARN',
                          style: TextStyle(color: Colors.white70, fontSize: 11)),
                    ],
                  ),
                ),
                const SizedBox(height: 32),
                Text(
                  otpStep ? 'OTP दर्ज करें' : 'VYORA में आपका स्वागत है',
                  textAlign: TextAlign.center,
                  style: const TextStyle(fontSize: 23, fontWeight: FontWeight.bold),
                ),
                const SizedBox(height: 8),
                Text(
                  otpStep
                      ? 'आपके मोबाइल पर आए OTP को दर्ज करें।'
                      : 'मोबाइल नंबर से मुफ्त अकाउंट बनाएँ।',
                  textAlign: TextAlign.center,
                  style: TextStyle(color: Colors.grey.shade700),
                ),
                const SizedBox(height: 22),
                if (!otpStep)
                  TextField(
                    controller: phone,
                    keyboardType: TextInputType.phone,
                    maxLength: 10,
                    decoration: const InputDecoration(
                      prefixText: '+91  ',
                      labelText: 'मोबाइल नंबर',
                      border: OutlineInputBorder(),
                    ),
                  )
                else
                  TextField(
                    controller: otp,
                    keyboardType: TextInputType.number,
                    maxLength: 6,
                    decoration: const InputDecoration(
                      labelText: '6 अंकों का OTP',
                      border: OutlineInputBorder(),
                    ),
                  ),
                const SizedBox(height: 12),
                FilledButton(
                  style: FilledButton.styleFrom(
                    backgroundColor: brand,
                    padding: const EdgeInsets.symmetric(vertical: 16),
                  ),
                  onPressed: continueFlow,
                  child: Text(otpStep ? 'डेमो में आगे बढ़ें' : 'OTP भेजें'),
                ),
                const SizedBox(height: 12),
                const Text(
                  'रजिस्ट्रेशन मुफ्त है। आगे बढ़ने पर आप सेवा की शर्तों और गोपनीयता नीति से सहमत होंगे।',
                  textAlign: TextAlign.center,
                  style: TextStyle(fontSize: 11, color: Colors.grey),
                ),
                const SizedBox(height: 20),
                if (otpStep)
                  TextButton(
                    onPressed: () => setState(() => otpStep = false),
                    child: const Text('मोबाइल नंबर बदलें'),
                  ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}

class VyoraHomePage extends StatefulWidget {
  const VyoraHomePage({super.key});
  @override
  State<VyoraHomePage> createState() => _VyoraHomePageState();
}

class _VyoraHomePageState extends State<VyoraHomePage> {
  int tab = 0;

  final titles = const ['होम', 'वीडियो', 'शॉप', 'प्रोफाइल'];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('VYORA',
            style: TextStyle(fontWeight: FontWeight.w900, letterSpacing: 1.5)),
        actions: [
          IconButton(
            onPressed: () => ScaffoldMessenger.of(context).showSnackBar(
              const SnackBar(content: Text('नोटिफिकेशन सुविधा अगले चरण में जुड़ेगी।')),
            ),
            icon: const Icon(Icons.notifications_none),
          ),
        ],
      ),
      body: IndexedStack(
        index: tab,
        children: const [
          HomeTab(),
          SimpleTab(icon: Icons.play_circle_outline, title: 'वीडियो',
              subtitle: 'यहाँ वीडियो फीड और क्रिएटर वीडियो आएँगे।'),
          SimpleTab(icon: Icons.shopping_bag_outlined, title: 'शॉप',
              subtitle: 'यहाँ दुकानों, उत्पादों और ऑर्डर की सुविधा आएगी।'),
          SimpleTab(icon: Icons.person_outline, title: 'प्रोफाइल',
              subtitle: 'यहाँ आपकी प्रोफाइल और अपलोड किए वीडियो दिखेंगे।'),
        ],
      ),
      floatingActionButton: FloatingActionButton(
        backgroundColor: accent,
        foregroundColor: Colors.white,
        onPressed: () => showModalBottomSheet(
          context: context,
          showDragHandle: true,
          builder: (_) => SafeArea(
            child: Padding(
              padding: const EdgeInsets.all(20),
              child: Column(
                mainAxisSize: MainAxisSize.min,
                crossAxisAlignment: CrossAxisAlignment.stretch,
                children: [
                  const Text('VYORA पर बनाएँ',
                      style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold)),
                  ListTile(
                    leading: const Icon(Icons.video_call),
                    title: const Text('वीडियो अपलोड करें'),
                    onTap: () => Navigator.pop(context),
                  ),
                  ListTile(
                    leading: const Icon(Icons.storefront),
                    title: const Text('अपनी दुकान जोड़ें'),
                    onTap: () => Navigator.pop(context),
                  ),
                ],
              ),
            ),
          ),
        ),
        child: const Icon(Icons.add, size: 30),
      ),
      bottomNavigationBar: NavigationBar(
        selectedIndex: tab,
        onDestinationSelected: (v) => setState(() => tab = v),
        destinations: const [
          NavigationDestination(icon: Icon(Icons.home_outlined), label: 'होम'),
          NavigationDestination(icon: Icon(Icons.play_arrow), label: 'वीडियो'),
          NavigationDestination(icon: Icon(Icons.shopping_bag_outlined), label: 'शॉप'),
          NavigationDestination(icon: Icon(Icons.person_outline), label: 'प्रोफाइल'),
        ],
      ),
    );
  }
}

class HomeTab extends StatelessWidget {
  const HomeTab({super.key});

  @override
  Widget build(BuildContext context) {
    final categories = [
      (Icons.play_circle_fill, 'वीडियो'),
      (Icons.storefront, 'शॉप'),
      (Icons.business, 'बिजनेस'),
      (Icons.person, 'प्रोफाइल'),
    ];
    return ListView(
      padding: const EdgeInsets.all(16),
      children: [
        Container(
          padding: const EdgeInsets.all(18),
          decoration: BoxDecoration(
            gradient: const LinearGradient(
              colors: [Color(0xFF3020A8), Color(0xFF0879C9)],
            ),
            borderRadius: BorderRadius.circular(22),
          ),
          child: const Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text('अपना वीडियो, अपनी दुकान, अपनी पहचान',
                  style: TextStyle(color: Colors.white, fontSize: 20,
                      fontWeight: FontWeight.bold)),
              SizedBox(height: 8),
              Text('गाँव से शहर तक — सबके लिए VYORA',
                  style: TextStyle(color: Colors.white70)),
            ],
          ),
        ),
        const SizedBox(height: 20),
        GridView.builder(
          shrinkWrap: true,
          physics: const NeverScrollableScrollPhysics(),
          itemCount: categories.length,
          gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
            crossAxisCount: 4, crossAxisSpacing: 8, mainAxisSpacing: 8,
            childAspectRatio: .82,
          ),
          itemBuilder: (context, i) => Container(
            decoration: BoxDecoration(
              color: Colors.white,
              borderRadius: BorderRadius.circular(15),
              border: Border.all(color: const Color(0xFFE8E6F2)),
            ),
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Icon(categories[i].$1, color: brand, size: 27),
                const SizedBox(height: 6),
                Text(categories[i].$2,
                    style: const TextStyle(fontSize: 11, fontWeight: FontWeight.w600)),
              ],
            ),
          ),
        ),
        const SizedBox(height: 22),
        const Text('🔥 ट्रेंडिंग वीडियो',
            style: TextStyle(fontSize: 19, fontWeight: FontWeight.bold)),
        const SizedBox(height: 10),
        const DemoVideoCard(title: 'खेती में नया जुगाड़', subtitle: 'किसान और खेती'),
        const SizedBox(height: 18),
        const Text('🛍️ बिजनेस और शॉपिंग',
            style: TextStyle(fontSize: 19, fontWeight: FontWeight.bold)),
        const SizedBox(height: 10),
        const Row(
          children: [
            Expanded(child: ShopTile(title: 'मोबाइल और इलेक्ट्रॉनिक्स')),
            SizedBox(width: 10),
            Expanded(child: ShopTile(title: 'कपड़े और घरेलू सामान')),
          ],
        ),
        const SizedBox(height: 80),
      ],
    );
  }
}

class DemoVideoCard extends StatelessWidget {
  final String title;
  final String subtitle;
  const DemoVideoCard({super.key, required this.title, required this.subtitle});

  @override
  Widget build(BuildContext context) => Container(
    height: 155,
    decoration: BoxDecoration(
      borderRadius: BorderRadius.circular(18),
      gradient: const LinearGradient(
        colors: [Color(0xFF80C8E8), Color(0xFF2C8B57)],
        begin: Alignment.topCenter, end: Alignment.bottomCenter,
      ),
    ),
    child: Stack(
      children: [
        const Center(child: Icon(Icons.play_circle_fill, color: Colors.white, size: 58)),
        Positioned(
          left: 14, bottom: 12,
          child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
            Text(title, style: const TextStyle(color: Colors.white,
                fontWeight: FontWeight.bold, fontSize: 18)),
            Text(subtitle, style: const TextStyle(color: Colors.white)),
          ]),
        ),
      ],
    ),
  );
}

class ShopTile extends StatelessWidget {
  final String title;
  const ShopTile({super.key, required this.title});
  @override
  Widget build(BuildContext context) => Container(
    height: 105,
    padding: const EdgeInsets.all(12),
    decoration: BoxDecoration(
      color: Colors.white,
      borderRadius: BorderRadius.circular(16),
      border: Border.all(color: const Color(0xFFE8E6F2)),
    ),
    child: Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        const Icon(Icons.shopping_bag_outlined, color: accent, size: 28),
        Text(title, style: const TextStyle(fontWeight: FontWeight.w600, fontSize: 12)),
      ],
    ),
  );
}

class SimpleTab extends StatelessWidget {
  final IconData icon;
  final String title;
  final String subtitle;
  const SimpleTab({super.key, required this.icon, required this.title, required this.subtitle});

  @override
  Widget build(BuildContext context) => Center(
    child: Padding(
      padding: const EdgeInsets.all(28),
      child: Column(mainAxisSize: MainAxisSize.min, children: [
        Icon(icon, size: 64, color: brand),
        const SizedBox(height: 12),
        Text(title, style: const TextStyle(fontSize: 23, fontWeight: FontWeight.bold)),
        const SizedBox(height: 8),
        Text(subtitle, textAlign: TextAlign.center,
            style: TextStyle(color: Colors.grey.shade700)),
      ]),
    ),
  );
}
