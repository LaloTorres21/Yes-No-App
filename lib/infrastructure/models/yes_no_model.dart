import 'package:yes_no_app/domain/entities/messages.dart';

class YesNoModel {

  YesNoModel({
    required this.answer,
    required this.forced,
    required this.image,
  });

  final String answer;
  final bool forced;
  final String image;

  // El factory constructor es un constructor que retorna una instancia de la clase.
  factory YesNoModel.fromJsonMap(Map<String, dynamic> json) => YesNoModel(
    answer: json['answer'],
    forced: json['forced'],
    image: json['image'],
  );

  // No se ocupa pero se deja como referencia.
  Map<String, dynamic> toJson() => {
    'answer': answer,
    'forced': forced,
    'image': image,
  }; 

  Message toMessageEntity() => Message (
    text: answer == 'yes' ? 'Si' : 'No',
    fromWho: FromWho.hers,
    imageUrl: image
  );
}