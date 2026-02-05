import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:proyecto_guia_4/core/cloudinary_service.dart';
import 'package:proyecto_guia_4/data/bloc/ambiente_bloc/ambiente_event.dart';
import 'package:proyecto_guia_4/data/models/repositories/elemento_repository.dart';
import 'package:proyecto_guia_4/logic/bloc/elemento_bloc/elemento_event.dart';
import 'package:proyecto_guia_4/logic/bloc/elemento_bloc/elemento_state.dart';

class ElementoBloc extends Bloc<ElementoEvent, ElementoState> {
  final ElementoRepository repository;
  final CloudinaryService cloudinary;
    
  ElementoBloc(this.repository,this.cloudinary) : super(ElementoInitial()) {
    on<LoadElementos>(_onLoadElementos);
    on<AddElemento>(_onAddElemento);
    on<UpdateElemento>(_onUpdateElemento);
    on<DeleteElemento>(_onDeleteElemento);
    //Con Foto.
    on<AddElementoConFoto>(_onAddElementoConFoto);
    on<UpdateElementoConFoto>(_onUpdateElementoConFoto);
  }

  Future<void> _onLoadElementos(
    LoadElementos event,
    Emitter<ElementoState> emit,
  ) async {
    emit(ElementoLoading());
    try{
      final elementos = await repository.getAll();
      emit(ElementoLoaded(elementos));
    } catch (e) {
      emit(ElementoError(e.toString()));
    }
  }

  Future<void> _onAddElemento(
  AddElemento event,
  Emitter<ElementoState> emit,
  )async {
    try {
      await repository.add(event.elemento);
      emit(const ElementoSuccess('Elemento agregado correctamente'));
      add(LoadElementos());
    } catch (e) {
      emit(ElementoError(e.toString()));
    }
  }

  Future<void> _on 

}
  