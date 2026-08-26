import 'package:get/get.dart';
import 'package:wkb/Models/user_model.dart';
import 'package:wkb/data/repository/user_repo.dart';

import '../Models/response_model.dart';

class UserController extends GetxController implements GetxService {
  final UserRepo userRepo;

  UserController({
    required this.userRepo
  });

  bool _isLoading = false;
  late UserModel _userModel;

  bool get isLoading => _isLoading;
  UserModel get userModel => _userModel;

  Future<ResponseModel> getUserInfo() async{

    Response response = await userRepo.getUserInfo();
    late ResponseModel responseModel;
    print("test"+ response.body.toString());
    if(response.statusCode==200){
      _userModel = UserModel.fromJson(response.body);
      _isLoading = true;
      //print(_userModel);
      responseModel = ResponseModel(true, "successfully");
    }else{
      print("Did not get");
      responseModel = ResponseModel(false, response.statusText!);
    }

    update();
    return responseModel;
  }

}