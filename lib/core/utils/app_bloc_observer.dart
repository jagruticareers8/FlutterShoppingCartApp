import 'package:flutter_bloc/flutter_bloc.dart';

class AppBlocObserver extends BlocObserver {

  @override
  void onCreate(BlocBase bloc) {
    super.onCreate(bloc);

    print("Created => ${bloc.runtimeType}");
  }

  @override
  void onEvent(Bloc bloc, Object? event) {
    super.onEvent(bloc, event);

    print("Event => $event");
  }

  @override
  void onChange(BlocBase bloc, Change change) {
    super.onChange(bloc, change);

    print("Change => $change");
  }

  @override
  void onError(
      BlocBase bloc,
      Object error,
      StackTrace stackTrace,
      ) {
    print(error);

    super.onError(
      bloc,
      error,
      stackTrace,
    );
  }
}