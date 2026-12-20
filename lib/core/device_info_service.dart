import 'dart:io';

import 'package:device_info_plus/device_info_plus.dart';

class DeviceInfoService {
  DeviceInfoService(this._plugin);

  final DeviceInfoPlugin _plugin;

  Future<String> label() async {
    if (Platform.isIOS) {
      final info = await _plugin.iosInfo;
      return '${info.utsname.machine} (${info.systemName} ${info.systemVersion})';
    }
    if (Platform.isAndroid) {
      final info = await _plugin.androidInfo;
      return '${info.brand} ${info.model} (Android ${info.version.release})';
    }
    return Platform.operatingSystem;
  }
}
