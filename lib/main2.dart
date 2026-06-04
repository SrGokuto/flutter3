import 'package:flutter/material.dart';

void main() {
  runApp(EjerciciosFlutter());
}

class EjerciciosFlutter extends StatelessWidget {
  const EjerciciosFlutter({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      home: MenuPrincipalScreen(),
    );
  }
}

class MenuPrincipalScreen extends StatelessWidget {
  const MenuPrincipalScreen({super.key});

  void abrirPantalla(BuildContext context, Widget pantalla) {
    Navigator.push(context, MaterialPageRoute(builder: (context) => pantalla));
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text('Ejercicios Flutter'),
        backgroundColor: Colors.indigo,
        foregroundColor: Colors.white,
      ),
      body: Padding(
        padding: const EdgeInsets.all(8.0),
        child: ListView(
          children: [
            Icon(Icons.school, size: 90, color: Colors.indigo),
            SizedBox(height: 15),
            Text(
              "Guía de Ejercicios",
              style: TextStyle(fontSize: 26, fontWeight: FontWeight.bold),
              textAlign: TextAlign.center,
            ),
            SizedBox(height: 10),
            Text(
              "Selecciona un ejercicio",
              style: TextStyle(fontSize: 16),
              textAlign: TextAlign.center,
            ),
            SizedBox(height: 15),
            Card(
              child: ListTile(
                leading: Icon(Icons.library_books, color: Colors.purple),
                title: Text("Biblioteca Personal"),
                subtitle: Text("Ejercicio 1"),
                trailing: Icon(Icons.arrow_forward_ios, color: Colors.indigo),
                onTap: () {
                  abrirPantalla(context, BibliotecaMainScreen());
                },
              ),
            ),
            Card(
              child: ListTile(
                leading: Icon(Icons.assignment, color: Colors.green),
                title: Text("Control de Asistencia"),
                subtitle: Text("Ejercicio 2"),
                trailing: Icon(Icons.arrow_forward_ios, color: Colors.indigo),
                onTap: () {
                  abrirPantalla(context, AsistenciaMainScreen());
                },
              ),
            ),
            Card(
              child: ListTile(
                leading: Icon(Icons.event, color: Colors.red),
                title: Text("Eventos Académicos"),
                subtitle: Text("Ejercicio 3"),
                trailing: Icon(Icons.arrow_forward_ios, color: Colors.indigo),
                onTap: () {
                  abrirPantalla(context, EventosMainScreen());
                },
              ),
            ),
            Card(
              child: ListTile(
                leading: Icon(Icons.build, color: Colors.orange),
                title: Text("Inventario de Herramientas"),
                subtitle: Text("Ejercicio 4"),
                trailing: Icon(Icons.arrow_forward_ios, color: Colors.indigo),
                onTap: () {
                  abrirPantalla(context, InventarioMainScreen());
                },
              ),
            ),
            Card(
              child: ListTile(
                leading: Icon(Icons.favorite, color: Colors.pink),
                title: Text("Hábitos Saludables"),
                subtitle: Text("Ejercicio 5"),
                trailing: Icon(Icons.arrow_forward_ios, color: Colors.indigo),
                onTap: () {
                  abrirPantalla(context, HabitosMainScreen());
                },
              ),
            ),
            Card(
              child: ListTile(
                leading: Icon(Icons.assignment_turned_in, color: Colors.cyan),
                title: Text("Seguimiento de Proyectos"),
                subtitle: Text("Ejercicio 6"),
                trailing: Icon(Icons.arrow_forward_ios, color: Colors.indigo),
                onTap: () {
                  abrirPantalla(context, ProyectosMainScreen());
                },
              ),
            ),
          ],
        ),
      ),
    );
  }
}

// ============ EJERCICIO 1: BIBLIOTECA PERSONAL ============

class BibliotecaMainScreen extends StatelessWidget {
  const BibliotecaMainScreen({super.key});

  void abrirPantalla(BuildContext context, Widget pantalla) {
    Navigator.push(context, MaterialPageRoute(builder: (context) => pantalla));
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text('Biblioteca Personal'),
        backgroundColor: Colors.purple,
        foregroundColor: Colors.white,
      ),
      body: Padding(
        padding: const EdgeInsets.all(15),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Icon(Icons.library_books, size: 90, color: Colors.purple),
            SizedBox(height: 15),
            Text(
              "Gestión de Biblioteca",
              style: TextStyle(fontSize: 24, fontWeight: FontWeight.bold),
            ),
            SizedBox(height: 30),
            ElevatedButton.icon(
              onPressed: () {
                abrirPantalla(context, BibliotecaListaScreen());
              },
              icon: Icon(Icons.list),
              label: Text("Ver Libros"),
              style: ElevatedButton.styleFrom(
                backgroundColor: Colors.purple,
                foregroundColor: Colors.white,
                padding: EdgeInsets.symmetric(horizontal: 30, vertical: 15),
              ),
            ),
            SizedBox(height: 15),
            ElevatedButton.icon(
              onPressed: () {
                abrirPantalla(context, BibliotecaFormularioScreen());
              },
              icon: Icon(Icons.add),
              label: Text("Registrar Libro"),
              style: ElevatedButton.styleFrom(
                backgroundColor: Colors.purple,
                foregroundColor: Colors.white,
                padding: EdgeInsets.symmetric(horizontal: 30, vertical: 15),
              ),
            ),
            SizedBox(height: 15),
            ElevatedButton.icon(
              onPressed: () {
                abrirPantalla(context, BibliotecaReglasScreen());
              },
              icon: Icon(Icons.info),
              label: Text("Normas de Préstamo"),
              style: ElevatedButton.styleFrom(
                backgroundColor: Colors.purple,
                foregroundColor: Colors.white,
                padding: EdgeInsets.symmetric(horizontal: 30, vertical: 15),
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class BibliotecaListaScreen extends StatelessWidget {
  const BibliotecaListaScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final List<Map<String, String>> libros = [
      {
        'titulo': 'El Quijote',
        'autor': 'Miguel de Cervantes',
        'categoria': 'Novela',
        'estado': 'disponible'
      },
      {
        'titulo': 'Cien años de soledad',
        'autor': 'Gabriel García Márquez',
        'categoria': 'Realismo mágico',
        'estado': 'prestado'
      },
      {
        'titulo': '1984',
        'autor': 'George Orwell',
        'categoria': 'Distopía',
        'estado': 'disponible'
      },
      {
        'titulo': 'Orgullo y prejuicio',
        'autor': 'Jane Austen',
        'categoria': 'Romance',
        'estado': 'disponible'
      },
    ];

    return Scaffold(
      appBar: AppBar(
        title: Text('Lista de Libros'),
        backgroundColor: Colors.purple,
        foregroundColor: Colors.white,
      ),
      body: ListView.builder(
        padding: const EdgeInsets.all(10),
        itemCount: libros.length,
        itemBuilder: (context, index) {
          final libro = libros[index];
          final estaDisponible = libro['estado'] == 'disponible';
          return Card(
            elevation: 3,
            margin: EdgeInsets.symmetric(vertical: 8),
            child: ListTile(
              leading: Icon(
                estaDisponible ? Icons.check_circle : Icons.cancel,
                color: estaDisponible ? Colors.green : Colors.red,
              ),
              title: Text(
                libro['titulo']!,
                style: TextStyle(fontWeight: FontWeight.bold),
              ),
              subtitle: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text('Autor: ${libro['autor']}'),
                  Text('Categoría: ${libro['categoria']}'),
                  Text(
                    'Estado: ${libro['estado']}',
                    style: TextStyle(
                      color: estaDisponible ? Colors.green : Colors.red,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                ],
              ),
              isThreeLine: true,
            ),
          );
        },
      ),
    );
  }
}

class BibliotecaFormularioScreen extends StatefulWidget {
  const BibliotecaFormularioScreen({super.key});

  @override
  State<BibliotecaFormularioScreen> createState() =>
      _BibliotecaFormularioScreenState();
}

class _BibliotecaFormularioScreenState
    extends State<BibliotecaFormularioScreen> {
  final _formKey = GlobalKey<FormState>();
  final _tituloController = TextEditingController();
  final _autorController = TextEditingController();
  final _categoriaController = TextEditingController();
  final _anoController = TextEditingController();

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text('Registrar Libro'),
        backgroundColor: Colors.purple,
        foregroundColor: Colors.white,
      ),
      body: Padding(
        padding: const EdgeInsets.all(15),
        child: Form(
          key: _formKey,
          child: ListView(
            children: [
              TextFormField(
                controller: _tituloController,
                decoration: InputDecoration(
                  labelText: 'Título del libro',
                  hintText: 'Ingrese el título',
                  border: OutlineInputBorder(),
                  prefixIcon: Icon(Icons.title),
                ),
                validator: (value) {
                  if (value == null || value.isEmpty) {
                    return 'El título es obligatorio';
                  }
                  if (value.length < 3) {
                    return 'El título debe tener mínimo 3 caracteres';
                  }
                  return null;
                },
              ),
              SizedBox(height: 15),
              TextFormField(
                controller: _autorController,
                decoration: InputDecoration(
                  labelText: 'Autor',
                  hintText: 'Ingrese el autor',
                  border: OutlineInputBorder(),
                  prefixIcon: Icon(Icons.person),
                ),
                validator: (value) {
                  if (value == null || value.isEmpty) {
                    return 'El autor es obligatorio';
                  }
                  return null;
                },
              ),
              SizedBox(height: 15),
              TextFormField(
                controller: _categoriaController,
                decoration: InputDecoration(
                  labelText: 'Categoría',
                  hintText: 'Ingrese la categoría',
                  border: OutlineInputBorder(),
                  prefixIcon: Icon(Icons.category),
                ),
                validator: (value) {
                  if (value == null || value.isEmpty) {
                    return 'La categoría es obligatoria';
                  }
                  return null;
                },
              ),
              SizedBox(height: 15),
              TextFormField(
                controller: _anoController,
                decoration: InputDecoration(
                  labelText: 'Año de publicación',
                  hintText: 'Ej. 2023',
                  border: OutlineInputBorder(),
                  prefixIcon: Icon(Icons.calendar_today),
                ),
                keyboardType: TextInputType.number,
                validator: (value) {
                  if (value == null || value.isEmpty) {
                    return 'El año es obligatorio';
                  }
                  if (value.length != 4) {
                    return 'El año debe tener 4 dígitos';
                  }
                  return null;
                },
              ),
              SizedBox(height: 30),
              ElevatedButton.icon(
                onPressed: () {
                  if (_formKey.currentState!.validate()) {
                    ScaffoldMessenger.of(context).showSnackBar(
                      SnackBar(
                        content: Text(
                            'Libro "${_tituloController.text}" registrado exitosamente'),
                        backgroundColor: Colors.green,
                      ),
                    );
                  }
                },
                icon: Icon(Icons.save),
                label: Text('Registrar Libro'),
                style: ElevatedButton.styleFrom(
                  backgroundColor: Colors.purple,
                  foregroundColor: Colors.white,
                  padding: EdgeInsets.symmetric(vertical: 15),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  @override
  void dispose() {
    _tituloController.dispose();
    _autorController.dispose();
    _categoriaController.dispose();
    _anoController.dispose();
    super.dispose();
  }
}

class BibliotecaReglasScreen extends StatelessWidget {
  const BibliotecaReglasScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text('Normas de Préstamo'),
        backgroundColor: Colors.purple,
        foregroundColor: Colors.white,
      ),
      body: Padding(
        padding: const EdgeInsets.all(15),
        child: ListView(
          children: [
            Icon(Icons.description, size: 80, color: Colors.purple),
            SizedBox(height: 15),
            Text(
              'Normas de Préstamo',
              style: TextStyle(fontSize: 22, fontWeight: FontWeight.bold),
              textAlign: TextAlign.center,
            ),
            SizedBox(height: 20),
            _buildReglaTile('Duración', 'Los libros se prestan por máximo 2 semanas'),
            _buildReglaTile('Renovación', 'Puede renovarse si no hay reservas'),
            _buildReglaTile('Multa', 'Se cobran \$1000 por día de retraso'),
            _buildReglaTile('Cantidad',
                'Máximo 3 libros por usuario simultáneamente'),
            _buildReglaTile('Estado', 'El libro debe estar en buen estado'),
            _buildReglaTile('Reserva',
                'Puede reservar libros prestados con 3 días de anticipación'),
          ],
        ),
      ),
    );
  }

  Widget _buildReglaTile(String titulo, String descripcion) {
    return Card(
      margin: EdgeInsets.symmetric(vertical: 8),
      child: Padding(
        padding: const EdgeInsets.all(12),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              titulo,
              style: TextStyle(fontWeight: FontWeight.bold, fontSize: 16),
            ),
            SizedBox(height: 8),
            Text(descripcion),
          ],
        ),
      ),
    );
  }
}

// ============ EJERCICIO 2: CONTROL DE ASISTENCIA ============

class AsistenciaMainScreen extends StatelessWidget {
  const AsistenciaMainScreen({super.key});

  void abrirPantalla(BuildContext context, Widget pantalla) {
    Navigator.push(context, MaterialPageRoute(builder: (context) => pantalla));
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text('Control de Asistencia'),
        backgroundColor: Colors.green,
        foregroundColor: Colors.white,
      ),
      body: Padding(
        padding: const EdgeInsets.all(15),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Icon(Icons.assignment, size: 90, color: Colors.green),
            SizedBox(height: 15),
            Text(
              "Gestión de Asistencia",
              style: TextStyle(fontSize: 24, fontWeight: FontWeight.bold),
            ),
            SizedBox(height: 30),
            ElevatedButton.icon(
              onPressed: () {
                abrirPantalla(context, AsistenciaListaScreen());
              },
              icon: Icon(Icons.list),
              label: Text("Ver Aprendices"),
              style: ElevatedButton.styleFrom(
                backgroundColor: Colors.green,
                foregroundColor: Colors.white,
                padding: EdgeInsets.symmetric(horizontal: 30, vertical: 15),
              ),
            ),
            SizedBox(height: 15),
            ElevatedButton.icon(
              onPressed: () {
                abrirPantalla(context, AsistenciaFormularioScreen());
              },
              icon: Icon(Icons.add),
              label: Text("Reportar Novedad"),
              style: ElevatedButton.styleFrom(
                backgroundColor: Colors.green,
                foregroundColor: Colors.white,
                padding: EdgeInsets.symmetric(horizontal: 30, vertical: 15),
              ),
            ),
            SizedBox(height: 15),
            ElevatedButton.icon(
              onPressed: () {
                abrirPantalla(context, AsistenciaResumenScreen());
              },
              icon: Icon(Icons.pie_chart),
              label: Text("Resumen Visual"),
              style: ElevatedButton.styleFrom(
                backgroundColor: Colors.green,
                foregroundColor: Colors.white,
                padding: EdgeInsets.symmetric(horizontal: 30, vertical: 15),
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class AsistenciaListaScreen extends StatelessWidget {
  const AsistenciaListaScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final List<Map<String, String>> aprendices = [
      {'nombre': 'Juan Pérez', 'ficha': 'FIC001', 'estado': 'asistió'},
      {'nombre': 'María García', 'ficha': 'FIC001', 'estado': 'llegó tarde'},
      {'nombre': 'Carlos López', 'ficha': 'FIC002', 'estado': 'no asistió'},
      {'nombre': 'Ana Martínez', 'ficha': 'FIC001', 'estado': 'asistió'},
      {'nombre': 'Pedro Ruiz', 'ficha': 'FIC002', 'estado': 'asistió'},
    ];

    return Scaffold(
      appBar: AppBar(
        title: Text('Listado de Aprendices'),
        backgroundColor: Colors.green,
        foregroundColor: Colors.white,
      ),
      body: ListView.builder(
        padding: const EdgeInsets.all(10),
        itemCount: aprendices.length,
        itemBuilder: (context, index) {
          final aprendiz = aprendices[index];
          Color colorEstado = Colors.green;
          IconData iconoEstado = Icons.check_circle;

          if (aprendiz['estado'] == 'llegó tarde') {
            colorEstado = Colors.orange;
            iconoEstado = Icons.schedule;
          } else if (aprendiz['estado'] == 'no asistió') {
            colorEstado = Colors.red;
            iconoEstado = Icons.cancel;
          }

          return Card(
            elevation: 3,
            margin: EdgeInsets.symmetric(vertical: 8),
            child: ListTile(
              leading: Icon(iconoEstado, color: colorEstado, size: 30),
              title: Text(
                aprendiz['nombre']!,
                style: TextStyle(fontWeight: FontWeight.bold),
              ),
              subtitle: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text('Ficha: ${aprendiz['ficha']}'),
                  Text(
                    'Estado: ${aprendiz['estado']}',
                    style: TextStyle(color: colorEstado, fontWeight: FontWeight.bold),
                  ),
                ],
              ),
              isThreeLine: true,
            ),
          );
        },
      ),
    );
  }
}

class AsistenciaFormularioScreen extends StatefulWidget {
  const AsistenciaFormularioScreen({super.key});

  @override
  State<AsistenciaFormularioScreen> createState() =>
      _AsistenciaFormularioScreenState();
}

class _AsistenciaFormularioScreenState
    extends State<AsistenciaFormularioScreen> {
  final _formKey = GlobalKey<FormState>();
  final _nombreController = TextEditingController();
  final _fechaController = TextEditingController();
  final _motivoController = TextEditingController();
  final _instructorController = TextEditingController();

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text('Reportar Novedad'),
        backgroundColor: Colors.green,
        foregroundColor: Colors.white,
      ),
      body: Padding(
        padding: const EdgeInsets.all(15),
        child: Form(
          key: _formKey,
          child: ListView(
            children: [
              TextFormField(
                controller: _nombreController,
                decoration: InputDecoration(
                  labelText: 'Nombre del aprendiz',
                  hintText: 'Ingrese el nombre',
                  border: OutlineInputBorder(),
                  prefixIcon: Icon(Icons.person),
                ),
                validator: (value) {
                  if (value == null || value.isEmpty) {
                    return 'El nombre es obligatorio';
                  }
                  return null;
                },
              ),
              SizedBox(height: 15),
              TextFormField(
                controller: _fechaController,
                decoration: InputDecoration(
                  labelText: 'Fecha',
                  hintText: 'DD/MM/YYYY',
                  border: OutlineInputBorder(),
                  prefixIcon: Icon(Icons.calendar_today),
                ),
                validator: (value) {
                  if (value == null || value.isEmpty) {
                    return 'La fecha es obligatoria';
                  }
                  return null;
                },
              ),
              SizedBox(height: 15),
              TextFormField(
                controller: _motivoController,
                decoration: InputDecoration(
                  labelText: 'Motivo de la novedad',
                  hintText: 'Ingrese el motivo',
                  border: OutlineInputBorder(),
                  prefixIcon: Icon(Icons.note),
                ),
                maxLines: 3,
                validator: (value) {
                  if (value == null || value.isEmpty) {
                    return 'El motivo es obligatorio';
                  }
                  if (value.length < 10) {
                    return 'El motivo debe tener mínimo 10 caracteres';
                  }
                  return null;
                },
              ),
              SizedBox(height: 15),
              TextFormField(
                controller: _instructorController,
                decoration: InputDecoration(
                  labelText: 'Instructor que reporta',
                  hintText: 'Ingrese el nombre',
                  border: OutlineInputBorder(),
                  prefixIcon: Icon(Icons.supervised_user_circle),
                ),
                validator: (value) {
                  if (value == null || value.isEmpty) {
                    return 'El instructor es obligatorio';
                  }
                  return null;
                },
              ),
              SizedBox(height: 30),
              ElevatedButton.icon(
                onPressed: () {
                  if (_formKey.currentState!.validate()) {
                    ScaffoldMessenger.of(context).showSnackBar(
                      SnackBar(
                        content: Text('Novedad de ${_nombreController.text} reportada'),
                        backgroundColor: Colors.green,
                      ),
                    );
                  }
                },
                icon: Icon(Icons.save),
                label: Text('Reportar Novedad'),
                style: ElevatedButton.styleFrom(
                  backgroundColor: Colors.green,
                  foregroundColor: Colors.white,
                  padding: EdgeInsets.symmetric(vertical: 15),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  @override
  void dispose() {
    _nombreController.dispose();
    _fechaController.dispose();
    _motivoController.dispose();
    _instructorController.dispose();
    super.dispose();
  }
}

class AsistenciaResumenScreen extends StatelessWidget {
  const AsistenciaResumenScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text('Resumen Visual'),
        backgroundColor: Colors.green,
        foregroundColor: Colors.white,
      ),
      body: Padding(
        padding: const EdgeInsets.all(15),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Icon(Icons.pie_chart, size: 80, color: Colors.green),
            SizedBox(height: 20),
            Text(
              'Resumen de Asistencia',
              style: TextStyle(fontSize: 22, fontWeight: FontWeight.bold),
              textAlign: TextAlign.center,
            ),
            SizedBox(height: 30),
            _buildResumenCard(
              'Asistieron',
              '4',
              Colors.green,
              Icons.check_circle,
            ),
            _buildResumenCard(
              'Llegaron Tarde',
              '1',
              Colors.orange,
              Icons.schedule,
            ),
            _buildResumenCard(
              'No Asistieron',
              '2',
              Colors.red,
              Icons.cancel,
            ),
            SizedBox(height: 30),
            Text(
              'Total: 7 aprendices',
              style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
            ),
            Text(
              'Asistencia: 57.1%',
              style: TextStyle(
                fontSize: 16,
                color: Colors.green,
                fontWeight: FontWeight.bold,
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildResumenCard(
    String titulo,
    String cantidad,
    Color color,
    IconData icono,
  ) {
    return Card(
      color: color.withOpacity(0.1),
      margin: EdgeInsets.symmetric(vertical: 10),
      child: Padding(
        padding: const EdgeInsets.all(15),
        child: Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            Icon(icono, color: color, size: 40),
            Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  titulo,
                  style: TextStyle(fontWeight: FontWeight.bold, fontSize: 16),
                ),
                Text(
                  cantidad,
                  style: TextStyle(
                    fontSize: 24,
                    fontWeight: FontWeight.bold,
                    color: color,
                  ),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}

// ============ EJERCICIO 3: EVENTOS ACADÉMICOS ============

class EventosMainScreen extends StatelessWidget {
  const EventosMainScreen({super.key});

  void abrirPantalla(BuildContext context, Widget pantalla) {
    Navigator.push(context, MaterialPageRoute(builder: (context) => pantalla));
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text('Eventos Académicos'),
        backgroundColor: Colors.red,
        foregroundColor: Colors.white,
      ),
      body: Padding(
        padding: const EdgeInsets.all(15),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Icon(Icons.event, size: 90, color: Colors.red),
            SizedBox(height: 15),
            Text(
              "Gestión de Eventos",
              style: TextStyle(fontSize: 24, fontWeight: FontWeight.bold),
            ),
            SizedBox(height: 30),
            ElevatedButton.icon(
              onPressed: () {
                abrirPantalla(context, EventosListaScreen());
              },
              icon: Icon(Icons.list),
              label: Text("Lista de Eventos"),
              style: ElevatedButton.styleFrom(
                backgroundColor: Colors.red,
                foregroundColor: Colors.white,
                padding: EdgeInsets.symmetric(horizontal: 30, vertical: 15),
              ),
            ),
            SizedBox(height: 15),
            ElevatedButton.icon(
              onPressed: () {
                abrirPantalla(context, EventosDetalleScreen());
              },
              icon: Icon(Icons.info),
              label: Text("Ver Detalle"),
              style: ElevatedButton.styleFrom(
                backgroundColor: Colors.red,
                foregroundColor: Colors.white,
                padding: EdgeInsets.symmetric(horizontal: 30, vertical: 15),
              ),
            ),
            SizedBox(height: 15),
            ElevatedButton.icon(
              onPressed: () {
                abrirPantalla(context, EventosRegistroScreen());
              },
              icon: Icon(Icons.app_registration),
              label: Text("Registrarse"),
              style: ElevatedButton.styleFrom(
                backgroundColor: Colors.red,
                foregroundColor: Colors.white,
                padding: EdgeInsets.symmetric(horizontal: 30, vertical: 15),
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class EventosListaScreen extends StatelessWidget {
  const EventosListaScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final List<Map<String, String>> eventos = [
      {
        'nombre': 'Charla de Tecnología',
        'fecha': '15/06/2026',
        'lugar': 'Auditorio Principal',
        'duracion': '2 horas',
        'tipo': 'Conferencia'
      },
      {
        'nombre': 'Taller de Flutter',
        'fecha': '20/06/2026',
        'lugar': 'Sala 101',
        'duracion': '4 horas',
        'tipo': 'Taller'
      },
      {
        'nombre': 'Graduación 2026',
        'fecha': '25/06/2026',
        'lugar': 'Estadio',
        'duracion': '3 horas',
        'tipo': 'Ceremonia'
      },
    ];

    return Scaffold(
      appBar: AppBar(
        title: Text('Lista de Eventos'),
        backgroundColor: Colors.red,
        foregroundColor: Colors.white,
      ),
      body: ListView.builder(
        padding: const EdgeInsets.all(10),
        itemCount: eventos.length,
        itemBuilder: (context, index) {
          final evento = eventos[index];
          return Card(
            elevation: 3,
            margin: EdgeInsets.symmetric(vertical: 8),
            child: ListTile(
              leading: Icon(Icons.event, color: Colors.red),
              title: Text(
                evento['nombre']!,
                style: TextStyle(fontWeight: FontWeight.bold),
              ),
              subtitle: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text('Fecha: ${evento['fecha']}'),
                  Text('Lugar: ${evento['lugar']}'),
                  Text('Tipo: ${evento['tipo']}'),
                ],
              ),
              isThreeLine: true,
            ),
          );
        },
      ),
    );
  }
}

class EventosDetalleScreen extends StatelessWidget {
  const EventosDetalleScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text('Detalle del Evento'),
        backgroundColor: Colors.red,
        foregroundColor: Colors.white,
      ),
      body: Padding(
        padding: const EdgeInsets.all(15),
        child: Card(
          elevation: 5,
          child: Padding(
            padding: const EdgeInsets.all(15),
            child: Column(
              mainAxisSize: MainAxisSize.min,
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Icon(Icons.event, size: 80, color: Colors.red),
                SizedBox(height: 15),
                Text(
                  'Charla de Tecnología',
                  style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
                ),
                SizedBox(height: 15),
                _buildDetalleItem('Fecha', '15/06/2026'),
                _buildDetalleItem('Lugar', 'Auditorio Principal'),
                _buildDetalleItem('Duración', '2 horas'),
                _buildDetalleItem('Tipo', 'Conferencia'),
                _buildDetalleItem(
                  'Descripción',
                  'Evento de actualización sobre las últimas tendencias en tecnología y desarrollo de software.',
                ),
                _buildDetalleItem('Expositor', 'Ing. Juan Martínez'),
              ],
            ),
          ),
        ),
      ),
    );
  }

  Widget _buildDetalleItem(String titulo, String valor) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 8),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            titulo,
            style: TextStyle(fontWeight: FontWeight.bold, color: Colors.red),
          ),
          Text(valor),
          Divider(),
        ],
      ),
    );
  }
}

class EventosRegistroScreen extends StatefulWidget {
  const EventosRegistroScreen({super.key});

  @override
  State<EventosRegistroScreen> createState() => _EventosRegistroScreenState();
}

class _EventosRegistroScreenState extends State<EventosRegistroScreen> {
  final _formKey = GlobalKey<FormState>();
  final _nombreController = TextEditingController();
  final _correoController = TextEditingController();
  final _documentoController = TextEditingController();
  final _programaController = TextEditingController();

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text('Registrarse en Evento'),
        backgroundColor: Colors.red,
        foregroundColor: Colors.white,
      ),
      body: Padding(
        padding: const EdgeInsets.all(15),
        child: Form(
          key: _formKey,
          child: ListView(
            children: [
              TextFormField(
                controller: _nombreController,
                decoration: InputDecoration(
                  labelText: 'Nombre del participante',
                  hintText: 'Ingrese su nombre',
                  border: OutlineInputBorder(),
                  prefixIcon: Icon(Icons.person),
                ),
                validator: (value) {
                  if (value == null || value.isEmpty) {
                    return 'El nombre es obligatorio';
                  }
                  return null;
                },
              ),
              SizedBox(height: 15),
              TextFormField(
                controller: _correoController,
                decoration: InputDecoration(
                  labelText: 'Correo',
                  hintText: 'ejemplo@correo.com',
                  border: OutlineInputBorder(),
                  prefixIcon: Icon(Icons.email),
                ),
                validator: (value) {
                  if (value == null || value.isEmpty) {
                    return 'El correo es obligatorio';
                  }
                  if (!value.contains('@') || !value.contains('.')) {
                    return 'El correo debe contener @ y .';
                  }
                  return null;
                },
              ),
              SizedBox(height: 15),
              TextFormField(
                controller: _documentoController,
                decoration: InputDecoration(
                  labelText: 'Documento',
                  hintText: 'Ingrese su documento',
                  border: OutlineInputBorder(),
                  prefixIcon: Icon(Icons.credit_card),
                ),
                validator: (value) {
                  if (value == null || value.isEmpty) {
                    return 'El documento es obligatorio';
                  }
                  if (value.length < 6) {
                    return 'El documento debe tener mínimo 6 caracteres';
                  }
                  return null;
                },
              ),
              SizedBox(height: 15),
              TextFormField(
                controller: _programaController,
                decoration: InputDecoration(
                  labelText: 'Programa de formación',
                  hintText: 'Ingrese su programa',
                  border: OutlineInputBorder(),
                  prefixIcon: Icon(Icons.school),
                ),
                validator: (value) {
                  if (value == null || value.isEmpty) {
                    return 'El programa es obligatorio';
                  }
                  return null;
                },
              ),
              SizedBox(height: 30),
              ElevatedButton.icon(
                onPressed: () {
                  if (_formKey.currentState!.validate()) {
                    ScaffoldMessenger.of(context).showSnackBar(
                      SnackBar(
                        content: Text('¡${_nombreController.text} registrado exitosamente!'),
                        backgroundColor: Colors.green,
                      ),
                    );
                  }
                },
                icon: Icon(Icons.check),
                label: Text('Registrarse'),
                style: ElevatedButton.styleFrom(
                  backgroundColor: Colors.red,
                  foregroundColor: Colors.white,
                  padding: EdgeInsets.symmetric(vertical: 15),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  @override
  void dispose() {
    _nombreController.dispose();
    _correoController.dispose();
    _documentoController.dispose();
    _programaController.dispose();
    super.dispose();
  }
}

// ============ EJERCICIO 4: INVENTARIO DE HERRAMIENTAS ============

class InventarioMainScreen extends StatelessWidget {
  const InventarioMainScreen({super.key});

  void abrirPantalla(BuildContext context, Widget pantalla) {
    Navigator.push(context, MaterialPageRoute(builder: (context) => pantalla));
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text('Inventario de Herramientas'),
        backgroundColor: Colors.orange,
        foregroundColor: Colors.white,
      ),
      body: Padding(
        padding: const EdgeInsets.all(15),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Icon(Icons.build, size: 90, color: Colors.orange),
            SizedBox(height: 15),
            Text(
              "Gestión de Inventario",
              style: TextStyle(fontSize: 24, fontWeight: FontWeight.bold),
            ),
            SizedBox(height: 30),
            ElevatedButton.icon(
              onPressed: () {
                abrirPantalla(context, InventarioListaScreen());
              },
              icon: Icon(Icons.list),
              label: Text("Lista de Herramientas"),
              style: ElevatedButton.styleFrom(
                backgroundColor: Colors.orange,
                foregroundColor: Colors.white,
                padding: EdgeInsets.symmetric(horizontal: 25, vertical: 15),
              ),
            ),
            SizedBox(height: 15),
            ElevatedButton.icon(
              onPressed: () {
                abrirPantalla(context, InventarioFormularioScreen());
              },
              icon: Icon(Icons.add),
              label: Text("Reportar Herramienta"),
              style: ElevatedButton.styleFrom(
                backgroundColor: Colors.orange,
                foregroundColor: Colors.white,
                padding: EdgeInsets.symmetric(horizontal: 25, vertical: 15),
              ),
            ),
            SizedBox(height: 15),
            ElevatedButton.icon(
              onPressed: () {
                abrirPantalla(context, InventarioCuidadoScreen());
              },
              icon: Icon(Icons.info),
              label: Text("Recomendaciones"),
              style: ElevatedButton.styleFrom(
                backgroundColor: Colors.orange,
                foregroundColor: Colors.white,
                padding: EdgeInsets.symmetric(horizontal: 25, vertical: 15),
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class InventarioListaScreen extends StatelessWidget {
  const InventarioListaScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final List<Map<String, String>> herramientas = [
      {
        'nombre': 'Destornillador',
        'cantidad': '5',
        'estado': 'Disponible',
        'ubicacion': 'Estante A1'
      },
      {
        'nombre': 'Martillo',
        'cantidad': '3',
        'estado': 'Disponible',
        'ubicacion': 'Estante A2'
      },
      {
        'nombre': 'Taladro',
        'cantidad': '2',
        'estado': 'En uso',
        'ubicacion': 'Taller'
      },
      {
        'nombre': 'Llave inglesa',
        'cantidad': '4',
        'estado': 'Disponible',
        'ubicacion': 'Estante B1'
      },
      {
        'nombre': 'Sierras',
        'cantidad': '1',
        'estado': 'Mantenimiento',
        'ubicacion': 'Almacén'
      },
    ];

    return Scaffold(
      appBar: AppBar(
        title: Text('Herramientas'),
        backgroundColor: Colors.orange,
        foregroundColor: Colors.white,
      ),
      body: ListView.builder(
        padding: const EdgeInsets.all(10),
        itemCount: herramientas.length,
        itemBuilder: (context, index) {
          final herramienta = herramientas[index];
          Color colorEstado = Colors.green;
          IconData icono = Icons.build;

          if (herramienta['estado'] == 'En uso') {
            colorEstado = Colors.blue;
            icono = Icons.build;
          } else if (herramienta['estado'] == 'Mantenimiento') {
            colorEstado = Colors.red;
            icono = Icons.construction;
          }

          return Card(
            elevation: 3,
            margin: EdgeInsets.symmetric(vertical: 8),
            child: ListTile(
              leading: Icon(icono, color: colorEstado, size: 30),
              title: Text(
                herramienta['nombre']!,
                style: TextStyle(fontWeight: FontWeight.bold),
              ),
              subtitle: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text('Cantidad: ${herramienta['cantidad']}'),
                  Text('Ubicación: ${herramienta['ubicacion']}'),
                  Text(
                    'Estado: ${herramienta['estado']}',
                    style: TextStyle(color: colorEstado),
                  ),
                ],
              ),
              isThreeLine: true,
            ),
          );
        },
      ),
    );
  }
}

class InventarioFormularioScreen extends StatefulWidget {
  const InventarioFormularioScreen({super.key});

  @override
  State<InventarioFormularioScreen> createState() =>
      _InventarioFormularioScreenState();
}

class _InventarioFormularioScreenState
    extends State<InventarioFormularioScreen> {
  final _formKey = GlobalKey<FormState>();
  final _nombreController = TextEditingController();
  final _cantidadController = TextEditingController();
  final _estadoController = TextEditingController();
  final _observacionController = TextEditingController();

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text('Reportar Herramienta'),
        backgroundColor: Colors.orange,
        foregroundColor: Colors.white,
      ),
      body: Padding(
        padding: const EdgeInsets.all(15),
        child: Form(
          key: _formKey,
          child: ListView(
            children: [
              TextFormField(
                controller: _nombreController,
                decoration: InputDecoration(
                  labelText: 'Nombre de la herramienta',
                  hintText: 'Ingrese el nombre',
                  border: OutlineInputBorder(),
                  prefixIcon: Icon(Icons.build),
                ),
                validator: (value) {
                  if (value == null || value.isEmpty) {
                    return 'El nombre es obligatorio';
                  }
                  return null;
                },
              ),
              SizedBox(height: 15),
              TextFormField(
                controller: _cantidadController,
                decoration: InputDecoration(
                  labelText: 'Cantidad',
                  hintText: 'Ingrese la cantidad',
                  border: OutlineInputBorder(),
                  prefixIcon: Icon(Icons.numbers),
                ),
                keyboardType: TextInputType.number,
                validator: (value) {
                  if (value == null || value.isEmpty) {
                    return 'La cantidad no puede estar vacía';
                  }
                  return null;
                },
              ),
              SizedBox(height: 15),
              TextFormField(
                controller: _estadoController,
                decoration: InputDecoration(
                  labelText: 'Estado',
                  hintText: 'Disponible/En uso/Mantenimiento',
                  border: OutlineInputBorder(),
                  prefixIcon: Icon(Icons.info),
                ),
                validator: (value) {
                  if (value == null || value.isEmpty) {
                    return 'El estado es obligatorio';
                  }
                  return null;
                },
              ),
              SizedBox(height: 15),
              TextFormField(
                controller: _observacionController,
                decoration: InputDecoration(
                  labelText: 'Observación',
                  hintText: 'Ingrese la observación',
                  border: OutlineInputBorder(),
                  prefixIcon: Icon(Icons.note),
                ),
                maxLines: 3,
                validator: (value) {
                  if (value == null || value.isEmpty) {
                    return 'La observación es obligatoria';
                  }
                  if (value.length < 10) {
                    return 'La observación debe tener mínimo 10 caracteres';
                  }
                  return null;
                },
              ),
              SizedBox(height: 30),
              ElevatedButton.icon(
                onPressed: () {
                  if (_formKey.currentState!.validate()) {
                    ScaffoldMessenger.of(context).showSnackBar(
                      SnackBar(
                        content: Text(
                            'Herramienta "${_nombreController.text}" reportada'),
                        backgroundColor: Colors.green,
                      ),
                    );
                  }
                },
                icon: Icon(Icons.save),
                label: Text('Reportar'),
                style: ElevatedButton.styleFrom(
                  backgroundColor: Colors.orange,
                  foregroundColor: Colors.white,
                  padding: EdgeInsets.symmetric(vertical: 15),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  @override
  void dispose() {
    _nombreController.dispose();
    _cantidadController.dispose();
    _estadoController.dispose();
    _observacionController.dispose();
    super.dispose();
  }
}

class InventarioCuidadoScreen extends StatelessWidget {
  const InventarioCuidadoScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text('Recomendaciones de Cuidado'),
        backgroundColor: Colors.orange,
        foregroundColor: Colors.white,
      ),
      body: Padding(
        padding: const EdgeInsets.all(15),
        child: ListView(
          children: [
            Icon(Icons.health_and_safety, size: 80, color: Colors.orange),
            SizedBox(height: 15),
            Text(
              'Cuidado de Herramientas',
              style: TextStyle(fontSize: 22, fontWeight: FontWeight.bold),
              textAlign: TextAlign.center,
            ),
            SizedBox(height: 20),
            _buildRecomendacion(
              'Limpieza',
              'Limpie las herramientas después de cada uso',
            ),
            _buildRecomendacion(
              'Lubricación',
              'Aplique aceite en las piezas móviles regularmente',
            ),
            _buildRecomendacion(
              'Almacenamiento',
              'Guarde en lugar seco y protegido de la humedad',
            ),
            _buildRecomendacion(
              'Inspección',
              'Revise regularmente el estado de las herramientas',
            ),
            _buildRecomendacion(
              'Mantenimiento',
              'Realice mantenimiento preventivo mensualmente',
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildRecomendacion(String titulo, String descripcion) {
    return Card(
      margin: EdgeInsets.symmetric(vertical: 8),
      child: Padding(
        padding: const EdgeInsets.all(12),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              titulo,
              style: TextStyle(fontWeight: FontWeight.bold, fontSize: 16),
            ),
            SizedBox(height: 8),
            Text(descripcion),
          ],
        ),
      ),
    );
  }
}

// ============ EJERCICIO 5: HÁBITOS SALUDABLES ============

class HabitosMainScreen extends StatelessWidget {
  const HabitosMainScreen({super.key});

  void abrirPantalla(BuildContext context, Widget pantalla) {
    Navigator.push(context, MaterialPageRoute(builder: (context) => pantalla));
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text('Hábitos Saludables'),
        backgroundColor: Colors.pink,
        foregroundColor: Colors.white,
      ),
      body: Padding(
        padding: const EdgeInsets.all(15),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Icon(Icons.favorite, size: 90, color: Colors.pink),
            SizedBox(height: 15),
            Text(
              "Promoción de Salud",
              style: TextStyle(fontSize: 24, fontWeight: FontWeight.bold),
            ),
            SizedBox(height: 30),
            ElevatedButton.icon(
              onPressed: () {
                abrirPantalla(context, HabitosListaScreen());
              },
              icon: Icon(Icons.list),
              label: Text("Lista de Hábitos"),
              style: ElevatedButton.styleFrom(
                backgroundColor: Colors.pink,
                foregroundColor: Colors.white,
                padding: EdgeInsets.symmetric(horizontal: 30, vertical: 15),
              ),
            ),
            SizedBox(height: 15),
            ElevatedButton.icon(
              onPressed: () {
                abrirPantalla(context, HabitosCompromisoScreen());
              },
              icon: Icon(Icons.handshake),
              label: Text("Compromiso Personal"),
              style: ElevatedButton.styleFrom(
                backgroundColor: Colors.pink,
                foregroundColor: Colors.white,
                padding: EdgeInsets.symmetric(horizontal: 30, vertical: 15),
              ),
            ),
            SizedBox(height: 15),
            ElevatedButton.icon(
              onPressed: () {
                abrirPantalla(context, HabitosConsejosScreen());
              },
              icon: Icon(Icons.lightbulb),
              label: Text("Consejos"),
              style: ElevatedButton.styleFrom(
                backgroundColor: Colors.pink,
                foregroundColor: Colors.white,
                padding: EdgeInsets.symmetric(horizontal: 30, vertical: 15),
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class HabitosListaScreen extends StatelessWidget {
  const HabitosListaScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final List<Map<String, String>> habitos = [
      {
        'nombre': 'Ejercicio diario',
        'beneficio': 'Mejora la resistencia cardiovascular',
        'frecuencia': 'Diariamente',
        'icono': '🏃'
      },
      {
        'nombre': 'Dormir 8 horas',
        'beneficio': 'Recuperación física y mental',
        'frecuencia': 'Diariamente',
        'icono': '😴'
      },
      {
        'nombre': 'Hidratación',
        'beneficio': 'Mantiene el cuerpo en equilibrio',
        'frecuencia': 'Durante el día',
        'icono': '💧'
      },
      {
        'nombre': 'Meditación',
        'beneficio': 'Reduce estrés y ansiedad',
        'frecuencia': '3 veces por semana',
        'icono': '🧘'
      },
      {
        'nombre': 'Comer frutas',
        'beneficio': 'Aporte de vitaminas y minerales',
        'frecuencia': 'Diariamente',
        'icono': '🍎'
      },
    ];

    return Scaffold(
      appBar: AppBar(
        title: Text('Lista de Hábitos'),
        backgroundColor: Colors.pink,
        foregroundColor: Colors.white,
      ),
      body: ListView.builder(
        padding: const EdgeInsets.all(10),
        itemCount: habitos.length,
        itemBuilder: (context, index) {
          final habito = habitos[index];
          return Card(
            elevation: 3,
            margin: EdgeInsets.symmetric(vertical: 8),
            child: ListTile(
              leading: Text(habito['icono']!, style: TextStyle(fontSize: 30)),
              title: Text(
                habito['nombre']!,
                style: TextStyle(fontWeight: FontWeight.bold),
              ),
              subtitle: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text('Beneficio: ${habito['beneficio']}'),
                  Text('Frecuencia: ${habito['frecuencia']}'),
                ],
              ),
              isThreeLine: true,
            ),
          );
        },
      ),
    );
  }
}

class HabitosCompromisoScreen extends StatefulWidget {
  const HabitosCompromisoScreen({super.key});

  @override
  State<HabitosCompromisoScreen> createState() =>
      _HabitosCompromisoScreenState();
}

class _HabitosCompromisoScreenState extends State<HabitosCompromisoScreen> {
  final _formKey = GlobalKey<FormState>();
  final _nombreController = TextEditingController();
  final _habitoController = TextEditingController();
  final _metaController = TextEditingController();
  final _motivoController = TextEditingController();

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text('Compromiso Personal'),
        backgroundColor: Colors.pink,
        foregroundColor: Colors.white,
      ),
      body: Padding(
        padding: const EdgeInsets.all(15),
        child: Form(
          key: _formKey,
          child: ListView(
            children: [
              TextFormField(
                controller: _nombreController,
                decoration: InputDecoration(
                  labelText: 'Nombre del usuario',
                  hintText: 'Ingrese su nombre',
                  border: OutlineInputBorder(),
                  prefixIcon: Icon(Icons.person),
                ),
                validator: (value) {
                  if (value == null || value.isEmpty) {
                    return 'El nombre es obligatorio';
                  }
                  return null;
                },
              ),
              SizedBox(height: 15),
              TextFormField(
                controller: _habitoController,
                decoration: InputDecoration(
                  labelText: 'Hábito a mejorar',
                  hintText: 'Ingrese el hábito',
                  border: OutlineInputBorder(),
                  prefixIcon: Icon(Icons.star),
                ),
                validator: (value) {
                  if (value == null || value.isEmpty) {
                    return 'El hábito es obligatorio';
                  }
                  return null;
                },
              ),
              SizedBox(height: 15),
              TextFormField(
                controller: _metaController,
                decoration: InputDecoration(
                  labelText: 'Meta semanal',
                  hintText: 'Ingrese la meta',
                  border: OutlineInputBorder(),
                  prefixIcon: Icon(Icons.flag),
                ),
                validator: (value) {
                  if (value == null || value.isEmpty) {
                    return 'La meta es obligatoria';
                  }
                  if (value.length < 5) {
                    return 'La meta debe tener mínimo 5 caracteres';
                  }
                  return null;
                },
              ),
              SizedBox(height: 15),
              TextFormField(
                controller: _motivoController,
                decoration: InputDecoration(
                  labelText: 'Motivo personal',
                  hintText: 'Ingrese el motivo',
                  border: OutlineInputBorder(),
                  prefixIcon: Icon(Icons.note),
                ),
                maxLines: 3,
                validator: (value) {
                  if (value == null || value.isEmpty) {
                    return 'El motivo es obligatorio';
                  }
                  if (value.length < 10) {
                    return 'El motivo debe tener mínimo 10 caracteres';
                  }
                  return null;
                },
              ),
              SizedBox(height: 30),
              ElevatedButton.icon(
                onPressed: () {
                  if (_formKey.currentState!.validate()) {
                    ScaffoldMessenger.of(context).showSnackBar(
                      SnackBar(
                        content: Text(
                            '¡${_nombreController.text}, tu compromiso ha sido registrado!'),
                        backgroundColor: Colors.green,
                      ),
                    );
                  }
                },
                icon: Icon(Icons.check),
                label: Text('Registrar Compromiso'),
                style: ElevatedButton.styleFrom(
                  backgroundColor: Colors.pink,
                  foregroundColor: Colors.white,
                  padding: EdgeInsets.symmetric(vertical: 15),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  @override
  void dispose() {
    _nombreController.dispose();
    _habitoController.dispose();
    _metaController.dispose();
    _motivoController.dispose();
    super.dispose();
  }
}

class HabitosConsejosScreen extends StatelessWidget {
  const HabitosConsejosScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text('Consejos de Salud'),
        backgroundColor: Colors.pink,
        foregroundColor: Colors.white,
      ),
      body: Padding(
        padding: const EdgeInsets.all(15),
        child: ListView(
          children: [
            Icon(Icons.lightbulb, size: 80, color: Colors.pink),
            SizedBox(height: 15),
            Text(
              'Consejos para una Vida Saludable',
              style: TextStyle(fontSize: 22, fontWeight: FontWeight.bold),
              textAlign: TextAlign.center,
            ),
            SizedBox(height: 20),
            _buildConsejo(
              '1. Mantén una dieta balanceada',
              'Incluye frutas, verduras, proteínas y granos integrales',
            ),
            _buildConsejo(
              '2. Ejercítate regularmente',
              'Al menos 30 minutos diarios de actividad física',
            ),
            _buildConsejo(
              '3. Duerme suficiente',
              'Entre 7-9 horas de sueño cada noche',
            ),
            _buildConsejo(
              '4. Maneja el estrés',
              'Practica meditación o respiración profunda',
            ),
            _buildConsejo(
              '5. Hidratación',
              'Bebe al menos 2 litros de agua diarios',
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildConsejo(String titulo, String descripcion) {
    return Card(
      margin: EdgeInsets.symmetric(vertical: 8),
      child: Padding(
        padding: const EdgeInsets.all(12),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              titulo,
              style: TextStyle(fontWeight: FontWeight.bold, fontSize: 16),
            ),
            SizedBox(height: 8),
            Text(descripcion),
          ],
        ),
      ),
    );
  }
}

// ============ EJERCICIO 6: SEGUIMIENTO DE PROYECTOS ============

class ProyectosMainScreen extends StatelessWidget {
  const ProyectosMainScreen({super.key});

  void abrirPantalla(BuildContext context, Widget pantalla) {
    Navigator.push(context, MaterialPageRoute(builder: (context) => pantalla));
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text('Seguimiento de Proyectos'),
        backgroundColor: Colors.cyan,
        foregroundColor: Colors.white,
      ),
      body: Padding(
        padding: const EdgeInsets.all(15),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Icon(Icons.assignment_turned_in, size: 90, color: Colors.cyan),
            SizedBox(height: 15),
            Text(
              "Gestión de Proyectos",
              style: TextStyle(fontSize: 24, fontWeight: FontWeight.bold),
            ),
            SizedBox(height: 30),
            ElevatedButton.icon(
              onPressed: () {
                abrirPantalla(context, ProyectosListaScreen());
              },
              icon: Icon(Icons.list),
              label: Text("Lista de Proyectos"),
              style: ElevatedButton.styleFrom(
                backgroundColor: Colors.cyan,
                foregroundColor: Colors.white,
                padding: EdgeInsets.symmetric(horizontal: 30, vertical: 15),
              ),
            ),
            SizedBox(height: 15),
            ElevatedButton.icon(
              onPressed: () {
                abrirPantalla(context, ProyectosReporteScreen());
              },
              icon: Icon(Icons.add),
              label: Text("Reportar Avance"),
              style: ElevatedButton.styleFrom(
                backgroundColor: Colors.cyan,
                foregroundColor: Colors.white,
                padding: EdgeInsets.symmetric(horizontal: 30, vertical: 15),
              ),
            ),
            SizedBox(height: 15),
            ElevatedButton.icon(
              onPressed: () {
                abrirPantalla(context, ProyectosRecomendacionesScreen());
              },
              icon: Icon(Icons.info),
              label: Text("Recomendaciones"),
              style: ElevatedButton.styleFrom(
                backgroundColor: Colors.cyan,
                foregroundColor: Colors.white,
                padding: EdgeInsets.symmetric(horizontal: 30, vertical: 15),
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class ProyectosListaScreen extends StatelessWidget {
  const ProyectosListaScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final List<Map<String, String>> proyectos = [
      {
        'nombre': 'App Flutter E-Commerce',
        'equipo': 'Equipo A',
        'avance': '75%',
        'estado': 'En desarrollo',
        'entrega': '30/06/2026'
      },
      {
        'nombre': 'Sistema de Gestión',
        'equipo': 'Equipo B',
        'avance': '60%',
        'estado': 'En desarrollo',
        'entrega': '15/07/2026'
      },
      {
        'nombre': 'API REST',
        'equipo': 'Equipo A',
        'avance': '90%',
        'estado': 'Pruebas',
        'entrega': '20/06/2026'
      },
      {
        'nombre': 'Dashboard Analytics',
        'equipo': 'Equipo C',
        'avance': '45%',
        'estado': 'En desarrollo',
        'entrega': '10/07/2026'
      },
    ];

    return Scaffold(
      appBar: AppBar(
        title: Text('Proyectos'),
        backgroundColor: Colors.cyan,
        foregroundColor: Colors.white,
      ),
      body: ListView.builder(
        padding: const EdgeInsets.all(10),
        itemCount: proyectos.length,
        itemBuilder: (context, index) {
          final proyecto = proyectos[index];
          final avance = int.parse(proyecto['avance']!.replaceAll('%', ''));
          Color colorAvance = Colors.red;

          if (avance >= 75) {
            colorAvance = Colors.green;
          } else if (avance >= 50) {
            colorAvance = Colors.orange;
          }

          return Card(
            elevation: 3,
            margin: EdgeInsets.symmetric(vertical: 8),
            child: Padding(
              padding: const EdgeInsets.all(12),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    proyecto['nombre']!,
                    style: TextStyle(fontWeight: FontWeight.bold, fontSize: 16),
                  ),
                  SizedBox(height: 8),
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Text('Equipo: ${proyecto['equipo']}'),
                      Text(
                        proyecto['avance']!,
                        style: TextStyle(
                          color: colorAvance,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                    ],
                  ),
                  SizedBox(height: 8),
                  LinearProgressIndicator(
                    value: avance / 100,
                    backgroundColor: Colors.grey.shade300,
                    valueColor: AlwaysStoppedAnimation<Color>(colorAvance),
                    minHeight: 8,
                  ),
                  SizedBox(height: 8),
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Text('Estado: ${proyecto['estado']}'),
                      Text('Entrega: ${proyecto['entrega']}'),
                    ],
                  ),
                ],
              ),
            ),
          );
        },
      ),
    );
  }
}

class ProyectosReporteScreen extends StatefulWidget {
  const ProyectosReporteScreen({super.key});

  @override
  State<ProyectosReporteScreen> createState() => _ProyectosReporteScreenState();
}

class _ProyectosReporteScreenState extends State<ProyectosReporteScreen> {
  final _formKey = GlobalKey<FormState>();
  final _nombreController = TextEditingController();
  final _avanceController = TextEditingController();
  final _dificultadController = TextEditingController();
  final _mejorController = TextEditingController();

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text('Reportar Avance'),
        backgroundColor: Colors.cyan,
        foregroundColor: Colors.white,
      ),
      body: Padding(
        padding: const EdgeInsets.all(15),
        child: Form(
          key: _formKey,
          child: ListView(
            children: [
              TextFormField(
                controller: _nombreController,
                decoration: InputDecoration(
                  labelText: 'Nombre del proyecto',
                  hintText: 'Ingrese el nombre',
                  border: OutlineInputBorder(),
                  prefixIcon: Icon(Icons.assignment),
                ),
                validator: (value) {
                  if (value == null || value.isEmpty) {
                    return 'El nombre es obligatorio';
                  }
                  return null;
                },
              ),
              SizedBox(height: 15),
              TextFormField(
                controller: _avanceController,
                decoration: InputDecoration(
                  labelText: 'Avance actual',
                  hintText: 'Ej. 75%',
                  border: OutlineInputBorder(),
                  prefixIcon: Icon(Icons.percent),
                ),
                validator: (value) {
                  if (value == null || value.isEmpty) {
                    return 'El avance es obligatorio';
                  }
                  return null;
                },
              ),
              SizedBox(height: 15),
              TextFormField(
                controller: _dificultadController,
                decoration: InputDecoration(
                  labelText: 'Dificultad encontrada',
                  hintText: 'Ingrese la dificultad',
                  border: OutlineInputBorder(),
                  prefixIcon: Icon(Icons.warning),
                ),
                maxLines: 3,
                validator: (value) {
                  if (value == null || value.isEmpty) {
                    return 'La dificultad es obligatoria';
                  }
                  if (value.length < 10) {
                    return 'La dificultad debe tener mínimo 10 caracteres';
                  }
                  return null;
                },
              ),
              SizedBox(height: 15),
              TextFormField(
                controller: _mejorController,
                decoration: InputDecoration(
                  labelText: 'Acción de mejora',
                  hintText: 'Ingrese la acción',
                  border: OutlineInputBorder(),
                  prefixIcon: Icon(Icons.trending_up),
                ),
                maxLines: 3,
                validator: (value) {
                  if (value == null || value.isEmpty) {
                    return 'La acción de mejora es obligatoria';
                  }
                  if (value.length < 10) {
                    return 'La acción debe tener mínimo 10 caracteres';
                  }
                  return null;
                },
              ),
              SizedBox(height: 30),
              ElevatedButton.icon(
                onPressed: () {
                  if (_formKey.currentState!.validate()) {
                    ScaffoldMessenger.of(context).showSnackBar(
                      SnackBar(
                        content: Text(
                            'Avance de "${_nombreController.text}" reportado'),
                        backgroundColor: Colors.green,
                      ),
                    );
                  }
                },
                icon: Icon(Icons.save),
                label: Text('Reportar Avance'),
                style: ElevatedButton.styleFrom(
                  backgroundColor: Colors.cyan,
                  foregroundColor: Colors.white,
                  padding: EdgeInsets.symmetric(vertical: 15),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  @override
  void dispose() {
    _nombreController.dispose();
    _avanceController.dispose();
    _dificultadController.dispose();
    _mejorController.dispose();
    super.dispose();
  }
}

class ProyectosRecomendacionesScreen extends StatelessWidget {
  const ProyectosRecomendacionesScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text('Recomendaciones'),
        backgroundColor: Colors.cyan,
        foregroundColor: Colors.white,
      ),
      body: Padding(
        padding: const EdgeInsets.all(15),
        child: ListView(
          children: [
            Icon(Icons.lightbulb, size: 80, color: Colors.cyan),
            SizedBox(height: 15),
            Text(
              'Recomendaciones para Proyectos',
              style: TextStyle(fontSize: 22, fontWeight: FontWeight.bold),
              textAlign: TextAlign.center,
            ),
            SizedBox(height: 20),
            _buildRecomendacion(
              'Planificación',
              'Realiza un plan detallado antes de iniciar el desarrollo',
            ),
            _buildRecomendacion(
              'Comunicación',
              'Mantén comunicación constante con el equipo',
            ),
            _buildRecomendacion(
              'Seguimiento',
              'Realiza seguimiento semanal del avance',
            ),
            _buildRecomendacion(
              'Documentación',
              'Documenta el progreso y decisiones tomadas',
            ),
            _buildRecomendacion(
              'Pruebas',
              'Realiza pruebas continuas durante el desarrollo',
            ),
            _buildRecomendacion(
              'Retroalimentación',
              'Solicita retroalimentación del cliente constantemente',
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildRecomendacion(String titulo, String descripcion) {
    return Card(
      margin: EdgeInsets.symmetric(vertical: 8),
      child: Padding(
        padding: const EdgeInsets.all(12),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              titulo,
              style: TextStyle(fontWeight: FontWeight.bold, fontSize: 16),
            ),
            SizedBox(height: 8),
            Text(descripcion),
          ],
        ),
      ),
    );
  }
}
