import 'package:get_it/get_it.dart';
import 'package:musicapp/data/repository/auth/auth_repository_impl.dart';
import 'package:musicapp/data/sources/auth/auth_firebase_service.dart';
import 'package:musicapp/domain/repository/auth/auth.dart';
import 'package:musicapp/domain/usecases/auth/signin.dart';
import 'package:musicapp/domain/usecases/auth/signup.dart';

final sl = GetIt.instance;

Future<void> initializeDependencies() async {
  sl.registerSingleton<AuthFirebaseService>(AuthFirebaseServiceimpl());
  sl.registerSingleton<AuthRepository>(AuthRepositoryImpl());
  sl.registerSingleton<SignUpUseCase>(SignUpUseCase());
  sl.registerSingleton<SignInUseCase>(SignInUseCase());
}
