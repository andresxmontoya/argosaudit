import 'package:flutter/material.dart';

void main() {
  runApp(const ArgosAuditApp());
}

class ArgosAuditApp extends StatelessWidget {
  const ArgosAuditApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'ArgosAudit',
      theme: ThemeData(
        colorScheme: ColorScheme.fromSeed(seedColor: Colors.blue),
        useMaterial3: true,
      ),
      initialRoute: '/',
      routes: {
        '/': (context) => const HomeScreen(),
        '/auditorias': (context) => const AuditoriasScreen(),
        '/evidencias': (context) => const EvidenciasScreen(),
        '/geolocalizacion': (context) => const GeolocalizacionScreen(),
        '/transcripcion': (context) => const TranscripcionScreen(),
        '/reportes': (context) => const ReportesScreen(),
        '/offline': (context) => const OfflineScreen(),
        '/auth': (context) => const AuthScreen(),
        '/notificaciones': (context) => const NotificacionesScreen(),
      },
    );
  }
}

class HomeScreen extends StatelessWidget {
  const HomeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('ArgosAudit')),
      body: ListView(
        children: [
          ListTile(
            title: const Text('Gestión de Auditorías'),
            onTap: () => Navigator.pushNamed(context, '/auditorias'),
          ),
          ListTile(
            title: const Text('Captura de Evidencias'),
            onTap: () => Navigator.pushNamed(context, '/evidencias'),
          ),
          ListTile(
            title: const Text('Geolocalización'),
            onTap: () => Navigator.pushNamed(context, '/geolocalizacion'),
          ),
          ListTile(
            title: const Text('Transcripción de Voz'),
            onTap: () => Navigator.pushNamed(context, '/transcripcion'),
          ),
          ListTile(
            title: const Text('Reportes PDF'),
            onTap: () => Navigator.pushNamed(context, '/reportes'),
          ),
          ListTile(
            title: const Text('Trabajo Offline'),
            onTap: () => Navigator.pushNamed(context, '/offline'),
          ),
          ListTile(
            title: const Text('Autenticación y Usuarios'),
            onTap: () => Navigator.pushNamed(context, '/auth'),
          ),
          ListTile(
            title: const Text('Notificaciones'),
            onTap: () => Navigator.pushNamed(context, '/notificaciones'),
          ),
        ],
      ),
    );
  }
}

// Pantallas base para cada módulo
class AuditoriasScreen extends StatelessWidget {
  const AuditoriasScreen({super.key});
  @override
  Widget build(BuildContext context) {
    return Scaffold(appBar: AppBar(title: const Text('Auditorías')), body: const Center(child: Text('Gestión de auditorías')));
  }
}

class EvidenciasScreen extends StatelessWidget {
  const EvidenciasScreen({super.key});
  @override
  Widget build(BuildContext context) {
    return Scaffold(appBar: AppBar(title: const Text('Evidencias')), body: const Center(child: Text('Captura de evidencias')));
  }
}

class GeolocalizacionScreen extends StatelessWidget {
  const GeolocalizacionScreen({super.key});
  @override
  Widget build(BuildContext context) {
    return Scaffold(appBar: AppBar(title: const Text('Geolocalización')), body: const Center(child: Text('Geolocalización')));
  }
}

class TranscripcionScreen extends StatelessWidget {
  const TranscripcionScreen({super.key});
  @override
  Widget build(BuildContext context) {
    return Scaffold(appBar: AppBar(title: const Text('Transcripción de Voz')), body: const Center(child: Text('Transcripción de voz')));
  }
}

class ReportesScreen extends StatelessWidget {
  const ReportesScreen({super.key});
  @override
  Widget build(BuildContext context) {
    return Scaffold(appBar: AppBar(title: const Text('Reportes PDF')), body: const Center(child: Text('Gestión de reportes PDF')));
  }
}

class OfflineScreen extends StatelessWidget {
  const OfflineScreen({super.key});
  @override
  Widget build(BuildContext context) {
    return Scaffold(appBar: AppBar(title: const Text('Trabajo Offline')), body: const Center(child: Text('Trabajo offline y sincronización')));
  }
}

class AuthScreen extends StatelessWidget {
  const AuthScreen({super.key});
  @override
  Widget build(BuildContext context) {
    return Scaffold(appBar: AppBar(title: const Text('Autenticación y Usuarios')), body: const Center(child: Text('Autenticación y gestión de usuarios')));
  }
}

class NotificacionesScreen extends StatelessWidget {
  const NotificacionesScreen({super.key});
  @override
  Widget build(BuildContext context) {
    return Scaffold(appBar: AppBar(title: const Text('Notificaciones')), body: const Center(child: Text('Notificaciones push')));
  }
}

