import 'package:flutter/material.dart';
import 'package:proyecto_guia_4/data/models/instructor_model.dart';
import 'package:proyecto_guia_4/presentation/screen/ambiente_screen.dart';

class HomeScreenDrawer extends StatefulWidget {
  const HomeScreenDrawer({super.key});

  @override
  State<HomeScreenDrawer> createState() => _HomeScreenDrawerState();
}

class _HomeScreenDrawerState extends State<HomeScreenDrawer> {
  int _currentIndex = 0;
  final List<Widget> _screens = [
    const AmbienteScreen(),
    const InstructorScreen(),
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Aplicacion Ambientes Sena')),
      drawer: Drawer(
        child: ListView(
          children: [
            const DrawerHeader(child: Text('Menu Principal')),
            ListTile(
              title: const Text('Ambientes de Formacion'),
              onTap: () {
                setState(() {
                  _currentIndex = 0;
                });
                Navigator.pop(context);
              },
            ),
            //ListTile(
              //title: const Text('Instructores'),
              //onTap: () {
                //setState(()  _currentIndex = 1;);
                //Navigator.pop(context);
              //},
            //),
          ],
        ),
      ),
      body: _screens[_currentIndex],
    );
  }
}
