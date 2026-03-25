import 'package:equatable/equatable.dart';

/// A class that represents a Cake entity.
class Cake extends Equatable {
  const Cake({
    required this.title,
    required this.description,
    required this.image,
  });

  final String title;
  final String description;
  final String image;

  factory Cake.fromJson(Map<String, dynamic> json) {
    return Cake(
      title: json['title'] as String? ?? 'Unknown Cake',
      description: json['desc'] as String? ?? 'No description available',
      image: json['image'] as String? ?? '',
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'title': title,
      'desc': description,
      'image': image,
    };
  }

  @override
  List<Object?> get props => [title, description, image];
}
