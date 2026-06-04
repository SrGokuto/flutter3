import 'package:flutter/material.dart';

void main() {
  runApp(LaQueTeCuento());
}

class LaQueTeCuento extends StatelessWidget {
  const LaQueTeCuento({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(debugShowCheckedModeBanner: false, home: InicioScreen());
  }
}

class InicioScreen extends StatelessWidget {
  const InicioScreen({super.key});

  void abrirPantalla(BuildContext context, Widget pantalla) {
    Navigator.push(context, MaterialPageRoute(builder: (context) => pantalla));
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text('Menú principal'),
        backgroundColor: Colors.indigo,
        foregroundColor: Colors.white,
      ),
      body: Padding(
        padding: const EdgeInsets.all(8.0),
        child: Column(
          children: [
            Icon(Icons.apps, size: 90, color: Colors.indigo),
            SizedBox(height: 15),
            Text(
              "Aplicación de inicio",
              style: TextStyle(fontSize: 26, fontWeight: FontWeight.bold),
            ),
            SizedBox(height: 10),
            Text(
              "Selecciona una opción para continuar",
              style: TextStyle(fontSize: 16),
            ),
            Card(
              child: ListTile(
                leading: Icon(Icons.book, color: Colors.blue),
                title: Text("Perfil"),
                subtitle: Text("Ver información del usuario"),
                trailing: Icon(Icons.arrow_forward_ios, color: Colors.indigo),
                onTap: () {
                  abrirPantalla(context, PerfilScreen());
                },
              ),
            ),
            Card(
              child: ListTile(
                leading: Icon(Icons.school, color: Colors.blue),
                title: Text("Cursos"),
                subtitle: Text("Consultar cursos disponibles"),
                trailing: Icon(Icons.arrow_forward_ios, color: Colors.indigo),
                onTap: () {
                  abrirPantalla(context, CursosScreen());
                },
              ),
            ),
            Card(
              child: ListTile(
                leading: Icon(Icons.info_outline_rounded, color: Colors.blue),
                title: Text("Info"),
                subtitle: Text("Conocer detalles de la app"),
                trailing: Icon(Icons.arrow_forward_ios, color: Colors.indigo),
                onTap: () {
                  abrirPantalla(context, InfoScreen());
                },
              ),
            ),
            Card(
              child: ListTile(
                leading: Icon(Icons.info_outline_rounded, color: Colors.blue),
                title: Text("Test"),
                subtitle: Text("Test Widget"),
                trailing: Icon(Icons.arrow_forward_ios, color: Colors.indigo),
                onTap: () {
                  abrirPantalla(context, TestWidget());
                },
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class TestWidget extends StatelessWidget {
  const TestWidget({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text('Pantalla de prueba'),
        backgroundColor: Colors.indigo,
        foregroundColor: Colors.white,
      ),
      body: Center(
        child: Text(
          "¡Bienvenido a la pantalla de prueba!",
          style: TextStyle(fontSize: 24),
        ),
      ),
    );
  }
}

class PerfilScreen extends StatelessWidget {
  const PerfilScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text('Perfil del usuario'),
        backgroundColor: Colors.blue,
        foregroundColor: Colors.white,
      ),
      body: Center(
        child: Card(
          elevation: 5,
          margin: EdgeInsets.all(10),
          child: Padding(
            padding: const EdgeInsets.all(8.0),
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                Icon(Icons.person, size: 90, color: Colors.blue),
                SizedBox(height: 15),
                Text(
                  "Perro Sanchez",
                  style: TextStyle(fontSize: 26, fontWeight: FontWeight.bold),
                ),
                SizedBox(height: 15),
                Text("Presidente de España"),
                SizedBox(height: 15),
                ElevatedButton(
                  onPressed: () {
                    Navigator.pop(context);
                  },
                  child: Text("Regresar"),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}

class CursosScreen extends StatelessWidget {
  const CursosScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final List<String> cursos = [
      "Curso de Flutter",
      "Curso de React",
      "Curso de Angular",
      "Curso de Vue.js",
      "Curso de Python",
      "Curso de Linux",
      "Curso de Docker",
    ];
    return Scaffold(
      appBar: AppBar(
        title: Text('Cursos disponibles'),
        backgroundColor: Colors.green,
        foregroundColor: Colors.white,
      ),
      body: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          ListView.builder(
            shrinkWrap: true,
            physics: NeverScrollableScrollPhysics(),
            padding: const EdgeInsets.all(15),
            itemCount: cursos.length,
            itemBuilder: (context, index) {
              return Card(
                child: ListTile(
                  leading: Icon(Icons.book, color: Colors.green),
                  title: Text(cursos[index]),
                  subtitle: Text("Curso disponible para inscripción"),
                  onTap: () {
                    ScaffoldMessenger.of(context).showSnackBar(
                      SnackBar(content: Text("Seleccionaste ${cursos[index]}")),
                    );
                  },
                ),
              );
            },
          ),
          ElevatedButton(
            onPressed: () {
              Navigator.pop(context);
            },
            child: Text("Regresar"),
          ),
        ],
      ),
    );
  }
}

class InfoScreen extends StatelessWidget {
  const InfoScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text('Información de la app'),
        backgroundColor: Colors.orange,
        foregroundColor: Colors.white,
      ),
      body: Center(
        child: Padding(
          padding: const EdgeInsets.all(8.0),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              Icon(Icons.info_outline, size: 90, color: Colors.orange),
              SizedBox(height: 15),
              Text(
                "Esta es una aplicación que permite la navegación básica en flutter con Navigator.pop y Navigator.push",
                style: TextStyle(fontSize: 20),
                textAlign: TextAlign.center,
              ),
              SizedBox(height: 15),
              Text(
                "Versión 1.0.0\nDesarrollada por Jeonardo Perche\n2026",
                textAlign: TextAlign.center,
              ),
              SizedBox(height: 15),
              ElevatedButton(
                onPressed: () {
                  Navigator.pop(context);
                },
                child: Text("Regresar"),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
