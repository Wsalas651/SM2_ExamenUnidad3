import 'package:flutter/material.dart';
import 'package:package_info_plus/package_info_plus.dart';
import '../widgets/diseno_adaptable.dart';

/// Identifica la versión instalada desde los metadatos reales del paquete Android.
class AcercaDeView extends StatefulWidget {
  const AcercaDeView({super.key});

  @override
  State<AcercaDeView> createState() => _AcercaDeViewState();
}

class _AcercaDeViewState extends State<AcercaDeView> {
  // Se carga una sola vez; no se deduce la versión desde textos de la interfaz.
  final Future<PackageInfo> _informacion = PackageInfo.fromPlatform();
  static const _rojo = Color(0xFFBD0204);

  @override
  Widget build(BuildContext context) => Scaffold(
    appBar: AppBar(
      title: const Text('Acerca de SITRA-Luz'),
      backgroundColor: _rojo,
      foregroundColor: Colors.white,
    ),
    body: ContenidoAdaptable(
      anchoMaximo: 520,
      child: SingleChildScrollView(
        padding: const EdgeInsets.all(20),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            Image.asset('assets/branding/logo_login.png', height: 110),
            const SizedBox(height: 24),
            Card(
              child: Padding(
                padding: const EdgeInsets.all(20),
                child: FutureBuilder<PackageInfo>(
                  future: _informacion,
                  builder: (context, snapshot) {
                    if (snapshot.hasError) {
                      return const Text(
                        'No se pudo leer la versión instalada.',
                      );
                    }
                    if (!snapshot.hasData) {
                      return const Center(
                        child: CircularProgressIndicator(color: _rojo),
                      );
                    }
                    final info = snapshot.data!;
                    return Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        const Icon(
                          Icons.verified_rounded,
                          color: _rojo,
                          size: 36,
                        ),
                        const SizedBox(height: 16),
                        Text(
                          'Versión ${info.version}',
                          style: const TextStyle(
                            fontSize: 22,
                            fontWeight: FontWeight.w700,
                          ),
                        ),
                        const SizedBox(height: 8),
                        Text(
                          'Compilación ${info.buildNumber}',
                          style: const TextStyle(fontSize: 16),
                        ),
                        const Divider(height: 32),
                        const Text(
                          'Examen U3 · Entrega actualizada',
                          style: TextStyle(
                            fontSize: 15,
                            fontWeight: FontWeight.w600,
                          ),
                        ),
                        const SizedBox(height: 10),
                        const Text(
                          'Sistema de trazabilidad y dispensación de medicamentos.',
                        ),
                      ],
                    );
                  },
                ),
              ),
            ),
          ],
        ),
      ),
    ),
  );
}
