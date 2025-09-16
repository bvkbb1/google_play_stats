import 'package:flutter/material.dart';
import 'package:intl/intl.dart';
import 'package:provider/provider.dart';

import '../providers/stats_provider.dart';

class FilterSection extends StatelessWidget {
  const FilterSection({super.key});

  @override
  Widget build(BuildContext context) {
    return Consumer<StatsProvider>(
      builder: (context, provider, child) {
        return Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            /// Type & Country
            Row(
              children: [
                Expanded(
                  child: _buildDropdown<String>(
                    label: "Type",
                    value: provider.selectedType,
                    items: provider.availableTypes
                        .map((type) => DropdownMenuItem(
                              value: type,
                              child: Text(type.toUpperCase()),
                            ))
                        .toList(),
                    onChanged: (val) => provider.setType(val!),
                  ),
                ),
                const SizedBox(
                  width: 10,
                ),
                Expanded(
                  child: _buildDropdown<String?>(
                    label: "Country",
                    value: provider.selectedCountry,
                    items: [
                      const DropdownMenuItem<String?>(
                        value: null,
                        child: Text("All Countries"),
                      ),
                      ...provider.availableCountries.map((country) {
                        return DropdownMenuItem<String?>(
                          value: country,
                          child: Text(country),
                        );
                      }),
                    ],
                    onChanged: provider.selectedType == "country"
                        ? (val) => provider.setCountry(val)
                        : null,
                  ),
                ),
              ],
            ),

            const SizedBox(height: 16),

            /// Date Range Picker
            Row(
              children: [
                Expanded(
                  child: _buildDateRangePicker(
                    context: context,
                    startDate: provider.startDate,
                    endDate: provider.endDate,
                    onPick: (range) {
                      provider.setDateRange(range.start, range.end);
                    },
                  ),
                ),
                const SizedBox(
                  width: 10,
                ),
                IconButton(
                    onPressed: provider.isLoading ? null : provider.fetchStats,
                    icon: Icon(Icons.search))
              ],
            ),

            /// Apply button
            // SizedBox(
            //   width: double.infinity,
            //   child: ElevatedButton(
            //     onPressed: provider.isLoading ? null : provider.fetchStats,
            //     style: ElevatedButton.styleFrom(
            //       padding: const EdgeInsets.symmetric(vertical: 14),
            //       shape: RoundedRectangleBorder(
            //         borderRadius: BorderRadius.circular(8),
            //       ),
            //     ),
            //     child: provider.isLoading
            //         ? const Row(
            //             mainAxisAlignment: MainAxisAlignment.center,
            //             children: [
            //               SizedBox(
            //                 width: 18,
            //                 height: 18,
            //                 child: CircularProgressIndicator(strokeWidth: 2),
            //               ),
            //               SizedBox(width: 8),
            //               Text("Loading..."),
            //             ],
            //           )
            //         : const Text("Apply Filters"),
            //   ),
            // ),
          ],
        );
      },
    );
  }

  /// Dropdown builder
  Widget _buildDropdown<T>({
    required String label,
    required T value,
    required List<DropdownMenuItem<T>> items,
    required ValueChanged<T?>? onChanged,
  }) {
    return SizedBox(
      width: 220,
      child: DropdownButtonFormField<T>(
        value: value,
        isExpanded: true,
        decoration: InputDecoration(
          labelText: label,
          border: OutlineInputBorder(borderRadius: BorderRadius.circular(8)),
          contentPadding:
              const EdgeInsets.symmetric(horizontal: 12, vertical: 12),
        ),
        items: items,
        onChanged: onChanged,
      ),
    );
  }

  /// Date range picker builder
  Widget _buildDateRangePicker({
    required BuildContext context,
    required DateTime startDate,
    required DateTime endDate,
    required ValueChanged<DateTimeRange> onPick,
  }) {
    return InkWell(
      onTap: () async {
        final picked = await showDateRangePicker(
          context: context,
          initialDateRange: DateTimeRange(start: startDate, end: endDate),
          firstDate: DateTime(2020),
          lastDate: DateTime.now(),
          saveText: "Apply",
        );
        if (picked != null) onPick(picked);
      },
      child: InputDecorator(
        decoration: InputDecoration(
          labelText: "Date Range",
          border: OutlineInputBorder(borderRadius: BorderRadius.circular(8)),
          contentPadding:
              const EdgeInsets.symmetric(horizontal: 12, vertical: 12),
        ),
        child: Row(
          children: [
            const Icon(Icons.date_range, size: 18),
            const SizedBox(width: 8),
            Text(
              "${DateFormat('yyyy-MM-dd').format(startDate)} → "
              "${DateFormat('yyyy-MM-dd').format(endDate)}",
            ),
          ],
        ),
      ),
    );
  }
}



// class FilterSection extends StatelessWidget {
//   const FilterSection({super.key});

//   @override
//   Widget build(BuildContext context) {
//     return Consumer<StatsProvider>(
//       builder: (context, provider, child) {
//         return Card(
//           child: Padding(
//             padding: const EdgeInsets.all(16.0),
//             child: Column(
//               crossAxisAlignment: CrossAxisAlignment.start,
//               children: [
//                 Text(
//                   'Filters',
//                   style: Theme.of(context).textTheme.titleLarge,
//                 ),
//                 const SizedBox(height: 16),
//                 Row(
//                   children: [
//                     Expanded(
//                       child: Column(
//                         crossAxisAlignment: CrossAxisAlignment.start,
//                         children: [
//                           const Text('Type'),
//                           const SizedBox(height: 8),
//                           DropdownButtonFormField<String>(
//                             value: provider.selectedType,
//                             decoration: const InputDecoration(
//                               border: OutlineInputBorder(),
//                               contentPadding: EdgeInsets.symmetric(
//                                   horizontal: 12, vertical: 8),
//                             ),
//                             items: provider.availableTypes.map((type) {
//                               return DropdownMenuItem<String>(
//                                 value: type,
//                                 child: Text(type.toUpperCase()),
//                               );
//                             }).toList(),
//                             onChanged: (value) {
//                               if (value != null) {
//                                 provider.setType(value);
//                               }
//                             },
//                           ),
//                         ],
//                       ),
//                     ),
//                     const SizedBox(width: 16),
//                     Expanded(
//                       child: Column(
//                         crossAxisAlignment: CrossAxisAlignment.start,
//                         children: [
//                           const Text('Country'),
//                           const SizedBox(height: 8),
//                           DropdownButtonFormField<String>(
//                             value: provider.selectedCountry,
//                             decoration: const InputDecoration(
//                               border: OutlineInputBorder(),
//                               contentPadding: EdgeInsets.symmetric(
//                                   horizontal: 12, vertical: 8),
//                             ),
//                             hint: const Text('Select Country'),
//                             items: [
//                               const DropdownMenuItem<String>(
//                                 value: null,
//                                 child: Text('All Countries'),
//                               ),
//                               ...provider.availableCountries.map((country) {
//                                 return DropdownMenuItem<String>(
//                                   value: country,
//                                   child: Text(country),
//                                 );
//                               }).toList(),
//                             ],
//                             onChanged: provider.selectedType == 'country'
//                                 ? (value) {
//                                     provider.setCountry(value);
//                                   }
//                                 : null,
//                           ),
//                         ],
//                       ),
//                     ),
//                   ],
//                 ),
//                 const SizedBox(height: 16),
//                 Row(
//                   children: [
//                     Expanded(
//                       child: Column(
//                         crossAxisAlignment: CrossAxisAlignment.start,
//                         children: [
//                           const Text('Start Date'),
//                           const SizedBox(height: 8),
//                           InkWell(
//                             onTap: () async {
//                               final date = await showDatePicker(
//                                 context: context,
//                                 initialDate: provider.startDate,
//                                 firstDate: DateTime(2020),
//                                 lastDate: DateTime.now(),
//                               );
//                               if (date != null) {
//                                 provider.setDateRange(date, provider.endDate);
//                               }
//                             },
//                             child: Container(
//                               padding: const EdgeInsets.symmetric(
//                                   horizontal: 12, vertical: 16),
//                               decoration: BoxDecoration(
//                                 border: Border.all(color: Colors.grey),
//                                 borderRadius: BorderRadius.circular(4),
//                               ),
//                               child: Row(
//                                 children: [
//                                   const Icon(Icons.calendar_today, size: 16),
//                                   const SizedBox(width: 8),
//                                   Text(DateFormat('yyyy-MM-dd')
//                                       .format(provider.startDate)),
//                                 ],
//                               ),
//                             ),
//                           ),
//                         ],
//                       ),
//                     ),
//                     const SizedBox(width: 16),
//                     Expanded(
//                       child: Column(
//                         crossAxisAlignment: CrossAxisAlignment.start,
//                         children: [
//                           const Text('End Date'),
//                           const SizedBox(height: 8),
//                           InkWell(
//                             onTap: () async {
//                               final date = await showDatePicker(
//                                 context: context,
//                                 initialDate: provider.endDate,
//                                 firstDate: provider.startDate,
//                                 lastDate: DateTime.now(),
//                               );
//                               if (date != null) {
//                                 provider.setDateRange(provider.startDate, date);
//                               }
//                             },
//                             child: Container(
//                               padding: const EdgeInsets.symmetric(
//                                   horizontal: 12, vertical: 16),
//                               decoration: BoxDecoration(
//                                 border: Border.all(color: Colors.grey),
//                                 borderRadius: BorderRadius.circular(4),
//                               ),
//                               child: Row(
//                                 children: [
//                                   const Icon(Icons.calendar_today, size: 16),
//                                   const SizedBox(width: 8),
//                                   Text(DateFormat('yyyy-MM-dd')
//                                       .format(provider.endDate)),
//                                 ],
//                               ),
//                             ),
//                           ),
//                         ],
//                       ),
//                     ),
//                   ],
//                 ),
//                 const SizedBox(height: 20),
//                 SizedBox(
//                   width: double.infinity,
//                   child: ElevatedButton(
//                     onPressed: provider.isLoading
//                         ? null
//                         : () {
//                             provider.fetchStats();
//                           },
//                     style: ElevatedButton.styleFrom(
//                       padding: const EdgeInsets.symmetric(vertical: 16),
//                     ),
//                     child: provider.isLoading
//                         ? const Row(
//                             mainAxisAlignment: MainAxisAlignment.center,
//                             children: [
//                               SizedBox(
//                                 width: 16,
//                                 height: 16,
//                                 child:
//                                     CircularProgressIndicator(strokeWidth: 2),
//                               ),
//                               SizedBox(width: 8),
//                               Text('Loading...'),
//                             ],
//                           )
//                         : const Text('Apply Filters'),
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
