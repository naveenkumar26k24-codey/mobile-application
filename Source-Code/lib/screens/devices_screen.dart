import 'package:flutter/material.dart';

import '../data/signal_sync_dummy_data.dart';
import '../widgets/app_page_header.dart';
import '../widgets/device_list_tile.dart';
import '../theme/app_spacing.dart';

class DevicesScreen extends StatelessWidget {
  const DevicesScreen({super.key});

  @override
  Widget build(BuildContext context) {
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
                    onPressed: () {},
                    icon: const Icon(Icons.add),
                    label: const Text('Add'),
                  ),
                ),
                const SizedBox(height: AppSpacing.large),
                const SearchBar(
                  hintText: 'Search devices',
                  leading: Icon(Icons.search),
                ),
              ],
            ),
          ),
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
