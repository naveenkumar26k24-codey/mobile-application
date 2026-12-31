import 'package:flutter/material.dart';

import '../data/signal_sync_dummy_data.dart';
import '../models/device_model.dart';
import '../widgets/app_page_header.dart';
import '../widgets/device_list_tile.dart';
import '../theme/app_spacing.dart';

class DevicesScreen extends StatefulWidget {
  const DevicesScreen({super.key});

  @override
  State<DevicesScreen> createState() => _DevicesScreenState();
}

class _DevicesScreenState extends State<DevicesScreen> {
  late final List<DeviceModel> _devices =
      List.of(SignalSyncDummyData.devices);
  String _query = '';

  List<DeviceModel> get _filteredDevices {
    final query = _query.trim().toLowerCase();
    if (query.isEmpty) return _devices;

    return _devices
        .where(
          (device) =>
              device.name.toLowerCase().contains(query) ||
              device.id.toLowerCase().contains(query) ||
              device.kind.name.toLowerCase().contains(query) ||
              device.status.toLowerCase().contains(query),
        )
        .toList();
  }

  Future<void> _addDevice() async {
    final formKey = GlobalKey<FormState>();
    final nameController = TextEditingController();
    var selectedKind = DeviceKind.sensor;

    final newDevice = await showDialog<DeviceModel>(
      context: context,
      builder: (dialogContext) => StatefulBuilder(
        builder: (context, setDialogState) => AlertDialog(
          title: const Text('Add demo device'),
          content: Form(
            key: formKey,
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                TextFormField(
                  key: const ValueKey('device-name-field'),
                  controller: nameController,
                  decoration: const InputDecoration(labelText: 'Device name'),
                  validator: (value) => value == null || value.trim().isEmpty
                      ? 'Enter a device name.'
                      : null,
                ),
                const SizedBox(height: AppSpacing.medium),
                DropdownButtonFormField<DeviceKind>(
                  key: const ValueKey('device-kind-dropdown'),
                  value: selectedKind,
                  decoration: const InputDecoration(labelText: 'Device type'),
                  items: DeviceKind.values
                      .map(
                        (kind) => DropdownMenuItem(
                          value: kind,
                          child: Text(_kindLabel(kind)),
                        ),
                      )
                      .toList(),
                  onChanged: (kind) {
                    if (kind != null) {
                      setDialogState(() => selectedKind = kind);
                    }
                  },
                ),
              ],
            ),
          ),
          actions: [
            TextButton(
              onPressed: () => Navigator.of(dialogContext).pop(),
              child: const Text('Cancel'),
            ),
            FilledButton(
              key: const ValueKey('device-add-confirm'),
              onPressed: () {
                if (!(formKey.currentState?.validate() ?? false)) return;
                final number = _devices.length + 1;
                Navigator.of(dialogContext).pop(
                  DeviceModel(
                    id: 'demo-device-$number',
                    name: nameController.text.trim(),
                    kind: selectedKind,
                    status: 'Online • Demo',
                    signalDbm: -62,
                    isOnline: true,
                  ),
                );
              },
              child: const Text('Add device'),
            ),
          ],
        ),
      ),
    );

    nameController.dispose();
    if (!mounted || newDevice == null) return;
    setState(() => _devices.insert(0, newDevice));
    ScaffoldMessenger.of(context).showSnackBar(
      const SnackBar(
        content: Text('Demo device added locally. No device was connected.'),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final devices = _filteredDevices;

    return SafeArea(
      child: CustomScrollView(
        slivers: [
          SliverPadding(
            padding: const EdgeInsets.fromLTRB(
              AppSpacing.xLarge,
              AppSpacing.large,
              AppSpacing.xLarge,
              AppSpacing.small,
            ),
            sliver: SliverList.list(
              children: [
                AppPageHeader(
                  title: 'Devices',
                  trailing: FilledButton.icon(
                    key: const ValueKey('device-add-button'),
                    onPressed: _addDevice,
                    icon: const Icon(Icons.add),
                    label: const Text('Add'),
                  ),
                ),
                const SizedBox(height: AppSpacing.large),
                SearchBar(
                  key: const ValueKey('device-search'),
                  hintText: 'Search devices',
                  leading: const Icon(Icons.search),
                  onChanged: (query) => setState(() => _query = query),
                ),
              ],
            ),
          ),
          if (devices.isEmpty)
            SliverPadding(
              padding: const EdgeInsets.fromLTRB(
                AppSpacing.xLarge,
                AppSpacing.small,
                AppSpacing.xLarge,
                AppSpacing.xxLarge,
              ),
              sliver: const SliverToBoxAdapter(
                child: Card(
                  child: Padding(
                    padding: EdgeInsets.all(AppSpacing.xLarge),
                    child: Text('No devices match this search.'),
                  ),
                ),
              ),
            )
          else
            SliverPadding(
              padding: const EdgeInsets.fromLTRB(
                AppSpacing.xLarge,
                AppSpacing.small,
                AppSpacing.xLarge,
                AppSpacing.xxLarge,
              ),
              sliver: SliverGrid(
                gridDelegate: const SliverGridDelegateWithMaxCrossAxisExtent(
                  maxCrossAxisExtent: 420,
                  mainAxisExtent: 92,
                  mainAxisSpacing: AppSpacing.small,
                  crossAxisSpacing: AppSpacing.small,
                ),
                delegate: SliverChildBuilderDelegate(
                  (context, index) => DeviceListTile(device: devices[index]),
                  childCount: devices.length,
                ),
              ),
            ),
        ],
      ),
    );
  }
}

String _kindLabel(DeviceKind kind) {
  return switch (kind) {
    DeviceKind.sensor => 'Sensor',
    DeviceKind.gateway => 'Gateway',
    DeviceKind.tracker => 'Tracker',
    DeviceKind.beacon => 'Beacon',
  };
}
