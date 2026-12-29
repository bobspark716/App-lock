import 'package:flutter/material.dart';
import 'package:local_auth/local_auth.dart';

void main() => runApp(const MaterialApp(home: LockScreen()));

class LockScreen extends StatefulWidget {
  const LockScreen({super.key});
  @override State<LockScreen> createState() => _LockScreenState();
}

class _LockScreenState extends State<LockScreen> {
  final _auth = LocalAuthentication();
  bool _unlocked = false;
  String _msg = 'Locked';

  Future<void> _unlock() async {
    try {
      final ok = await _auth.authenticate(
        localizedReason: 'Unlock with fingerprint or Face ID',
        options: const AuthenticationOptions(biometricOnly: false, stickyAuth: true),
      );
      setState(() { _unlocked = ok; _msg = ok ? 'Unlocked' : 'Failed, try again'; });
    } catch (e) {
      setState(() => _msg = 'Error: $e');
    }
  }

  @override void initState() { super.initState(); _unlock(); }

  @override Widget build(BuildContext context) {
    if (_unlocked) {
      return Scaffold(appBar: AppBar(title: const Text('My App')),
        body: const Center(child: Text('Welcome inside')));
    }
    return Scaffold(body: Center(child: Column(
      mainAxisAlignment: MainAxisAlignment.center,
      children: [
        const Icon(Icons.lock, size: 80),
        const SizedBox(height: 20),
        Text(_msg),
        const SizedBox(height: 20),
        ElevatedButton(onPressed: _unlock, child: const Text('Unlock')),
      ],
    )));
  }
}
