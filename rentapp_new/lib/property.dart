
class Property {
  final String id;
  final String title;
  final String description;
  final double price;
  final String imageUrl;

  const Property({
    required this.id,
    required this.title,
    required this.description,
    required this.price,
    required this.imageUrl,
  });
}

final List<Property> dummyProperties = [
  Property(
    id: '1',
    title: 'Cozy Downtown Apartment',
    description: 'A beautiful and cozy apartment in the heart of the city. Perfect for a single person or a couple.',
    price: 1200.00,
    imageUrl: 'https://picsum.photos/seed/picsum/200/300',
  ),
  Property(
    id: '2',
    title: 'Spacious Suburban House',
    description: 'A large house in a quiet suburban neighborhood. Ideal for families.',
    price: 2500.00,
    imageUrl: 'https://picsum.photos/seed/picsum/200/300',
  ),
  Property(
    id: '3',
    title: 'Modern Loft with a View',
    description: 'A stylish loft with a stunning view of the city skyline.',
    price: 1800.00,
    imageUrl: 'https://picsum.photos/seed/picsum/200/300',
  ),
];
