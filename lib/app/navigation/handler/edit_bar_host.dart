import 'package:casttime/app/navigation/handler/edit_bar_handler.dart';
import 'package:casttime/app/presentation/cubit/edit_bar_cubit.dart';
import 'package:material_ui/material_ui.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

mixin EditBarHost<T extends StatefulWidget> on State<T> {
  String get editBarOwnerId;

  VoidCallback get onEditBarCancel;
  VoidCallback get onEditBarReset;
  VoidCallback get onEditBarSave;

  bool get canSave => true;
  bool get canReset => true;
  bool get isBusy => false;

  EditBarCubit? _editBarCubit;
  EditBarHandler? _published;

  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addPostFrameCallback((_) => publishEditBar());
  }

  @override
  void didChangeDependencies() {
    super.didChangeDependencies();
    _editBarCubit = context.read<EditBarCubit>();
  }

  void publishEditBar() {
    if (!mounted) {
      assert(() {
        debugPrint('editbar PUBLISH skipped (unmounted) $editBarOwnerId');
        return true;
      }());
      return;
    }
    final handler = EditBarHandler(
      ownerId: editBarOwnerId,
      onCancel: onEditBarCancel,
      onReset: onEditBarReset,
      onSave: onEditBarSave,
      canSave: canSave,
      canReset: canReset,
      isBusy: isBusy,
    );

    _published = handler;
    _editBarCubit?.register(handler);
  }

  @override
  void dispose() {
    final published = _published;
    if (published != null) {
      _editBarCubit?.unregister(published);
    }
    super.dispose();
  }
}
