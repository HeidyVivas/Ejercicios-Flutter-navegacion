import 'package:flutter/material.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'Ejercicio 1 - Biblioteca Personal',
      home: BibliotecaPersonal(),
    );
  }
}

class BibliotecaPersonal extends StatelessWidget {
  const BibliotecaPersonal({super.key});

  void abrirPantalla(BuildContext context, Widget pantalla) {
    Navigator.push(context, MaterialPageRoute(builder: (context) => pantalla));
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text('Biblioteca personal'),
        backgroundColor: Colors.indigo,
        foregroundColor: Colors.white,
      ),
      body: Padding(
        padding: const EdgeInsets.all(20),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            Icon(Icons.local_library, size: 80, color: Colors.indigo),
            SizedBox(height: 10),
            Text(
              'Biblioteca personal',
              textAlign: TextAlign.center,
              style: TextStyle(fontSize: 24, fontWeight: FontWeight.bold),
            ),
            SizedBox(height: 20),
            Card(
              child: ListTile(
                leading: Icon(Icons.menu_book, color: Colors.blue),
                title: Text('Lista de libros'),
                onTap: () => abrirPantalla(context, ListaLibrosScreen()),
              ),
            ),
            Card(
              child: ListTile(
                leading: Icon(Icons.edit, color: Colors.green),
                title: Text('Registrar libro'),
                onTap: () => abrirPantalla(context, FormularioLibroScreen()),
              ),
            ),
            Card(
              child: ListTile(
                leading: Icon(Icons.info, color: Colors.orange),
                title: Text('Normas de préstamo'),
                onTap: () => abrirPantalla(context, NormasPrestamoScreen()),
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class ListaLibrosScreen extends StatelessWidget {
  const ListaLibrosScreen({super.key});

  static const List<Map<String, dynamic>> libros = [
    {
      'titulo': 'Flutter básico',
      'autor': 'Laura Gómez',
      'categoria': 'Tecnología',
      'estado': 'Disponible',
      'color': Colors.green,
      'icono': Icons.check_circle,
    },
    {
      'titulo': 'Bases de datos',
      'autor': 'Carlos Pérez',
      'categoria': 'Académico',
      'estado': 'Prestado',
      'color': Colors.red,
      'icono': Icons.book,
    },
    {
      'titulo': 'Lógica de programación',
      'autor': 'Pedro Ruiz',
      'categoria': 'Programación',
      'estado': 'Prestado',
      'color': Colors.red,
      'icono': Icons.code,
    },
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text('Lista de libros'),
        backgroundColor: Colors.blue,
        foregroundColor: Colors.white,
      ),
      body: ListView.builder(
        padding: const EdgeInsets.all(16),
        itemCount: libros.length,
        itemBuilder: (context, index) {
          final libro = libros[index];
          final Color color = libro['color'] as Color;
          final IconData icono = libro['icono'] as IconData;

          return Card(
            child: ListTile(
              leading: Icon(icono, color: color),
              title: Text(libro['titulo'] as String),
              subtitle: Text(
                '${libro['autor']} - ${libro['categoria']}',
              ),
              trailing: Text(
                libro['estado'] as String,
                style: TextStyle(
                  color: color,
                  fontWeight: FontWeight.bold,
                ),
              ),
            ),
          );
        },
      ),
    );
  }
}

class FormularioLibroScreen extends StatefulWidget {
  const FormularioLibroScreen({super.key});

  @override
  State<FormularioLibroScreen> createState() => _FormularioLibroScreenState();
}

class _FormularioLibroScreenState extends State<FormularioLibroScreen> {
  final GlobalKey<FormState> formKey = GlobalKey<FormState>();
  final TextEditingController tituloController = TextEditingController();
  final TextEditingController autorController = TextEditingController();
  final TextEditingController categoriaController = TextEditingController();
  final TextEditingController anoController = TextEditingController();

  String resultado = '';

  void registrar() {
    if (formKey.currentState!.validate()) {
      setState(() {
        resultado =
            'Libro registrado: ${tituloController.text} de ${autorController.text}, categoría ${categoriaController.text}, año ${anoController.text}.';
      });
    }
  }

  void limpiar() {
    setState(() {
      tituloController.clear();
      autorController.clear();
      categoriaController.clear();
      anoController.clear();
      resultado = '';
    });
  }

  @override
  void dispose() {
    tituloController.dispose();
    autorController.dispose();
    categoriaController.dispose();
    anoController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text('Registrar libro'),
        backgroundColor: Colors.green,
        foregroundColor: Colors.white,
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(20),
        child: Form(
          key: formKey,
          child: Column(
            children: [
              Icon(Icons.edit_note, size: 70, color: Colors.green),
              SizedBox(height: 10),
              Text(
                'Formulario de libro',
                style: TextStyle(fontSize: 26, fontWeight: FontWeight.bold),
              ),
              SizedBox(height: 20),
              TextFormField(
                controller: tituloController,
                decoration: InputDecoration(
                  labelText: 'Título del libro',
                  prefixIcon: Icon(Icons.menu_book),
                  border: OutlineInputBorder(),
                ),
                validator: (value) {
                  if (value == null || value.isEmpty) {
                    return 'El título es obligatorio';
                  }
                  if (value.trim().length < 3) {
                    return 'El título debe tener mínimo 3 caracteres';
                  }
                  return null;
                },
              ),
              SizedBox(height: 15),
              TextFormField(
                controller: autorController,
                decoration: InputDecoration(
                  labelText: 'Autor',
                  prefixIcon: Icon(Icons.person),
                  border: OutlineInputBorder(),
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
                controller: categoriaController,
                decoration: InputDecoration(
                  labelText: 'Categoría',
                  prefixIcon: Icon(Icons.category),
                  border: OutlineInputBorder(),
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
                controller: anoController,
                keyboardType: TextInputType.number,
                decoration: InputDecoration(
                  labelText: 'Año de publicación',
                  prefixIcon: Icon(Icons.calendar_today),
                  border: OutlineInputBorder(),
                ),
                validator: (value) {
                  if (value == null || value.isEmpty) {
                    return 'El año es obligatorio';
                  }
                  if (value.length != 4 || int.tryParse(value) == null) {
                    return 'El año debe tener 4 dígitos';
                  }
                  return null;
                },
              ),
              SizedBox(height: 25),
              Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  ElevatedButton(
                    onPressed: registrar,
                    child: Text('Registrar'),
                  ),
                  SizedBox(width: 15),
                  ElevatedButton(
                    onPressed: limpiar,
                    style: ElevatedButton.styleFrom(
                      backgroundColor: Colors.grey,
                      foregroundColor: Colors.white,
                    ),
                    child: Text('Limpiar'),
                  ),
                ],
              ),
              SizedBox(height: 20),
              if (resultado.isNotEmpty)
                Container(
                  width: double.infinity,
                  padding: EdgeInsets.all(16),
                  decoration: BoxDecoration(
                    color: Colors.green.shade100,
                    borderRadius: BorderRadius.circular(15),
                    border: Border.all(color: Colors.green),
                  ),
                  child: Text(
                    resultado,
                    textAlign: TextAlign.center,
                    style: TextStyle(
                      fontSize: 16,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                ),
            ],
          ),
        ),
      ),
    );
  }
}

class NormasPrestamoScreen extends StatelessWidget {
  const NormasPrestamoScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text('Normas de préstamo'),
        backgroundColor: Colors.orange,
        foregroundColor: Colors.white,
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(20),
        child: Column(
          children: [
            Icon(Icons.info, size: 70, color: Colors.orange),
            SizedBox(height: 12),
            Text(
              'Recomendaciones básicas',
              style: TextStyle(fontSize: 26, fontWeight: FontWeight.bold),
            ),
            SizedBox(height: 20),
            Card(
              child: Padding(
                padding: EdgeInsets.all(16),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text('1. Devuelve los libros en buen estado.'),
                    SizedBox(height: 10),
                    Text('2. Respeta la fecha de préstamo y devolución.'),
                    SizedBox(height: 10),
                    Text('3. Mantén el libro limpio y sin marcas.'),
                  ],
                ),
              ),
            ),
            SizedBox(height: 15),
            Card(
              color: Colors.orangeAccent,
              child: Padding(
                padding: EdgeInsets.all(16),
                child: Text(
                  'Pantalla informativa sobre el préstamo de libros.',
                  textAlign: TextAlign.center,
                  style: TextStyle(fontSize: 16),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
