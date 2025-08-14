import 'package:injectable/injectable.dart';
import 'package:sports_booking/configuration.dart';

@singleton
class FileManager {
  Configuration configuration;

  FileManager(this.configuration);

  String? getFile({String? name, required String prefix}) {
    if (name == null) {
      return null;
    }
    return "${configuration.getBaseUrl}$prefix/$name";
  }

  String? getApartment({String? name}) {
    return getFile(name: name, prefix: "apartment");
  }
}
