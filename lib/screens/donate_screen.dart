import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:url_launcher/url_launcher.dart';
import '../widgets/main_appbar.dart';
import '../widgets/main_drawer.dart';

class DonateScreen extends StatelessWidget {
  const DonateScreen({Key? key}) : super(key: key);

  final String accountTitle = 'Qaisar Khan Tanoli';
  final String accountNo = '1563941991009552';
  final String bank = 'MCB';
  final String founder = 'Qaisar Khan Tanoli';
  final String founderPhone = '03325204299';

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: const MainAppBar(title: 'Donate'),
      drawer: const MainDrawer(),
      body: Center(
        child: SingleChildScrollView(
          child: Card(
            margin: const EdgeInsets.all(18),
            child: Padding(
              padding: const EdgeInsets.all(16),
              child: Column(
                children: [
                  const Text('Ghulab Jan Welfare Trust', style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold)),
                  const SizedBox(height: 8),
                  const Text('"Uniting for the well-being of all"', style: TextStyle(fontStyle: FontStyle.italic)),
                  const SizedBox(height: 16),
                  Image.asset('assets/images/1742049660506.jpg', width: 240),
                  const SizedBox(height: 12),
                  TextButton.icon(
                    onPressed: () {
                      Clipboard.setData(const ClipboardData(text: '1563941991009552'));
                      final snack = const SnackBar(content: Text('Account number copied to clipboard'));
                      ScaffoldMessenger.of(context).showSnackBar(snack);
                    },
                    icon: const Icon(Icons.copy),
                    label: const Text('Copy Account No.'),
                  ),
                  ListTile(
                    title: const Text('Account Title'),
                    subtitle: Text(accountTitle),
                  ),
                  ListTile(
                    title: const Text('Account No.'),
                    subtitle: Text(accountNo),
                  ),
                  ListTile(
                    title: const Text('Bank'),
                    subtitle: Text(bank),
                  ),
                  ListTile(
                    title: const Text('Founder'),
                    subtitle: Text('$founder • $founderPhone'),
                    trailing: IconButton(
                      icon: const Icon(Icons.call),
                      onPressed: () => launchUrl(Uri.parse('tel:$founderPhone')),
                    ),
                  ),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }
}