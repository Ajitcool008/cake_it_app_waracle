import 'package:equatable/equatable.dart';

abstract class CakeEvent extends Equatable {
  @override
  List<Object?> get props => [];
}

class CakeFetched extends CakeEvent {
  final bool isRefresh;
  CakeFetched({this.isRefresh = false});
  
  @override
  List<Object?> get props => [isRefresh];
}
