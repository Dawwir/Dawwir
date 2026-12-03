import 'package:flutter/material.dart';
import 'package:url_launcher/url_launcher.dart';
import '../data/sample_places.dart';
import '../models/place.dart';

class HomePage extends StatefulWidget {
  const HomePage({super.key});

  @override
  State<HomePage> createState() => _HomePageState();
}

class _HomePageState extends State<HomePage> {
  final TextEditingController _controller = TextEditingController();
  PlaceCategory? _category; // null means "All"
  String _location = '';

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  // Filter by category and location, then sort by rating (best first).
  List<Place> get _results {
    final loc = _location.trim().toLowerCase();
    final list = samplePlaces.where((p) {
      final matchesCategory = _category == null || p.category == _category;
      final matchesLocation = loc.isEmpty ||
          p.city.toLowerCase().contains(loc) ||
          p.address.toLowerCase().contains(loc);
      return matchesCategory && matchesLocation;
    }).toList();

    list.sort((a, b) {
      final byRating = b.rating.compareTo(a.rating);
      return byRating != 0 ? byRating : b.ratingCount.compareTo(a.ratingCount);
    });
    return list;
  }

  void _search() => setState(() => _location = _controller.text);

  Future<void> _openMaps(Place place) async {
    try {
      final ok = await launchUrl(
        Uri.parse(place.mapsUrl),
        mode: LaunchMode.externalApplication,
      );
      if (!ok) _showMessage('Could not open Google Maps');
    } catch (_) {
      _showMessage('Could not open Google Maps');
    }
  }

  void _showMessage(String text) {
    if (!mounted) return;
    ScaffoldMessenger.of(context).showSnackBar(SnackBar(content: Text(text)));
  }

  void _showDetails(Place place) {
    showModalBottomSheet(
      context: context,
      showDragHandle: true,
      builder: (_) => Padding(
        padding: const EdgeInsets.fromLTRB(20, 0, 20, 24),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(place.name, style: Theme.of(context).textTheme.headlineSmall),
            const SizedBox(height: 4),
            Text(place.categoryLabel),
            const SizedBox(height: 12),
            Row(children: [
              const Icon(Icons.star, color: Colors.amber, size: 20),
              const SizedBox(width: 4),
              Text('${place.rating}  (${place.ratingCount} reviews)'),
            ]),
            const SizedBox(height: 12),
            _detailRow(Icons.place_outlined, place.address),
            _detailRow(Icons.phone_outlined, place.phone),
            _detailRow(Icons.access_time, place.hours),
            const SizedBox(height: 16),
            SizedBox(
              width: double.infinity,
              child: FilledButton.icon(
                onPressed: () => _openMaps(place),
                icon: const Icon(Icons.map_outlined),
                label: const Text('Open in Google Maps'),
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _detailRow(IconData icon, String text) => Padding(
        padding: const EdgeInsets.symmetric(vertical: 4),
        child: Row(children: [
          Icon(icon, size: 20),
          const SizedBox(width: 8),
          Expanded(child: Text(text)),
        ]),
      );

  Widget _categoryChip(String label, PlaceCategory? value) => ChoiceChip(
        label: Text(label),
        selected: _category == value,
        onSelected: (_) => setState(() => _category = value),
      );

  @override
  Widget build(BuildContext context) {
    final results = _results;

    return Scaffold(
      appBar: AppBar(title: const Text('Dawwir')),
      body: Column(
        children: [
          Padding(
            padding: const EdgeInsets.fromLTRB(16, 12, 16, 4),
            child: TextField(
              controller: _controller,
              textInputAction: TextInputAction.search,
              onSubmitted: (_) => _search(),
              decoration: InputDecoration(
                hintText: 'City or area in Lebanon',
                prefixIcon: const Icon(Icons.search),
                suffixIcon: IconButton(
                  icon: const Icon(Icons.arrow_forward),
                  onPressed: _search,
                ),
                border: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(12),
                ),
              ),
            ),
          ),
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 16),
            child: Wrap(
              spacing: 8,
              children: [
                _categoryChip('All', null),
                _categoryChip('Restaurants', PlaceCategory.restaurant),
                _categoryChip('Coffee shops', PlaceCategory.coffeeShop),
              ],
            ),
          ),
          Expanded(
            child: results.isEmpty
                ? const Center(
                    child: Column(
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        Icon(Icons.search_off, size: 48),
                        SizedBox(height: 8),
                        Text('No places found.\nTry another area or category.',
                            textAlign: TextAlign.center),
                      ],
                    ),
                  )
                : ListView.builder(
                    padding: const EdgeInsets.all(12),
                    itemCount: results.length,
                    itemBuilder: (_, i) {
                      final p = results[i];
                      return Card(
                        child: ListTile(
                          leading: CircleAvatar(
                            child: Icon(p.category == PlaceCategory.restaurant
                                ? Icons.restaurant
                                : Icons.local_cafe),
                          ),
                          title: Text(p.name),
                          subtitle: Text('${p.city}  •  ${p.categoryLabel}'),
                          trailing: Row(
                            mainAxisSize: MainAxisSize.min,
                            children: [
                              const Icon(Icons.star,
                                  color: Colors.amber, size: 18),
                              const SizedBox(width: 2),
                              Text('${p.rating}'),
                            ],
                          ),
                          onTap: () => _showDetails(p),
                        ),
                      );
                    },
                  ),
          ),
        ],
      ),
    );
  }
}