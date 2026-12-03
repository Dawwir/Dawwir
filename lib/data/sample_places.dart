import '../models/place.dart';

// Phase 1 only: temporary sample data (invented places).
const List<Place> samplePlaces = [
  Place(name: 'Cedar Corner Cafe', category: PlaceCategory.coffeeShop, city: 'Beirut', address: 'Hamra Street, Beirut', rating: 4.5, ratingCount: 320, phone: '+961 1 000 001', hours: '8:00 - 23:00'),
  Place(name: 'Sahtein Grill', category: PlaceCategory.restaurant, city: 'Beirut', address: 'Gemmayzeh, Beirut', rating: 4.3, ratingCount: 540, phone: '+961 1 000 002', hours: '12:00 - 00:00'),
  Place(name: 'Blue Door Coffee', category: PlaceCategory.coffeeShop, city: 'Jounieh', address: 'Maameltein, Jounieh', rating: 4.1, ratingCount: 120, phone: '+961 9 000 003', hours: '7:30 - 22:00'),
  Place(name: 'Sea Breeze Kitchen', category: PlaceCategory.restaurant, city: 'Jounieh', address: 'Jounieh Bay, Jounieh', rating: 4.6, ratingCount: 410, phone: '+961 9 000 004', hours: '11:00 - 01:00'),
  Place(name: 'Old Souk Bites', category: PlaceCategory.restaurant, city: 'Tripoli', address: 'Old Souk, Tripoli', rating: 4.4, ratingCount: 260, phone: '+961 6 000 005', hours: '10:00 - 23:00'),
  Place(name: 'Mint & Bean', category: PlaceCategory.coffeeShop, city: 'Tripoli', address: 'El Mina, Tripoli', rating: 4.0, ratingCount: 95, phone: '+961 6 000 006', hours: '8:00 - 22:00'),
  Place(name: 'Harbor Table', category: PlaceCategory.restaurant, city: 'Sidon', address: 'Sidon Corniche, Sidon', rating: 4.2, ratingCount: 180, phone: '+961 7 000 007', hours: '12:00 - 23:30'),
  Place(name: 'Citadel Coffee House', category: PlaceCategory.coffeeShop, city: 'Sidon', address: 'Near the Sea Castle, Sidon', rating: 4.3, ratingCount: 150, phone: '+961 7 000 008', hours: '8:00 - 23:00'),
  Place(name: 'Valley View Restaurant', category: PlaceCategory.restaurant, city: 'Zahle', address: 'Berdawni River, Zahle', rating: 4.7, ratingCount: 690, phone: '+961 8 000 009', hours: '11:00 - 00:00'),
  Place(name: 'Vineyard Cafe', category: PlaceCategory.coffeeShop, city: 'Zahle', address: 'Main Street, Zahle', rating: 4.2, ratingCount: 110, phone: '+961 8 000 010', hours: '7:00 - 21:00'),
];