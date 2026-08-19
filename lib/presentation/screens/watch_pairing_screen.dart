import 'dart:async';
import 'dart:convert';
import 'package:flutter/material.dart';
import 'package:http/http.dart' as http;
import 'package:wear_ap/config/constants/environment.dart';
import 'package:wear_ap/config/session/watch_auth_session.dart';
import 'package:wear_ap/presentation/screens/watch_home_screen.dart';

class WatchPairingScreen extends StatefulWidget {
  const WatchPairingScreen({super.key});

  @override
  State<WatchPairingScreen> createState() => _WatchPairingScreenState();
}

class _WatchPairingScreenState extends State<WatchPairingScreen> {
  String _pairingCode = '';
  bool _isLoading = true;
  String _errorMessage = '';
  Timer? _pollingTimer;

  @override
  void initState() {
    super.initState();
    _requestWatchCode();
  }

  @override
  void dispose() {
    _pollingTimer?.cancel();
    super.dispose();
  }

  Future<void> _requestWatchCode() async {
    setState(() {
      _isLoading = true;
      _errorMessage = '';
    });

    try {
      final response = await http.post(
        Uri.parse('${Environment.baseUrl}/auth/tv/watch/request'),
        headers: {'Content-Type': 'application/json'},
      );

      if (response.statusCode == 200) {
        final data = json.decode(response.body);
        final code = data['code'] as String;
        setState(() {
          _pairingCode = code;
          _isLoading = false;
        });
        _startPolling(code);
      } else {
        setState(() {
          _errorMessage = 'Error';
          _isLoading = false;
        });
      }
    } catch (_) {
      setState(() {
        _errorMessage = 'Sin conexión';
        _isLoading = false;
      });
    }
  }

  void _startPolling(String code) {
    _pollingTimer?.cancel();
    _pollingTimer = Timer.periodic(const Duration(seconds: 3), (timer) async {
      try {
        final response = await http.get(
          Uri.parse('${Environment.baseUrl}/auth/tv/watch/status/$code'),
        );

        if (response.statusCode == 200) {
          final data = json.decode(response.body);
          final status = data['status'] as String;

          if (status == 'paired') {
            timer.cancel();
            final userData = data['user'] as Map<String, dynamic>;
            WatchAuthSession.setSession(userData);
            _navigateToHome();
          } else if (status == 'expired') {
            timer.cancel();
            setState(() {
              _errorMessage = 'Expiró';
              _pairingCode = '';
            });
          }
        }
      } catch (_) {}
    });
  }

  void _navigateToHome() {
    if (!mounted) return;
    Navigator.of(context).pushReplacement(
      MaterialPageRoute(builder: (_) => const WatchHomeScreen()),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.black, // Fondo negro absoluto OLED-Ready
      body: SafeArea(
        child: Center(
          child: Padding(
            padding: const EdgeInsets.all(12.0),
            child: _isLoading
                ? Column(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: const [
                      SizedBox(width: 20, height: 20, child: CircularProgressIndicator(strokeWidth: 2, color: Colors.green)),
                      SizedBox(height: 8),
                      Text('Generando...', style: TextStyle(color: Colors.white60, fontSize: 11)),
                    ],
                  )
                : _errorMessage.isNotEmpty && _pairingCode.isEmpty
                    ? Column(
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: [
                          const Icon(Icons.error_outline_rounded, color: Colors.red, size: 24),
                          const SizedBox(height: 6),
                          Text(_errorMessage, style: const TextStyle(color: Colors.white, fontSize: 12)),
                          const SizedBox(height: 8),
                          SizedBox(
                            height: 28,
                            child: IconButton(
                              padding: EdgeInsets.zero,
                              icon: const Icon(Icons.refresh_rounded, color: Colors.green),
                              onPressed: _requestWatchCode,
                            ),
                          )
                        ],
                      )
                    : Column(
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: [
                          const Text(
                            'VINCULAR RELOJ',
                            style: TextStyle(fontSize: 12, fontWeight: FontWeight.bold, color: Colors.green, letterSpacing: 0.5),
                          ),
                          const SizedBox(height: 6),
                          const Text(
                            'Ingresa en tu móvil:',
                            textAlign: TextAlign.center,
                            style: TextStyle(fontSize: 10, color: Colors.white70),
                          ),
                          const SizedBox(height: 8),
                          
                          // Código Centrado y Destacado
                          Container(
                            padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 6),
                            decoration: BoxDecoration(
                              color: Colors.grey.shade900,
                              borderRadius: BorderRadius.circular(10),
                              border: Border.all(color: Colors.green, width: 1.5),
                            ),
                            child: Text(
                              _pairingCode,
                              style: const TextStyle(
                                fontSize: 20,
                                fontWeight: FontWeight.w900,
                                color: Colors.green,
                                letterSpacing: 2.0,
                              ),
                            ),
                          ),
                          
                          const SizedBox(height: 8),
                          Row(
                            mainAxisAlignment: MainAxisAlignment.center,
                            children: const [
                              SizedBox(width: 8, height: 8, child: CircularProgressIndicator(strokeWidth: 1.5, color: Colors.white54)),
                              SizedBox(width: 6),
                              Text('Esperando...', style: TextStyle(fontSize: 9, color: Colors.white54)),
                            ],
                          )
                        ],
                      ),
          ),
        ),
      ),
    );
  }
}
