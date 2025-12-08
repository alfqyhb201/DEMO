import '../database/app_database.dart';

extension ClientExtensions on Client {
  bool get isAgent => category == 'وكيل';

  List<String> get shopPhoneNumbers => phone ?? [];
}
