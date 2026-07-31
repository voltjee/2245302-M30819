import 'package:flutter/material.dart';
import 'package:up2245302/app.dart';
import 'package:up2245302/screens/staff_detail_screen.dart';
import 'package:up2245302/widgets/empty_state.dart';
import 'package:up2245302/widgets/staff_card.dart';

// Staff browsing page.
class BrowseStaffScreen extends StatefulWidget {
  const BrowseStaffScreen({super.key});

  @override
  State<BrowseStaffScreen> createState() => _BrowseStaffScreenState();
}

class _BrowseStaffScreenState extends State<BrowseStaffScreen> {
  late final TextEditingController _searchController;

  @override
  void initState() {
    super.initState();
    _searchController = TextEditingController();
  }

  @override
  void dispose() {
    _searchController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final controller = AppScope.of(context);
    final profiles = controller.filteredProfiles;

    return SafeArea(
      top: false,
      child: Column(
        children: [
          Container(
            width: double.infinity,
            color: Theme.of(context).colorScheme.surfaceContainerLowest,
            child: Center(
              child: ConstrainedBox(
                constraints: const BoxConstraints(maxWidth: 1180),
                child: Padding(
                  padding: const EdgeInsets.fromLTRB(16, 18, 16, 14),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        'Find the right supervisor',
                        style: Theme.of(context).textTheme.headlineSmall?.copyWith(
                              fontWeight: FontWeight.bold,
                            ),
                      ),
                      const SizedBox(height: 6),
                      const Text(
                        'Search by staff name, research area, project topic, or technology.',
                      ),
                      const SizedBox(height: 16),
                      TextField(
                        key: const Key('browseSearchField'),
                        controller: _searchController,
                        onChanged: controller.setSearchQuery,
                        decoration: InputDecoration(
                          labelText: 'Search supervisors',
                          prefixIcon: const Icon(Icons.search),
                          suffixIcon: controller.searchQuery.isEmpty
                              ? null
                              : IconButton(
                                  tooltip: 'Clear search',
                                  onPressed: () {
                                    _searchController.clear();
                                    controller.setSearchQuery('');
                                  },
                                  icon: const Icon(Icons.clear),
                                ),
                        ),
                      ),
                      const SizedBox(height: 12),
                      SingleChildScrollView(
                        scrollDirection: Axis.horizontal,
                        child: Row(
                          children: [
                            FilterChip(
                              label: const Text('All areas'),
                              selected: controller.selectedArea == null,
                              onSelected: (_) => controller.setAreaFilter(null),
                            ),
                            const SizedBox(width: 8),
                            ...controller.allAreas.map(
                              (area) => Padding(
                                padding: const EdgeInsets.only(right: 8),
                                child: FilterChip(
                                  label: Text(area),
                                  selected: controller.selectedArea == area,
                                  onSelected: (_) => controller.setAreaFilter(area),
                                ),
                              ),
                            ),
                          ],
                        ),
                      ),
                    ],
                  ),
                ),
              ),
            ),
          ),
          Expanded(
            child: profiles.isEmpty
                ? EmptyState(
                    icon: Icons.person_search,
                    title: 'No supervisors found',
                    message:
                        'Try a different search term or remove the selected area filter.',
                    action: OutlinedButton.icon(
                      onPressed: () {
                        _searchController.clear();
                        controller.clearFilters();
                      },
                      icon: const Icon(Icons.filter_alt_off),
                      label: const Text('Clear filters'),
                    ),
                  )
                : LayoutBuilder(
                    builder: (context, constraints) {
                      final columns = constraints.maxWidth >= 1050
                          ? 3
                          : constraints.maxWidth >= 680
                              ? 2
                              : 1;
                      return GridView.builder(
                        padding: const EdgeInsets.all(16),
                        gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
                          crossAxisCount: columns,
                          crossAxisSpacing: 16,
                          mainAxisSpacing: 16,
                          mainAxisExtent: StaffCard.preferredHeight,
                        ),
                        itemCount: profiles.length,
                        itemBuilder: (context, index) {
                          final profile = profiles[index];
                          return StaffCard(
                            profile: profile,
                            isFavourite: controller.isFavourite(profile.id),
                            onToggleFavourite: () =>
                                controller.toggleFavourite(profile.id),
                            onOpen: () => Navigator.of(context).push(
                              MaterialPageRoute<void>(
                                builder: (_) =>
                                    StaffDetailScreen(profileId: profile.id),
                              ),
                            ),
                          );
                        },
                      );
                    },
                  ),
          ),
        ],
      ),
    );
  }
}
