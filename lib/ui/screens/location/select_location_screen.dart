import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../../../viewmodels/location_select_view_model.dart';
import '../../../core/services/location_service.dart';

class SelectLocationScreen extends StatelessWidget {
  const SelectLocationScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return ChangeNotifierProvider(
      create: (_) => LocationSelectViewModel(locationService: context.read<LocationService>())..load(),
      child: const _SelectLocationBody(),
    );
  }
}

class _SelectLocationBody extends StatelessWidget {
  const _SelectLocationBody();

  @override
  Widget build(BuildContext context) {
    final vm = context.watch<LocationSelectViewModel>();
    final suggestions = vm.suggestions();
    return Scaffold(
      appBar: AppBar(title: const Text('Select Location')), 
      body: Padding(
        padding: const EdgeInsets.fromLTRB(24, 16, 24, 24),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text('Current city: ${vm.city}', style: const TextStyle(fontSize: 16, color: Color(0xFF525252))),
            const SizedBox(height: 12),
            TextField(
              onChanged: vm.setQuery,
              decoration: InputDecoration(
                hintText: 'Search location or context...',
                prefixIcon: const Icon(Icons.search),
                filled: true,
                fillColor: const Color(0xFFF3F3F5),
                border: OutlineInputBorder(borderRadius: BorderRadius.circular(16), borderSide: const BorderSide(color: Color(0xFFE5E5E5))),
                enabledBorder: OutlineInputBorder(borderRadius: BorderRadius.circular(16), borderSide: const BorderSide(color: Color(0xFFE5E5E5))),
              ),
            ),
            const SizedBox(height: 16),
            Row(
              children: [
                ElevatedButton(onPressed: () => Navigator.of(context).pop(suggestions.isNotEmpty ? suggestions.first : null), child: const Text('Use current')),
              ],
            ),
            const SizedBox(height: 16),
            Expanded(
              child: ListView.separated(
                itemCount: suggestions.length,
                separatorBuilder: (_, __) => const SizedBox(height: 8),
                itemBuilder: (_, i) {
                  final s = suggestions[i];
                  return ListTile(
                    title: Text(s),
                    trailing: const Icon(Icons.chevron_right),
                    shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12), side: const BorderSide(color: Color(0xFFE5E5E5))),
                    onTap: () => Navigator.of(context).pop(s),
                  );
                },
              ),
            ),
          ],
        ),
      ),
    );
  }
}
