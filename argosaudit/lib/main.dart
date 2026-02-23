import 'package:flutter/material.dart';
import 'main_screen.dart';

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
        colorScheme: ColorScheme.light(
          primary: Color(0xFF22223B),
          secondary: Color(0xFF9A8C98),
          background: Color(0xFFF2E9E4),
          surface: Color(0xFFFFFFFF),
        ),
        scaffoldBackgroundColor: Color(0xFFF2E9E4),
        appBarTheme: const AppBarTheme(
          backgroundColor: Color(0xFFF2E9E4),
          elevation: 0,
          iconTheme: IconThemeData(color: Color(0xFF22223B)),
          titleTextStyle: TextStyle(
            color: Color(0xFF22223B),
            fontWeight: FontWeight.bold,
            fontSize: 22,
            letterSpacing: 1.2,
          ),
        ),
        textTheme: const TextTheme(
          bodyLarge: TextStyle(
            color: Color(0xFF22223B),
            fontSize: 18,
            fontWeight: FontWeight.w400,
            letterSpacing: 0.5,
          ),
          bodyMedium: TextStyle(
            color: Color(0xFF22223B),
            fontSize: 16,
            fontWeight: FontWeight.w300,
          ),
          titleLarge: TextStyle(
            color: Color(0xFF22223B),
            fontWeight: FontWeight.bold,
            fontSize: 22,
          ),
        ),
        listTileTheme: const ListTileThemeData(
          iconColor: Color(0xFF22223B),
          textColor: Color(0xFF22223B),
          shape: RoundedRectangleBorder(borderRadius: BorderRadius.all(Radius.circular(16))),
          tileColor: Color(0xFFFFFFFF),
          selectedTileColor: Color(0xFF9A8C98),
        ),
        elevatedButtonTheme: ElevatedButtonThemeData(
          style: ElevatedButton.styleFrom(
            backgroundColor: Color(0xFF22223B),
            foregroundColor: Color(0xFFF2E9E4),
            shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
            elevation: 0,
            padding: const EdgeInsets.symmetric(horizontal: 32, vertical: 16),
            textStyle: const TextStyle(fontSize: 16, fontWeight: FontWeight.w500),
          ),
        ),
        useMaterial3: true,
      ),
      home: const MainScreen(),
    );
  }
}

class HomeScreen extends StatelessWidget {
  const HomeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('ArgosAudit')),
      body: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 24),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            const SizedBox(height: 16),
            _MinimalTile(
              icon: Icons.assignment,
              label: 'Gestión de Auditorías',
              onTap: () => Navigator.pushNamed(context, '/auditorias'),
            ),
            const SizedBox(height: 12),
            _MinimalTile(
              icon: Icons.camera_alt,
              label: 'Captura de Imagen',
              onTap: () => Navigator.pushNamed(context, '/evidencias'),
            ),
            const SizedBox(height: 12),
            _MinimalTile(
              icon: Icons.mic,
              label: 'Grabación de Audio',
              onTap: () => Navigator.pushNamed(context, '/audio'),
            ),
            const SizedBox(height: 12),
            _MinimalTile(
              icon: Icons.record_voice_over,
              label: 'Transcripción de Voz',
              onTap: () => Navigator.pushNamed(context, '/transcripcion'),
            ),
            const SizedBox(height: 12),
            _MinimalTile(
              icon: Icons.picture_as_pdf,
              label: 'Reporte PDF',
              onTap: () => Navigator.pushNamed(context, '/reportes'),
            ),
            const SizedBox(height: 12),
            _MinimalTile(
              icon: Icons.location_on,
              label: 'Geolocalización',
              onTap: () => Navigator.pushNamed(context, '/geolocalizacion'),
            ),
            const SizedBox(height: 12),
            _MinimalTile(
              icon: Icons.cloud_off,
              label: 'Trabajo Offline',
              onTap: () => Navigator.pushNamed(context, '/offline'),
            ),
            const SizedBox(height: 12),
            _MinimalTile(
              icon: Icons.person,
              label: 'Autenticación y Usuarios',
              onTap: () => Navigator.pushNamed(context, '/auth'),
            ),
            const SizedBox(height: 12),
            _MinimalTile(
              icon: Icons.notifications,
              label: 'Notificaciones',
              onTap: () => Navigator.pushNamed(context, '/notificaciones'),
            ),
          ],
        ),
      ),
    );
  }
}

class _MinimalTile extends StatelessWidget {
  final IconData icon;
  final String label;
  final VoidCallback onTap;
  const _MinimalTile({required this.icon, required this.label, required this.onTap});

  @override
  Widget build(BuildContext context) {
    return Material(
      color: Theme.of(context).listTileTheme.tileColor,
      borderRadius: BorderRadius.circular(16),
      child: InkWell(
        borderRadius: BorderRadius.circular(16),
        onTap: onTap,
        child: Padding(
          padding: const EdgeInsets.symmetric(vertical: 20, horizontal: 18),
          child: Row(
            children: [
              Icon(icon, size: 28, color: Theme.of(context).colorScheme.primary),
              const SizedBox(width: 18),
              Expanded(
                child: Text(
                  label,
                  style: Theme.of(context).textTheme.bodyLarge,
                ),
              ),
              const Icon(Icons.arrow_forward_ios, size: 18, color: Color(0xFF9A8C98)),
            ],
          ),
        ),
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

