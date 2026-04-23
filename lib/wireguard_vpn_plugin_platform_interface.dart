import 'package:plugin_platform_interface/plugin_platform_interface.dart';

import 'wireguard_vpn_plugin_method_channel.dart';

abstract class WireguardVpnPluginPlatform extends PlatformInterface {
  /// Constructs a WireguardVpnPluginPlatform.
  WireguardVpnPluginPlatform() : super(token: _token);

  static final Object _token = Object();

  static WireguardVpnPluginPlatform _instance = MethodChannelWireguardVpnPlugin();

  /// The default instance of [WireguardVpnPluginPlatform] to use.
  ///
  /// Defaults to [MethodChannelWireguardVpnPlugin].
  static WireguardVpnPluginPlatform get instance => _instance;

  /// Platform-specific implementations should set this with their own
  /// platform-specific class that extends [WireguardVpnPluginPlatform] when
  /// they register themselves.
  static set instance(WireguardVpnPluginPlatform instance) {
    PlatformInterface.verifyToken(instance, _token);
    _instance = instance;
  }

  Future<String?> getPlatformVersion() {
    throw UnimplementedError('platformVersion() has not been implemented.');
  }
}
