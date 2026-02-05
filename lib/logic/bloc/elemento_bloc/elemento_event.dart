import 'package:equatable/equatable.dart';
import 'package:proyecto_guia_4/data/models/elemento_model.dart';

abstract class ElementoEvent extends Equatable {
  const ElementoEvent();

  @override
  List<Object> get props => [];
}

class LoadElementos extends ElementoEvent {
  const LoadElementos();
}

class AddElemento extends ElementoEvent {
  final ElementoModel elemento;
  const AddElemento(this.elemento);

  @override
  List<Object> get props => [elemento];
}

class UpdateElemento extends ElementoEvent {
  final ElementoModel elemento;
  const UpdateElemento(this.elemento);

  @override
  List<Object> get props => [elemento];
}

class DeleteElemento extends ElementoEvent {
  final ElementoModel elemento;
  const DeleteElemento(this.elemento);

  @override
  List<Object> get props => [elemento];
}

//ADIOCIONAR ELEMENTO CON IMAGEN
class AddElementoConFoto extends ElementoEvent {
  final ElementoModel elemento;
  final String? imagePath; //Ruta de la imagen local archio (image_Picker)
  const AddElementoConFoto({required this.elemento, this.imagePath});

  @override
  List<Object> get props => [elemento, ?imagePath];
}

class UpdateElementoConFoto extends ElementoEvent {
  final ElementoModel elemento;
  final String? imagePath; //Ruta de la imagen local archivo (Image_Picker)
  final bool removeFoto; //Indice si se debe eliminar la foto existente

  const UpdateElementoConFoto({
    required this.elemento,
    this.imagePath,
    this.removeFoto = false,
  });

  @override
  List<Object> get props => [elemento, ?imagePath, removeFoto];
}