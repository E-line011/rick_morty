import 'package:equatable/equatable.dart';

abstract class CharactersEvent extends Equatable {
  const CharactersEvent();

  @override
  List<Object?> get props => [];
}

class LoadCharactersEvent extends CharactersEvent {
  const LoadCharactersEvent({this.refresh = false});
  
  final bool refresh;

  @override
  List<Object?> get props => [refresh];
}

class RefreshCharactersEvent extends CharactersEvent {
  const RefreshCharactersEvent();
}

