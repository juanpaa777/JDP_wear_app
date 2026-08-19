import 'package:flutter/material.dart';
import 'package:wear_ap/config/session/watch_auth_session.dart';
import 'package:wear_ap/presentation/screens/watch_pairing_screen.dart';

class WatchHomeScreen extends StatelessWidget {
  const WatchHomeScreen({super.key});

  void _logout(BuildContext context) {
    WatchAuthSession.clearSession();
    Navigator.of(context).pushReplacement(
      MaterialPageRoute(builder: (_) => const WatchPairingScreen()),
    );
  }

  @override
  Widget build(BuildContext context) {
    final user = WatchAuthSession.pairedUser;
    final userName = user?['name'] ?? 'Usuario';
    final userRole = user?['role'] ?? 'Rol';

    return Scaffold(
      backgroundColor: Colors.black,
      body: SafeArea(
        child: Center(
          child: Padding(
            padding: const EdgeInsets.all(12.0),
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                const Icon(
                  Icons.account_circle_rounded,
                  color: Colors.green,
                  size: 36,
                ),
                const SizedBox(height: 6),
                const Text(
                  'Hola,',
                  style: TextStyle(
                    color: Colors.white70,
                    fontSize: 10,
                  ),
                ),
                Text(
                  userName,
                  textAlign: TextAlign.center,
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                  style: const TextStyle(
                    color: Colors.white,
                    fontSize: 13,
                    fontWeight: FontWeight.bold,
                  ),
                ),
                const SizedBox(height: 2),
                Text(
                  userRole.toUpperCase(),
                  style: const TextStyle(
                    color: Colors.green,
                    fontSize: 9,
                    fontWeight: FontWeight.bold,
                    letterSpacing: 0.5,
                  ),
                ),
                const SizedBox(height: 8),
                ElevatedButton.icon(
                  onPressed: () => _logout(context),
                  style: ElevatedButton.styleFrom(
                    backgroundColor: Colors.red.shade900,
                    foregroundColor: Colors.white,
                    padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 4),
                    minimumSize: Size.zero,
                    tapTargetSize: MaterialTapTargetSize.shrinkWrap,
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(10),
                    ),
                  ),
                  icon: const Icon(Icons.logout_rounded, size: 10),
                  label: const Text(
                    'Salir',
                    style: TextStyle(fontSize: 9, fontWeight: FontWeight.bold),
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
