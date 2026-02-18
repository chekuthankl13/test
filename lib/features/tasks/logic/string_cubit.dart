import 'package:flutter_bloc/flutter_bloc.dart';

class StatusCubit extends Cubit<String> {
  StatusCubit() : super("");

 void update(String val) => emit(val);
}


class PriorCubit extends Cubit<String> {
  PriorCubit() : super("");

  void update(String val) => emit(val);
}
