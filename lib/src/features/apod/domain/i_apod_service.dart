import 'package:myapp/src/features/apod/domain/apod.dart';

abstract class IApodService {
  Future<Apod> getApod({String? date});
}
