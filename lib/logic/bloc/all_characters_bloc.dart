import 'package:bloc/bloc.dart';
import 'package:meta/meta.dart';

part 'all_characters_event.dart';
part 'all_characters_state.dart';

class AllCharactersBloc extends Bloc<AllCharactersEvent, AllCharactersState> {
  AllCharactersBloc() : super(AllCharactersInitial()) {
    on<AllCharactersEvent>((event, emit) {
      // TODO: implement event handler
    });
  }
}
