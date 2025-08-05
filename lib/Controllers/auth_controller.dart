import 'package:flutter/material.dart';
import 'package:wpw/Services/preference_service.dart';
import 'package:wpw/Services/user_service.dart';

class AuthController {
  PreferenceService preferenceService = PreferenceService();
  UserService userService = UserService();

  Future<bool> checkIfUserIsConnected() async {
    String? token = await preferenceService.getData('string', 'token');
    if (token != null) {
      return true;
    }

    return false;
  }

  Future<Map<String, dynamic>> login(String username, String password) async {
    Map<String, dynamic> result =
        await userService.userLogin(username, password);
    if (result['success'] == true) {
      await preferenceService.saveData('string', 'token', result['token']);
      await preferenceService.saveData('string', 'password', password);
      await preferenceService.saveData('int', 'social', 0);
    }

    return result;
  }

  Future<Map<String, dynamic>> sendResetPasswordLink(String email) async {
    Map<String, dynamic> result = await userService.sendResetPassword(email);
    return result;
  }

  Future<dynamic> getUser() async {
    String token = await preferenceService.getData('string', 'token');

    final result = await userService.getUser(token);
    if (result != null) {
      await preferenceService.saveData(
          'string', 'mobile_uid', result['mobile_uid'] ?? '');
      await preferenceService.saveData('string', 'email', result['email']);
      return result;
    } else {
      String? mobileUid =
          await preferenceService.getData('string', 'mobile_uid');
      if (mobileUid != null) {
        final newToken = await userService.getToken({'mobile_uid': mobileUid});

        if (newToken['success'] == true) {
          final newResult = await userService.getUser(newToken['token']);
          if (newResult != null) {
            await preferenceService.saveData(
                'string', 'mobile_uid', result['mobile_uid'] ?? '');
            await preferenceService.saveData(
                'string', 'email', newResult['email']);
            await preferenceService.saveData(
                'string', 'token', newResult['token']);
            return newResult;
          } else {
            return null;
          }
        } else {
          return null;
        }
      } else {
        return null;
      }
    }
  }

//ToDo if we send active true then user create(normal and social) else 500 received

  Future<void> register(
    Map<String, dynamic> data,
    BuildContext context,
    bool social,
    VoidCallback setLoadingFalse,
  ) async {
    final response = await userService.registerUser(data);
    if (response['success'] == false) {
      if (social) {
        final token = await userService.getToken({
          'mobile_uid': data['mobile_uid'],
        });
        if (token['success'] == false) {
          ScaffoldMessenger.of(context).showSnackBar(
            const SnackBar(
                backgroundColor: Colors.red,
                content: Text(
                  'An error as occured, please try again later',
                  textAlign: TextAlign.center,
                )),
          );
          setLoadingFalse(); // 👈 Here
          return;
        } else {
          preferenceService.saveData('string', 'token', token['token']);
          preferenceService.saveData('int', 'social', data['social']);
          preferenceService.saveData('string', 'email', data['email']);
          preferenceService.saveData(
              'string', 'mobile_uid', data['mobile_uid']);
          Navigator.of(context)
              .pushNamedAndRemoveUntil('/home', (route) => false);
          setLoadingFalse(); // 👈 Here
          return;
        }
      } else {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(
              backgroundColor: Colors.red,
              content: Text(
                response['errors']['email'][0],
                textAlign: TextAlign.center,
              )),
        );
        setLoadingFalse(); // 👈 Here
        return;
      }
    } else {
      preferenceService.saveData('int', 'social', data['social']);
      preferenceService.saveData('string', 'email', data['email']);
      preferenceService.saveData('string', 'mobile_uid', data['mobile_uid']);
      preferenceService.saveData('string', 'token', response['token']);
      Navigator.of(context).pushNamedAndRemoveUntil('/home', (route) => false);
    }
  }

  Future<void> socialLogin(dynamic data, BuildContext context) async {
    final token = await userService.getToken({
      'mobile_uid': data['mobile_uid'],
    });
    print('token, $token');

    if (token['success'] == false) {
      register({
        'name': data['name'],
        'email': data['email'],
        'password': '',
        'signup_source': data['signup_source'],
        'id_lang': 1,
        'id_location': 1,
        'mobile_uid': data['mobile_uid'],
        'withToken': true,
        'social': true,
      }, context, false, () {});
    } else {
      preferenceService.saveData('int', 'social', data['social']);
      preferenceService.saveData('string', 'email', data['email']);
      preferenceService.saveData('string', 'mobile_uid', data['mobile_uid']);
      preferenceService.saveData('string', 'token', token['token']);
      Navigator.of(context).pushNamedAndRemoveUntil('/home', (route) => false);
    }
  }

  Future<Map<String, dynamic>> updateUser(
      Map<String, dynamic> data, int userId) async {
    String token = await preferenceService.getData('string', 'token');
    return await userService.updateUser(data, userId, token);
  }

  Future<Map<String, dynamic>> updateUserSettings(
      Map<String, bool> data) async {
    String token = await preferenceService.getData('string', 'token');
    return await userService.updateUserSettings(data, token);
  }

  Future<void> deleteUser(BuildContext context) async {
    String token = await preferenceService.getData('string', 'token');
    final response = await userService.deleteUser(token);
    if (response['success'] == true) {
      await preferenceService.removeAllData();
      Navigator.of(context).pushNamedAndRemoveUntil('/login', (route) => false);
    }
  }
}
