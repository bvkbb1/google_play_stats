class InstallStats {
  final String date;
  final String packageName;
  final String? country;
  final int dailyDeviceInstalls;
  final int dailyDeviceUninstalls;
  final int dailyDeviceUpgrades;
  final int totalUserInstalls;
  final int dailyUserInstalls;
  final int dailyUserUninstalls;
  final int activeDeviceInstalls;
  final int installEvents;
  final int updateEvents;
  final int uninstallEvents;

  InstallStats({
    required this.date,
    required this.packageName,
    this.country,
    required this.dailyDeviceInstalls,
    required this.dailyDeviceUninstalls,
    required this.dailyDeviceUpgrades,
    required this.totalUserInstalls,
    required this.dailyUserInstalls,
    required this.dailyUserUninstalls,
    required this.activeDeviceInstalls,
    required this.installEvents,
    required this.updateEvents,
    required this.uninstallEvents,
  });

  factory InstallStats.fromJson(Map<String, dynamic> json) {
    return InstallStats(
      date: json['Date'] ?? '',
      packageName: json['Package name'] ?? '',
      country: json['Country'],
      dailyDeviceInstalls:
          int.tryParse(json['Daily Device Installs'].toString()) ?? 0,
      dailyDeviceUninstalls:
          int.tryParse(json['Daily Device Uninstalls'].toString()) ?? 0,
      dailyDeviceUpgrades:
          int.tryParse(json['Daily Device Upgrades'].toString()) ?? 0,
      totalUserInstalls:
          int.tryParse(json['Total User Installs'].toString()) ?? 0,
      dailyUserInstalls:
          int.tryParse(json['Daily User Installs'].toString()) ?? 0,
      dailyUserUninstalls:
          int.tryParse(json['Daily User Uninstalls'].toString()) ?? 0,
      activeDeviceInstalls:
          int.tryParse(json['Active Device Installs'].toString()) ?? 0,
      installEvents: int.tryParse(json['Install events'].toString()) ?? 0,
      updateEvents: int.tryParse(json['Update events'].toString()) ?? 0,
      uninstallEvents: int.tryParse(json['Uninstall events'].toString()) ?? 0,
    );
  }
}

class StatsResponse {
  final bool success;
  final String type;
  final String file;
  final List<String> countries;
  final List<InstallStats> records;

  StatsResponse({
    required this.success,
    required this.type,
    required this.file,
    required this.countries,
    required this.records,
  });

  factory StatsResponse.fromJson(Map<String, dynamic> json) {
    return StatsResponse(
      success: json['success'] ?? false,
      type: json['type'] ?? '',
      file: json['file'] ?? '',
      countries: List<String>.from(json['countries'] ?? []),
      records: (json['records'] as List<dynamic>?)
              ?.map((record) => InstallStats.fromJson(record))
              .toList()
              .reversed
              .toList() ??
          [],
    );
  }
}
