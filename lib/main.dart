import 'package:flutter/material.dart';
import 'package:firebase_core/firebase_core.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:proyecto_guia_4/core/cloudinary_service.dart';
import 'package:proyecto_guia_4/data/bloc/ambiente_bloc/ambiente_bloc.dart';
import 'package:proyecto_guia_4/data/bloc/ambiente_bloc/ambiente_event.dart';
import 'package:proyecto_guia_4/data/models/repositories/ambiente_repository.dart';
import 'package:proyecto_guia_4/data/models/repositories/elemento_repository.dart';
import 'package:proyecto_guia_4/data/models/repositories/instructor_repository.dart';
import 'package:proyecto_guia_4/presentation/screen/ambiente_screen.dart';
//import 'presentation/screen/ambiente_screen.dart';

import 'firebase_options.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();
  await Firebase.initializeApp(options: DefaultFirebaseOptions.currentPlatform);
  runApp(MainApp());
}

class MainApp extends StatelessWidget {
  MainApp({super.key});
  final CloudinaryService cloudinary = CloudinaryService(cloudName: 'dyveaqqrf', uploadPreset: 'ambientesena',);
  final AmbienteRepository ambienteRepository = AmbienteRepository();
  final InstructorRepository instructorRepository = InstructorRepository();
  final ElementoRepository elementoRepository = ElementoRepository();

  @override
  Widget build(BuildContext context) {
    return MultiBlocProvider(
      providers: [
        BlocProvider<AmbienteBloc>(
          create: (context) =>
              AmbienteBloc(ambienteRepository)..add(LoadAmbientes()),
        ),
        BlocProvider(
          create: (context) =>
              InstructorBloc(instructorRepository)..ad(LoadInstructores()),
        ),

      ],
      child: MaterialApp(
        debugShowCheckedModeBanner: false,
        title: 'Ambientes Sena',
        theme: ThemeData(primarySwatch: Colors.cyan),
        home: const AmbienteScreen(),
      ),
    ); //MultiBlocProvider
  }
}