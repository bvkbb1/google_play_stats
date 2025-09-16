import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import '../providers/stats_provider.dart';

class SummaryCards extends StatelessWidget {
  const SummaryCards({super.key});

  @override
  Widget build(BuildContext context) {
    return Consumer<StatsProvider>(
      builder: (context, provider, child) {
        if (provider.statsResponse == null) return const SizedBox.shrink();

        final records = provider.statsResponse!.records;
        final totalInstalls = records.fold<int>(
            0, (sum, record) => sum + record.dailyDeviceInstalls);
        final totalUninstalls = records.fold<int>(
            0, (sum, record) => sum + record.dailyDeviceUninstalls);
        final totalUserInstalls = records.fold<int>(
            0, (sum, record) => sum + record.dailyUserInstalls);
        final avgActiveInstalls = records.isNotEmpty
            ? (records.fold<int>(
                        0, (sum, record) => sum + record.activeDeviceInstalls) /
                    records.length)
                .round()
            : 0;

        return Row(
          children: [
            Expanded(
              child: _buildSummaryCard(
                context,
                'Total Device Installs',
                totalInstalls.toString(),
                Icons.download,
                Colors.green,
              ),
            ),
            const SizedBox(width: 12),
            Expanded(
              child: _buildSummaryCard(
                context,
                'Total Uninstalls',
                totalUninstalls.toString(),
                Icons.delete,
                Colors.red,
              ),
            ),
            const SizedBox(width: 12),
            Expanded(
              child: _buildSummaryCard(
                context,
                'Total User Installs',
                totalUserInstalls.toString(),
                Icons.person_add,
                Colors.blue,
              ),
            ),
            const SizedBox(width: 12),
            Expanded(
              child: _buildSummaryCard(
                context,
                'Avg Active Installs',
                avgActiveInstalls.toString(),
                Icons.trending_up,
                Colors.orange,
              ),
            ),
          ],
        );
      },
    );
  }

  Widget _buildSummaryCard(BuildContext context, String title, String value,
      IconData icon, Color color) {
    return Card(
      child: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              children: [
                Icon(icon, color: color, size: 20),
                const SizedBox(width: 8),
                Expanded(
                  child: Text(
                    title,
                    style: Theme.of(context).textTheme.bodySmall,
                    overflow: TextOverflow.ellipsis,
                  ),
                ),
              ],
            ),
            const SizedBox(height: 8),
            Text(
              value,
              style: Theme.of(context).textTheme.headlineSmall?.copyWith(
                    fontWeight: FontWeight.bold,
                    color: color,
                  ),
            ),
          ],
        ),
      ),
    );
  }
}
