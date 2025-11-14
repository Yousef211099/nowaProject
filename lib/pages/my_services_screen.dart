import 'package:flutter/material.dart';
import 'package:nowa_runtime/nowa_runtime.dart';
import 'package:a/globals/auth_provider.dart';
import 'package:a/globals/service_provider.dart';
import 'package:provider/provider.dart';
import 'package:a/pages/create_service_screen.dart';
import 'package:a/components/service_card.dart';
import 'package:a/pages/service_details_screen.dart';

@NowaGenerated()
class MyServicesScreen extends StatefulWidget {
  @NowaGenerated({'loader': 'auto-constructor'})
  const MyServicesScreen({super.key});

  @override
  State<MyServicesScreen> createState() {
    return _MyServicesScreenState();
  }
}

@NowaGenerated()
class _MyServicesScreenState extends State<MyServicesScreen> {
  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addPostFrameCallback((_) {
      _loadMyServices();
    });
  }

  Future<void> _loadMyServices() async {
    final authProvider = AuthProvider.of(context);
    final serviceProvider = ServiceProvider.of(context);
    if (authProvider.currentUser != null) {
      await serviceProvider.fetchMyServices(authProvider.currentUser!.id);
    }
  }

  @override
  Widget build(BuildContext context) {
    final colorScheme = Theme.of(context).colorScheme;
    final serviceProvider = Provider.of<ServiceProvider>(context);
    final authProvider = Provider.of<AuthProvider>(context);
    return Scaffold(
      appBar: AppBar(
        title: const Text('خدماتي'),
        actions: [
          IconButton(
            icon: const Icon(Icons.add_rounded),
            onPressed: () {
              Navigator.push(
                context,
                MaterialPageRoute(
                  builder: (context) => const CreateServiceScreen(),
                ),
              );
            },
          ),
        ],
      ),
      body: serviceProvider.isLoading && serviceProvider.myServices.isEmpty
          ? const Center(child: CircularProgressIndicator())
          : serviceProvider.myServices.isEmpty
          ? Center(
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Icon(
                    Icons.work_outline_rounded,
                    size: 80,
                    color: colorScheme.onSurface.withValues(alpha: 0.3),
                  ),
                  const SizedBox(height: 24),
                  Text(
                    'لم تقم بإضافة خدمات بعد',
                    style: Theme.of(context).textTheme.titleLarge?.copyWith(
                      color: colorScheme.onSurface.withValues(alpha: 0.6),
                    ),
                  ),
                  const SizedBox(height: 8),
                  Text(
                    'ابدأ بإضافة خدمتك الأولى لكسب المال',
                    style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                      color: colorScheme.onSurface.withValues(alpha: 0.5),
                    ),
                    textAlign: TextAlign.center,
                  ),
                  const SizedBox(height: 32),
                  FilledButton.icon(
                    onPressed: () {
                      Navigator.push(
                        context,
                        MaterialPageRoute(
                          builder: (context) => const CreateServiceScreen(),
                        ),
                      );
                    },
                    icon: const Icon(Icons.add_rounded),
                    label: const Text('إضافة خدمة جديدة'),
                  ),
                ],
              ),
            )
          : RefreshIndicator(
              onRefresh: _loadMyServices,
              child: ListView.builder(
                padding: const EdgeInsets.all(16),
                itemCount: serviceProvider.myServices.length,
                itemBuilder: (context, index) {
                  final service = serviceProvider.myServices[index];
                  return ServiceCard(
                    service: service,
                    onTap: () {
                      Navigator.push(
                        context,
                        MaterialPageRoute(
                          builder: (context) =>
                              ServiceDetailsScreen(service: service),
                        ),
                      );
                    },
                  );
                },
              ),
            ),
    );
  }
}
