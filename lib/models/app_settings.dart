class AppSettings {
  String? appSettingsTableKey;
  String? appSettingsTableValue;
  String? appSettingsTableTimestamp;

  AppSettings({
    this.appSettingsTableKey,
    this.appSettingsTableValue,
    this.appSettingsTableTimestamp,
  });

  Map<String, dynamic> toMap() {
    return {
      'APP_SETTINGS_TABLE_KEY': appSettingsTableKey,
      'APP_SETTINGS_TABLE_VALUE': appSettingsTableValue,
      'APP_SETTINGS_TABLE_TIMESTAMP': appSettingsTableTimestamp,
    };
  }

  factory AppSettings.fromMap(Map<String, dynamic> map) {
    return AppSettings(
      appSettingsTableKey: map['APP_SETTINGS_TABLE_KEY'],
      appSettingsTableValue: map['APP_SETTINGS_TABLE_VALUE'],
      appSettingsTableTimestamp: map['APP_SETTINGS_TABLE_TIMESTAMP'],
    );
  }
}
