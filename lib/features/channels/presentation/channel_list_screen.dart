import 'package:flutter/material.dart';

import '../../../core/models/xtream_credentials.dart';
import '../../../core/services/xtream_api_service.dart';

class ChannelListScreen extends StatelessWidget {
  const ChannelListScreen({super.key, required this.credentials});

  final XtreamCredentials credentials;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('التصنيفات المباشرة')),
      body: FutureBuilder<List<dynamic>>(
        future: const XtreamApiService().fetchLiveCategories(credentials),
        builder: (context, snapshot) {
          if (snapshot.connectionState == ConnectionState.waiting) {
            return const Center(child: CircularProgressIndicator());
          }

          if (snapshot.hasError) {
            return Center(child: Text('خطأ: ${snapshot.error}'));
          }

          final categories = snapshot.data ?? [];

          if (categories.isEmpty) {
            return const Center(child: Text('لا توجد تصنيفات متاحة.'));
          }

          return ListView.separated(
            itemCount: categories.length,
            separatorBuilder: (_, _) => const Divider(height: 0),
            itemBuilder: (context, index) {
              final item = categories[index] as Map<String, dynamic>;
              return ListTile(
                title: Text(item['category_name']?.toString() ?? 'Unknown'),
                subtitle: Text('ID: ${item['category_id']}'),
              );
            },
          );
        },
      ),
    );
  }
}
