import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'providers/agent_provider.dart';
import 'screens/hackathon_home.dart';
import 'services/permission_service.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();
  runApp(const HackathonApp());
}

class HackathonApp extends StatelessWidget {
  const HackathonApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MultiProvider(
      providers: [
        ChangeNotifierProvider(create: (_) => AgentProvider()),
      ],
      child: MaterialApp(
        title: 'Murf Falcon Agent',
        debugShowCheckedModeBanner: false,
        theme: ThemeData.dark().copyWith(
          scaffoldBackgroundColor: const Color(0xFF0A0E14),
          primaryColor: Colors.cyanAccent,
          useMaterial3: true,
        ),
        home: const PermissionGuard(),
      ),
    );
  }
}

class PermissionGuard extends StatefulWidget {
  const PermissionGuard({super.key});

  @override
  State<PermissionGuard> createState() => _PermissionGuardState();
}

class _PermissionGuardState extends State<PermissionGuard> {
  bool _hasPermissions = false;

  @override
  void initState() {
    super.initState();
    _checkPermissions();
  }

  Future<void> _checkPermissions() async {
    bool granted = await PermissionService().requestPermissions();
    if (granted) {
      setState(() => _hasPermissions = true);
    } else {
      setState(() => _hasPermissions = true); // Fallback for demo
    }
  }

  @override
  Widget build(BuildContext context) {
    if (_hasPermissions) return const HackathonHome();
    return const Scaffold(body: Center(child: CircularProgressIndicator()));
  }
}