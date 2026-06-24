import 'package:flutter_bloc/flutter_bloc.dart';
import '../../../domain/repositories/policy_repository.dart';
import '../../../domain/entities/legal_policy.dart';

// Events
abstract class PolicyEvent {}

class LoadPolicy extends PolicyEvent {
  final String lang;
  LoadPolicy(this.lang);
}

// States
abstract class PolicyState {}

class PolicyInitial extends PolicyState {}

class PolicyLoading extends PolicyState {}

class PolicyLoaded extends PolicyState {
  final LegalPolicy policy;
  PolicyLoaded(this.policy);
}

class PolicyError extends PolicyState {
  final String message;
  PolicyError(this.message);
}

class PolicyBloc extends Bloc<PolicyEvent, PolicyState> {
  final IPolicyRepository repository;

  PolicyBloc(this.repository) : super(PolicyInitial()) {
    on<LoadPolicy>((event, emit) async {
      emit(PolicyLoading());
      try {
        final policy = await repository.getPolicyByLang(event.lang);
        emit(PolicyLoaded(policy));
      } catch (e) {
        emit(PolicyError(e.toString()));
      }
    });
  }
}
