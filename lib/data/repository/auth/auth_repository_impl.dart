import 'package:dartz/dartz.dart';
import 'package:musicapp/data/models/auth/create_user_req.dart';
import 'package:musicapp/data/models/auth/signin_user_req.dart';
import 'package:musicapp/data/sources/auth/auth_firebase_service.dart';
import 'package:musicapp/domain/repository/auth/auth.dart';
import 'package:musicapp/service_locator.dart';

class AuthRepositoryImpl extends AuthRepository {
  @override
  Future<Either> signin(SigninUserReq signinUserReq) {
    return sl<AuthFirebaseService>().signin(signinUserReq);
  }

  @override
  Future<Either> signup(CreateUserReq createUserReq) async {
    return sl<AuthFirebaseService>().signup(createUserReq);
  }
}
