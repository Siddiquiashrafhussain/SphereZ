import 'package:supabase_flutter/supabase_flutter.dart';
import 'package:flutter/services.dart';
import 'package:get/get.dart';
import '../../features/authentication/controllers/model/user_model.dart';
import '../../util/exceptions/format_exceptions.dart';
import '../../util/exceptions/platform_exceptions.dart';

/// Repository class for user_related operations
class UserRepository extends GetxController {
  static UserRepository get instance => Get.find();

  final _supabase = Supabase.instance.client;


/// Function to save user data to Supabase.
  Future<void> saveUserRecord( UserModel user) async {

    try{
      await _supabase.from("users").insert(user.toJson());
    } on PostgrestException catch(e) {
      throw e.message;
    } on FormatException catch (_) {
      throw const TFormatException();
    }  on PlatformException catch (e) {
      throw TPlatformException(e.code).message;
    } catch (e) {
      throw 'Something went wrong. Please try again';
    }
  }
}
