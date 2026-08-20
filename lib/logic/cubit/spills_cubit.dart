import 'package:bloc/bloc.dart';
import 'package:meta/meta.dart';

part 'spills_state.dart';

class SpillsCubit extends Cubit<SpillsState> {
  SpillsCubit() : super(SpillsInitial());
}
