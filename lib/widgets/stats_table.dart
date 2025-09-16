import 'package:flutter/material.dart';
import 'package:horizontal_data_table/horizontal_data_table.dart';
import 'package:intl/intl.dart';
import 'package:provider/provider.dart';

import '../providers/stats_provider.dart';

class StatsTable extends StatelessWidget {
  const StatsTable({super.key});

  @override
  Widget build(BuildContext context) {
    return Consumer<StatsProvider>(
      builder: (context, provider, child) {
        if (provider.statsResponse == null) return const SizedBox.shrink();

        final records = provider.statsResponse!.records;
        final isCountryType = provider.selectedType == 'country';

        final columns = [
          if (isCountryType) 'Country',
          'Device Installs',
          'Device Uninstalls',
          'User Installs',
          'User Uninstalls',
          'Active Installs',
          'Install Events',
          'Update Events',
        ];

        return Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              children: [
                Text(
                  'Statistics Data',
                  style: Theme.of(context).textTheme.titleLarge,
                ),
                const Spacer(),
                Text(
                  '${records.length} records',
                  style: Theme.of(context).textTheme.bodySmall,
                ),
              ],
            ),
            const SizedBox(height: 16),
            // SizedBox(
            //   height: 400, // set desired table height
            //   child: HorizontalDataTable(
            //     leftHandSideColumnWidth: 100, // Date column width
            //     rightHandSideColumnWidth: isCountryType ? 1200 : 1000,
            //     isFixedHeader: true,
            //     headerWidgets: _buildHeader(columns, isCountryType),
            //     leftSideItemBuilder: (context, index) {
            //       final record = records[index];
            //       return _buildCell(
            //         DateFormat('MMM dd').format(DateTime.parse(record.date)),
            //         width: 100,
            //         isHeader: false,
            //       );
            //     },
            //     rightSideItemBuilder: (context, index) {
            //       final record = records[index];
            //       final values = [
            //         if (isCountryType) record.country ?? 'N/A',
            //         record.dailyDeviceInstalls.toString(),
            //         record.dailyDeviceUninstalls.toString(),
            //         record.dailyUserInstalls.toString(),
            //         record.dailyUserUninstalls.toString(),
            //         record.activeDeviceInstalls.toString(),
            //         record.installEvents.toString(),
            //         record.updateEvents.toString(),
            //       ];
            //       return Row(
            //         children:
            //             values.map((v) => _buildCell(v, width: 150)).toList(),
            //       );
            //     },
            //     itemCount: records.length,
            //     leftHandSideColBackgroundColor: Colors.grey.shade200,
            //     rightHandSideColBackgroundColor: Colors.white,
            //   ),
            // ),

            SizedBox(
              height: 400,
              child: HorizontalDataTable(
                leftHandSideColumnWidth: 100, // Date column width
                rightHandSideColumnWidth: columns.length * 150, // Dynamic width
                isFixedHeader: true,
                headerWidgets: _buildHeader(columns, isCountryType),
                leftSideItemBuilder: (context, index) {
                  final record = records[index];
                  return _buildCell(
                    DateFormat('MMM dd').format(DateTime.parse(record.date)),
                    width: 100,
                    isHeader: false,
                  );
                },
                rightSideItemBuilder: (context, index) {
                  final record = records[index];
                  final values = [
                    if (isCountryType) record.country ?? 'N/A',
                    record.dailyDeviceInstalls.toString(),
                    record.dailyDeviceUninstalls.toString(),
                    record.dailyUserInstalls.toString(),
                    record.dailyUserUninstalls.toString(),
                    record.activeDeviceInstalls.toString(),
                    record.installEvents.toString(),
                    record.updateEvents.toString(),
                  ];
                  return Row(
                    children:
                        values.map((v) => _buildCell(v, width: 150)).toList(),
                  );
                },
                itemCount: records.length,
                leftHandSideColBackgroundColor: Colors.grey.shade200,
                rightHandSideColBackgroundColor: Colors.white,
              ),
            ),
          ],
        );
      },
    );
  }

  List<Widget> _buildHeader(List<String> columns, bool isCountryType) {
    return [
      _buildCell('Date', width: 100, isHeader: true),
      ...columns.map((c) => _buildCell(c, width: 150, isHeader: true)).toList(),
    ];
  }

  Widget _buildCell(String text, {double width = 100, bool isHeader = false}) {
    return Container(
      width: width,
      height: 52,
      alignment: Alignment.centerLeft,
      padding: const EdgeInsets.symmetric(horizontal: 8.0),
      decoration: BoxDecoration(
        color: isHeader ? Colors.grey[300] : Colors.transparent,
        border: Border(
          right: BorderSide(color: Colors.grey[400]!),
          bottom: BorderSide(color: Colors.grey[400]!),
        ),
      ),
      child: Text(
        text,
        style: TextStyle(
          fontWeight: isHeader ? FontWeight.bold : FontWeight.normal,
        ),
      ),
    );
  }
}


// class StatsTable extends StatelessWidget {
//   const StatsTable({super.key});

//   @override
//   Widget build(BuildContext context) {
//     return Consumer<StatsProvider>(
//       builder: (context, provider, child) {
//         if (provider.statsResponse == null) return const SizedBox.shrink();

//         final records = provider.statsResponse!.records;
//         final isCountryType = provider.selectedType == 'country';

//         return Card(
//           child: Padding(
//             padding: const EdgeInsets.all(16.0),
//             child: Column(
//               crossAxisAlignment: CrossAxisAlignment.start,
//               children: [
//                 Row(
//                   children: [
//                     Text(
//                       'Statistics Data',
//                       style: Theme.of(context).textTheme.titleLarge,
//                     ),
//                     const Spacer(),
//                     Text(
//                       '${records.length} records',
//                       style: Theme.of(context).textTheme.bodySmall,
//                     ),
//                   ],
//                 ),
//                 const SizedBox(height: 16),
//                 SingleChildScrollView(
//                   scrollDirection: Axis.horizontal,
//                   child: DataTable(
//                     columns: [
//                       const DataColumn(label: Text('Date')),
//                       if (isCountryType)
//                         const DataColumn(label: Text('Country')),
//                       const DataColumn(
//                           label: Text('Device Installs'), numeric: true),
//                       const DataColumn(
//                           label: Text('Device Uninstalls'), numeric: true),
//                       const DataColumn(
//                           label: Text('User Installs'), numeric: true),
//                       const DataColumn(
//                           label: Text('User Uninstalls'), numeric: true),
//                       const DataColumn(
//                           label: Text('Active Installs'), numeric: true),
//                       const DataColumn(
//                           label: Text('Install Events'), numeric: true),
//                       const DataColumn(
//                           label: Text('Update Events'), numeric: true),
//                     ],
//                     rows: records.map((record) {
//                       return DataRow(
//                         cells: [
//                           DataCell(Text(DateFormat('MMM dd')
//                               .format(DateTime.parse(record.date)))),
//                           if (isCountryType)
//                             DataCell(Text(record.country ?? 'N/A')),
//                           DataCell(Text(record.dailyDeviceInstalls.toString())),
//                           DataCell(
//                               Text(record.dailyDeviceUninstalls.toString())),
//                           DataCell(Text(record.dailyUserInstalls.toString())),
//                           DataCell(Text(record.dailyUserUninstalls.toString())),
//                           DataCell(
//                               Text(record.activeDeviceInstalls.toString())),
//                           DataCell(Text(record.installEvents.toString())),
//                           DataCell(Text(record.updateEvents.toString())),
//                         ],
//                       );
//                     }).toList(),
//                   ),
//                 ),
//               ],
//             ),
//           ),
//         );
//       },
//     );
//   }
// }
