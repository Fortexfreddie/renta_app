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
    imageUrl: 'https://placehold.co/100x100/E0E0E0/9E9E9E?text=Hotel',
    name: 'JW Marriot Hotel',
    isOngoing: true,
    nights: 2,
    dateRange: '20 Jan - 22 Jan 2025',
    location: 'Singapore, Bali Indonesia',
  ),
  Hotel(
    imageUrl: 'https://placehold.co/100x100/E0E0E0/9E9E9E?text=Hotel',
    name: 'Wilson Resort',
    isOngoing: false,
    nights: 5,
    dateRange: '28 Jan 2025',
    location: 'El-Nido, Palawan',
  ),
  Hotel(
    imageUrl: 'https://placehold.co/100x100/E0E0E0/9E9E9E?text=Hotel',
    name: 'El-Nido Resort',
    isOngoing: false,
    nights: 7,
    dateRange: '1 Feb 2025',
    location: 'El-Nido, Palawan',
  ),
];
