import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:proyecto_guia_4/data/models/repositories/ambiente_repository.dart';
import '../../bloc/ambiente_bloc/ambiente_event.dart';
import '../../bloc/ambiente_bloc/ambiente_state.dart';

class AmbienteBloc extends Bloc<AmbienteEvent, AmbienteState> {
  final AmbienteRepository repository;

  AmbienteBloc(this.repository) : super(AmbienteInitial()) {
    on<LoadAmbientes>(_onLoadAmbientes);
    on<AddAmbiente>(_onAddAmbiente);
    on<UpdateAmbiente>(_onUpdateAmbiente);
    on<DeleteAmbiente>(_onDeleteAmbiente);
  }

  Future<void> _onLoadAmbientes(
    LoadAmbientes event,
    Emitter<AmbienteState> emit,
  ) async {
    emit(AmbienteLoading());
    try {
      final ambientes = await repository.getALL();
      emit(AmbienteLoaded(ambientes));
    } catch (e) {
      emit(AmbienteError(e.toString()));
    }
  }

  Future<void> _onAddAmbiente(
    AddAmbiente event,
    Emitter<AmbienteState> emit,
  ) async {
    try {
      await repository.add(event.ambiente);
      add(LoadAmbientes());
    } catch (e) {
      emit(AmbienteError(e.toString()));
    }
  }

  Future<void> _onUpdateAmbiente(
    UpdateAmbiente event,
    Emitter<AmbienteState> emit,
  ) async {
    try {
      await repository.update(event.ambiente);
      add(LoadAmbientes());
    } catch (e) {
      emit(AmbienteError(e.toString()));
    }
  }

  Future<void> _onDeleteAmbiente(
    DeleteAmbiente event,
    Emitter<AmbienteState> emit,
  ) async {}
}
