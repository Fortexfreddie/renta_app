class Hotel {
  final String imageUrl;
  final String name;
  final bool isOngoing;
  final int nights;
  final String dateRange;
  final String location;

  Hotel({
    required this.imageUrl,
    required this.name,
    required this.isOngoing,
    required this.nights,
    required this.dateRange,
    required this.location,
  });
}

final List<Hotel> dummyHotels = [
  Hotel(
    imageUrl:
        'https://images.unsplash.com/photo-1542314831-068cd1dbfeeb?auto=format&fit=crop&w=800&q=80',
    name: 'JW Marriott Hotel',
    isOngoing: true,
    nights: 2,
    dateRange: '20 Jan - 22 Jan 2025',
    location: 'Singapore, Bali Indonesia',
  ),
  Hotel(
    imageUrl:
        'https://images.unsplash.com/photo-1501117716987-c8e2aeea0b7a?auto=format&fit=crop&w=800&q=80',
    name: 'Wilson Resort',
    isOngoing: false,
    nights: 5,
    dateRange: '28 Jan 2025',
    location: 'El-Nido, Palawan',
  ),
  Hotel(
    imageUrl:
        'https://images.unsplash.com/photo-1566073771259-6a8506099945?auto=format&fit=crop&w=800&q=80',
    name: 'El-Nido Resort',
    isOngoing: false,
    nights: 7,
    dateRange: '1 Feb 2025',
    location: 'El-Nido, Palawan',
  ),
];
