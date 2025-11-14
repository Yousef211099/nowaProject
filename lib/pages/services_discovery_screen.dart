import 'package:flutter/material.dart';
import 'package:nowa_runtime/nowa_runtime.dart';
import 'package:a/globals/service_provider.dart';
import 'package:provider/provider.dart';
import 'package:a/globals/auth_provider.dart';
import 'package:a/service_category.dart';
import 'package:a/service_category_extension.dart';
import 'package:a/components/service_card.dart';
import 'package:a/pages/service_details_screen.dart';

@NowaGenerated()
class ServicesDiscoveryScreen extends StatefulWidget {
  @NowaGenerated({'loader': 'auto-constructor'})
  const ServicesDiscoveryScreen({super.key});

  @override
  State<ServicesDiscoveryScreen> createState() {
    return _ServicesDiscoveryScreenState();
  }
}

@NowaGenerated()
class _ServicesDiscoveryScreenState extends State<ServicesDiscoveryScreen> {
  final _searchController = TextEditingController();

  @override
  void dispose() {
    _searchController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final colorScheme = Theme.of(context).colorScheme;
    final serviceProvider = Provider.of<ServiceProvider>(context);
    final authProvider = Provider.of<AuthProvider>(context);
    return Scaffold(
      appBar: AppBar(
        title: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const Text('خدماتي'),
            Text(
              'Khidmati',
              style: Theme.of(context).textTheme.bodySmall?.copyWith(
                color: colorScheme.onSurface.withValues(alpha: 0.6),
              ),
            ),
          ],
        ),
        actions: [
          IconButton(
            icon: const Icon(Icons.notifications_outlined),
            onPressed: () {},
          ),
        ],
      ),
      body: serviceProvider.isLoading && serviceProvider.services.isEmpty
          ? const Center(child: CircularProgressIndicator())
          : Column(
              children: [
                Padding(
                  padding: const EdgeInsets.all(16),
                  child: TextField(
                    controller: _searchController,
                    decoration: InputDecoration(
                      hintText: 'ابحث عن خدمة...',
                      prefixIcon: const Icon(Icons.search_rounded),
                      border: OutlineInputBorder(
                        borderRadius: BorderRadius.circular(12),
                      ),
                      filled: true,
                      fillColor: colorScheme.surface,
                    ),
                    onChanged: (value) {
                      serviceProvider.setSearchQuery(value);
                    },
                  ),
                ),
                SizedBox(
                  height: 50,
                  child: ListView(
                    scrollDirection: Axis.horizontal,
                    padding: const EdgeInsets.symmetric(horizontal: 16),
                    children: [
                      FilterChip(
                        label: const Text('الكل'),
                        selected: serviceProvider.selectedCategory == null,
                        onSelected: (_) => serviceProvider.setCategory(null),
                      ),
                      const SizedBox(width: 8),
                      ...ServiceCategory.values.map(
                        (category) => Padding(
                          padding: const EdgeInsets.only(left: 8),
                          child: FilterChip(
                            label: Text(category.nameAr),
                            selected:
                                serviceProvider.selectedCategory == category,
                            onSelected: (_) =>
                                serviceProvider.setCategory(category),
                          ),
                        ),
                      ),
                    ],
                  ),
                ),
                const SizedBox(height: 8),
                Expanded(
                  child: serviceProvider.filteredServices.isEmpty
                      ? Center(
                          child: Column(
                            mainAxisAlignment: MainAxisAlignment.center,
                            children: [
                              Icon(
                                Icons.search_off_rounded,
                                size: 64,
                                color: colorScheme.onSurface.withValues(
                                  alpha: 0.3,
                                ),
                              ),
                              const SizedBox(height: 16),
                              Text(
                                'لا توجد خدمات متاحة',
                                style: Theme.of(context).textTheme.titleMedium
                                    ?.copyWith(
                                      color: colorScheme.onSurface.withValues(
                                        alpha: 0.6,
                                      ),
                                    ),
                              ),
                            ],
                          ),
                        )
                      : RefreshIndicator(
                          onRefresh: () => serviceProvider.fetchServices(),
                          child: ListView.builder(
                            padding: const EdgeInsets.all(16),
                            itemCount: serviceProvider.filteredServices.length,
                            itemBuilder: (context, index) {
                              final service =
                                  serviceProvider.filteredServices[index];
                              return ServiceCard(
                                service: service,
                                onTap: () {
                                  Navigator.push(
                                    context,
                                    MaterialPageRoute(
                                      builder: (context) =>
                                          ServiceDetailsScreen(
                                            service: service,
                                          ),
                                    ),
                                  );
                                },
                              );
                            },
                          ),
                        ),
                ),
              ],
            ),
    );
  }
}
