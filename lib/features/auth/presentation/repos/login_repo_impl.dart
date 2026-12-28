
import 'package:task10/core/services/api_service.dart';
import 'package:task10/core/services/app_link.dart';
import 'package:task10/core/services/shared_preferences_service.dart';
import 'package:task10/features/auth/presentation/repos/login_repo.dart';

class LoginRepoImpl extends LoginRepo {
  @override
  Future<void> login(String username, String password) async {
   try{ final response = await ApiService.postData(
     AppLink.loginApi,
      body: {
        'username': username,
        'password': password,
      },
    );
    if (response != null && response is Map){
      final token = response['accessToken'];
      if (token != null){
   
        await SharedPreferencesService.saveTokenUser(token);
      }
    }
   }
   on Exception catch(e){
    throw Exception('An unexpected error occurred userName or password is wrong');
   }catch(e){
    throw Exception('An unexpected error occurred: $e');
   }
   
  }
}
