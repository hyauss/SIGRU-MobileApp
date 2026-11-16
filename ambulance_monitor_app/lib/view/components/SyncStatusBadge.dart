import 'package:flutter/material.dart';
import 'package:ambulance_monitor_app/core/database/app_database.dart';
import 'package:ambulance_monitor_app/service/SyncManagerService.dart';

/// Badge visual reativo que exibe o status do buffer offline (Drift)
/// Informa a quantidade de pacotes de telemetria e ações críticas pendentes.
class SyncStatusBadge extends StatelessWidget {
  const SyncStatusBadge({super.key});

  @override
  Widget build(BuildContext context) {
    return StreamBuilder<int>(
      stream: AppDatabase.instance.watchPendingTelemetryCount(),
      builder: (context, telemSnapshot) {
        return StreamBuilder<int>(
          stream: AppDatabase.instance.watchPendingActionsCount(),
          builder: (context, actionSnapshot) {
            final telemCount = telemSnapshot.data ?? 0;
            final actionCount = actionSnapshot.data ?? 0;
            final total = telemCount + actionCount;

            if (total == 0) {
              return const SizedBox.shrink();
            }

            return InkWell(
              onTap: () {
                // Permite ao socorrista forçar sincronização ao clicar
                SyncManagerService.instance.flushAll();
                ScaffoldMessenger.of(context).showSnackBar(
                  SnackBar(
                    content: Text(
                      'Sincronizando: $telemCount telemetria(s), $actionCount ação(ões)...',
                    ),
                    duration: const Duration(seconds: 2),
                  ),
                );
              },
              borderRadius: BorderRadius.circular(16),
              child: Container(
                padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 4),
                decoration: BoxDecoration(
                  color: const Color(0xFFFEF3C7), // Amarelo suave de atenção
                  borderRadius: BorderRadius.circular(16),
                  border: Border.all(color: const Color(0xFFF59E0B)),
                ),
                child: Row(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    const Icon(
                      Icons.cloud_queue,
                      size: 16,
                      color: Color(0xFFB45309),
                    ),
                    const SizedBox(width: 5),
                    Text(
                      '$total offline',
                      style: const TextStyle(
                        fontSize: 12,
                        fontWeight: FontWeight.bold,
                        color: Color(0xFF92400E),
                      ),
                    ),
                  ],
                ),
              ),
            );
          },
        );
      },
    );
  }
}
