import 'package:equatable/equatable.dart';
import '../domain_cake.dart';

enum CakeStatus { initial, loading, success, failure }

class CakeState extends Equatable {
  const CakeState({
    this.status = CakeStatus.initial,
    this.cakes = const <Cake>[],
  });

  final CakeStatus status;
  final List<Cake> cakes;

  CakeState copyWith({
    CakeStatus? status,
    List<Cake>? cakes,
  }) {
    return CakeState(
      status: status ?? this.status,
      cakes: cakes ?? this.cakes,
    );
  }

  @override
  List<Object?> get props => [status, cakes];
}
