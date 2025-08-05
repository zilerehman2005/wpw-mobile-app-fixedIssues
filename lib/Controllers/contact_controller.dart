import 'package:wpw/Services/preference_service.dart';
import 'package:wpw/Services/user_service.dart';

import '../utils.dart';

class ContactController {
  UserService userService = UserService();
  PreferenceService preferenceService = PreferenceService();

  Future<bool> sendContact(String message) async {
    String token = await preferenceService.getData('string', 'token');
    Map<String, dynamic> locationData = await getUserLocationWithAddress();
    final user = await userService.getUser(token);
    final address = await preferenceService.getData('string', 'userLocation');
    String address_1 = locationData['address'];
    Map<String, dynamic> data = {
      'message': message,
      'phone': user['phone'] ?? 'No number',
      'email': user['email'],
      'address': address ?? address_1,
      'mobile_uid': user['mobile_uid'],
    };
    final response = await userService.sendContact(data, token);
    print('data: $data');

    if (response['success'] == true) {
      return true;
    }

    return false;
  }
}
