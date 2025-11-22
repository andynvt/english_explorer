import 'package:flutter/material.dart';

class LocationSelector extends StatelessWidget {
  final String query;
  final ValueChanged<String> onQueryChanged;
  final VoidCallback onUseCurrent;
  final List<String> suggestions;
  final ValueChanged<String> onSelectSuggestion;
  const LocationSelector({
    super.key,
    required this.query,
    required this.onQueryChanged,
    required this.onUseCurrent,
    required this.suggestions,
    required this.onSelectSuggestion,
  });

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Container(
          height: 48,
          decoration: BoxDecoration(color: const Color(0xFFF3F3F5), borderRadius: BorderRadius.circular(16), border: Border.all(color: const Color(0xFFE5E5E5))),
          padding: const EdgeInsets.symmetric(horizontal: 12),
          child: Row(
            children: [
              const Icon(Icons.search, size: 20, color: Color(0xFF717182)),
              const SizedBox(width: 8),
              Expanded(
                child: TextField(
                  onChanged: onQueryChanged,
                  decoration: const InputDecoration(border: InputBorder.none, hintText: 'Search location or context...', hintStyle: TextStyle(fontSize: 16, color: Color(0xFF717182))),
                ),
              ),
              TextButton(
                onPressed: onUseCurrent,
                child: const Text('Use current', style: TextStyle(color: Color(0xFF1D4ED8))),
              ),
            ],
          ),
        ),
        const SizedBox(height: 8),
        Wrap(
          spacing: 8,
          runSpacing: 8,
          children: suggestions
              .map((s) => GestureDetector(
                    onTap: () => onSelectSuggestion(s),
                    child: Container(
                      padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 7),
                      decoration: BoxDecoration(color: Colors.white, borderRadius: BorderRadius.circular(32768), border: Border.all(color: const Color(0xFFE5E5E5))),
                      child: Text(s, style: const TextStyle(fontSize: 12, color: Color(0xFF525252))),
                    ),
                  ))
              .toList(),
        ),
      ],
    );
  }
}
