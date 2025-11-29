import 'package:equatable/equatable.dart';

class FavoriteCoffeeModel extends Equatable {
  const FavoriteCoffeeModel({
    required this.imagePath,
    required this.sourceUrl,
    this.id,
  });

  factory FavoriteCoffeeModel.fromMap(Map<String, dynamic> map) {
    return FavoriteCoffeeModel(
      id: map['id'] as int?,
      imagePath: map['image_path'] as String,
      sourceUrl: map['source_url'] as String,
    );
  }

  final int? id;
  final String imagePath;
  final String sourceUrl;

  Map<String, Object?> toMap() {
    return {
      'id': id,
      'image_path': imagePath,
      'source_url': sourceUrl,
    };
  }

  @override
  List<Object?> get props => [id, imagePath, sourceUrl];
}
