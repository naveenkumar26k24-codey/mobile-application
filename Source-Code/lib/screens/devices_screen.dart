import 'package:flutter/material.dart';

import '../data/signal_sync_dummy_data.dart';
import '../widgets/app_page_header.dart';
import '../widgets/device_list_tile.dart';

class DevicesScreen extends StatelessWidget {
  const DevicesScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return SafeArea(
      child: CustomScrollView(
        slivers: [
          SliverPadding(
            padding: const EdgeInsets.fromLTRB(20, 12, 20, 8),
            sliver: SliverList.list(
              children: [
                AppPageHeader(
                  title: 'Devices',
                  trailing: FilledButton.icon(
                    onPressed: () {},
                    icon: const Icon(Icons.add),
                    label: const Text('Add'),
                  ),
                ),
                const SizedBox(height: 16),
                const SearchBar(
                  hintText: 'Search devices',
                  leading: Icon(Icons.search),
                  elevation: WidgetStatePropertyAll(0),
                  padding: WidgetStatePropertyAll(EdgeInsets.symmetric(horizontal: 16)),
                ),
              ],
            ),
          ),
          SliverPadding(
            padding: const EdgeInsets.fromLTRB(20, 8, 20, 24),
            sliver: SliverGrid(
              gridDelegate: const SliverGridDelegateWithMaxCrossAxisExtent(
                maxCrossAxisExtent: 420,
                mainAxisExtent: 92,
                mainAxisSpacing: 8,
                crossAxisSpacing: 8,
              ),
              delegate: SliverChildBuilderDelegate(
                (context, index) {
                  return DeviceListTile(device: SignalSyncDummyData.devices[index]);
                },
                childCount: SignalSyncDummyData.devices.length,
              ),
            ),
          ),
        ],
      ),
    );
  }
}
