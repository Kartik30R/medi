import '../../domain/entities/pharmacy_entity.dart';

class PharmacyModel extends PharmacyEntity {
  PharmacyModel({
    required super.image,
    required super.name,
    required super.distance,
    required super.rating,
    required super.reviews,
  });

  factory PharmacyModel.fromMap(Map<String, dynamic> map) {
    return PharmacyModel(
      image: map['image'],
      name: map['name'],
      distance: map['distance'],
      rating: map['rating'],
      reviews: map['reviews'],
    );
  }
}
