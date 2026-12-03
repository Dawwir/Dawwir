enum PlaceCategory { restaurant, coffeeShop }

class Place {
  final String name;
  final PlaceCategory category;
  final String city;
  final String address;
  final double rating;
  final int ratingCount;
  final String phone;
  final String hours;

  const Place({
    required this.name,
    required this.category,
    required this.city,
    required this.address,
    required this.rating,
    required this.ratingCount,
    required this.phone,
    required this.hours,
  });

  String get categoryLabel =>
      category == PlaceCategory.restaurant ? 'Restaurant' : 'Coffee shop';

  String get mapsUrl =>
      'https://www.google.com/maps/search/?api=1&query='
      '${Uri.encodeComponent('$name, $city, Lebanon')}';
}