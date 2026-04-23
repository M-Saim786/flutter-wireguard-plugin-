import 'package:flutter_test/flutter_test.dart';
import 'package:wireguard_vpn_plugin/wireguard_vpn_plugin.dart';
import 'package:wireguard_vpn_plugin/wireguard_vpn_plugin_platform_interface.dart';
import 'package:wireguard_vpn_plugin/wireguard_vpn_plugin_method_channel.dart';
import 'package:plugin_platform_interface/plugin_platform_interface.dart';

class MockWireguardVpnPluginPlatform
    with MockPlatformInterfaceMixin
    implements WireguardVpnPluginPlatform {

  @override
  Future<String?> getPlatformVersion() => Future.value('42');
}

void main() {
  final WireguardVpnPluginPlatform initialPlatform = WireguardVpnPluginPlatform.instance;

  test('$MethodChannelWireguardVpnPlugin is the default instance', () {
    expect(initialPlatform, isInstanceOf<MethodChannelWireguardVpnPlugin>());
  });

  test('getPlatformVersion', () async {
    WireguardVpnPlugin wireguardVpnPlugin = WireguardVpnPlugin();
    MockWireguardVpnPluginPlatform fakePlatform = MockWireguardVpnPluginPlatform();
    WireguardVpnPluginPlatform.instance = fakePlatform;

    expect(await wireguardVpnPlugin.getPlatformVersion(), '42');
  });
}
