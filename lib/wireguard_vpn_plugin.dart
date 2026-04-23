import 'package:flutter/services.dart';

import 'wireguard_vpn_plugin_platform_interface.dart';

class WireguardVpnPlugin {
  static final MethodChannel _channel = MethodChannel("wireguard_vpn_plugin");

  Future callCheckMethod() async {
    try {
      final result = await _channel.invokeMethod("call_wireguard_plugin");
      return result;
    } catch (err) {
      return err.toString();
    }
  }


  Future<String?> getPlatformVersion() {
    return WireguardVpnPluginPlatform.instance.getPlatformVersion();
  }
}
