// app/navigation/edit_bar/edit_bar_cubit.dart
import 'package:casttime/app/navigation/handler/edit_bar_handler.dart';
import 'package:flutter/foundation.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:injectable/injectable.dart';

@lazySingleton
class EditBarCubit extends Cubit<Map<String, EditBarHandler>> {
  EditBarCubit() : super(const {});

  void register(EditBarHandler handler) {
    /*assert(() {
      debugPrint(
        'editbar REGISTER ${handler.ownerId} '
        '#${identityHashCode(handler)}',
      );
      return true;
    }());*/
    emit({...state, handler.ownerId: handler});
  }

  void unregister(EditBarHandler handler) {
    final mine = identical(state[handler.ownerId], handler);
    /*assert(() {
      debugPrint(
        'editbar UNREGISTER ${handler.ownerId} '
        '#${identityHashCode(handler)} mine=$mine',
      );
      return true;
    }());*/
    if (!mine) return;
    emit({...state}..remove(handler.ownerId));
  }
}
