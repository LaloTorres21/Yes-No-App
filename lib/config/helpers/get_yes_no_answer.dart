import 'package:dio/dio.dart';
import 'package:yes_no_app/domain/entities/messages.dart';
import 'package:yes_no_app/infrastructure/models/yes_no_model.dart';

class GetYesNoAnswer{
  final _dio = Dio();

  Future<Message> getAnswer() async{
    final response = await _dio.get('https://yesno.wtf/api');

    // Llamar a la clase de modelo.
    // Mapear la respuesta a la clase de modelo.
    final YesNoModel yesNoModel = YesNoModel.fromJsonMap(response.data);

    return yesNoModel.toMessageEntity();
  }
}