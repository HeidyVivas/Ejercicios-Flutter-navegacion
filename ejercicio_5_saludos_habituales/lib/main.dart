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
      title: 'Hábitos Saludables',
      theme: ThemeData(
        colorScheme: ColorScheme.fromSeed(seedColor: Colors.green),
      ),
      home: const HomeScreen(),
    );
  }
}

class HomeScreen extends StatelessWidget {
  const HomeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    var scaffold2 = Scaffold(
      appBar: AppBar(
        title: Text('Hábitos Saludables'),
        backgroundColor: Colors.green,
      ),
      body: SingleChildScrollView(
        child: Padding(
          padding: EdgeInsets.all(20),
          child: Center(
            child: Column(
              children: [
                Icon(Icons.favorite, size: 100, color: Colors.green),
                SizedBox(height: 20),
                Text(
                  '¡Bienvenido!',
                  style: TextStyle(fontSize: 28, fontWeight: FontWeight.bold),
                ),
                SizedBox(height: 20),
                Text(
                  'Aprende hábitos saludables para mejorar tu calidad de vida.',
                  textAlign: TextAlign.center,
                  style: TextStyle(fontSize: 16),
                ),
                SizedBox(height: 40),
                ElevatedButton(
                  onPressed: () {
                    Navigator.push(
                      context,
                      MaterialPageRoute(builder: (context) => HabitosScreen()),
                    );
                  },
                  style: ElevatedButton.styleFrom(
                    backgroundColor: Colors.green,
                    padding: EdgeInsets.symmetric(horizontal: 40, vertical: 15),
                  ),
                  child: Text('Ver Hábitos', style: TextStyle(fontSize: 18, color: Colors.white)),
                ),
                SizedBox(height: 15),
                ElevatedButton(
                  onPressed: () {
                    Navigator.push(
                      context,
                      MaterialPageRoute(builder: (context) => FormularioScreen()),
                    );
                  },
                  style: ElevatedButton.styleFrom(
                    backgroundColor: Colors.blue,
                    padding: EdgeInsets.symmetric(horizontal: 40, vertical: 15),
                  ),
                  child: Text('Mi Compromiso', style: TextStyle(fontSize: 18, color: Colors.white)),
                ),
                SizedBox(height: 15),
                ElevatedButton(
                  onPressed: () {
                    Navigator.push(
                      context,
                      MaterialPageRoute(builder: (context) => ConsejosScreen()),
                    );
                  },
                  style: ElevatedButton.styleFrom(
                    backgroundColor: Colors.orange,
                    padding: EdgeInsets.symmetric(horizontal: 40, vertical: 15),
                  ),
                  child: Text('Consejos', style: TextStyle(fontSize: 18, color: Colors.white)),
                ),
              ],
            ),
          ),
        ),
      ),
    );
    var scaffold = scaffold2;
    return scaffold;
  }
}

class HabitosScreen extends StatelessWidget {
  final List<Map<String, dynamic>> habitos = [
    {
      'nombre': 'Beber agua',
      'beneficio': 'Hidratación y mejor digestión',
      'frecuencia': 'Diario - 8 vasos',
      'icono': Icons.local_drink,
      'color': Colors.blue,
    },
    {
      'nombre': 'Ejercicio',
      'beneficio': 'Fortalece músculos y corazón',
      'frecuencia': 'Diario - 30 minutos',
      'icono': Icons.fitness_center,
      'color': Colors.red,
    },
    {
      'nombre': 'Dormir bien',
      'beneficio': 'Recuperación y concentración',
      'frecuencia': 'Diario - 8 horas',
      'icono': Icons.bedtime,
      'color': Colors.purple,
    },
    {
      'nombre': 'Comer frutas',
      'beneficio': 'Vitaminas y minerales',
      'frecuencia': 'Diario - 3 porciones',
      'icono': Icons.apple,
      'color': Colors.orange,
    },
    {
      'nombre': 'Meditar',
      'beneficio': 'Reduce estrés y ansiedad',
      'frecuencia': 'Diario - 10 minutos',
      'icono': Icons.self_improvement,
      'color': Colors.green,
    },
  ];

  HabitosScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text('Lista de Hábitos'),
        backgroundColor: Colors.green,
      ),
      body: ListView.builder(
        padding: EdgeInsets.all(10),
        itemCount: habitos.length,
        itemBuilder: (context, index) {
          final habito = habitos[index];
          return Card(
            margin: EdgeInsets.symmetric(vertical: 8),
            child: ListTile(
              leading: Icon(habito['icono'], color: habito['color'], size: 40),
              title: Text(habito['nombre'], style: TextStyle(fontWeight: FontWeight.bold)),
              subtitle: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  SizedBox(height: 5),
                  Text('Beneficio: ${habito['beneficio']}'),
                  Text('Frecuencia: ${habito['frecuencia']}'),
                ],
              ),
            ),
          );
        },
      ),
    );
  }
}

class FormularioScreen extends StatefulWidget {
  const FormularioScreen({super.key});

  @override
  State<FormularioScreen> createState() => _FormularioScreenState();
}

class _FormularioScreenState extends State<FormularioScreen> {
  final _formKey = GlobalKey<FormState>();
  final _nombreController = TextEditingController();
  final _habitoController = TextEditingController();
  final _metaController = TextEditingController();
  final _motivoController = TextEditingController();

  @override
  void dispose() {
    _nombreController.dispose();
    _habitoController.dispose();
    _metaController.dispose();
    _motivoController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text('Formulario de Compromiso'),
        backgroundColor: Colors.blue,
      ),
      body: SingleChildScrollView(
        child: Padding(
          padding: EdgeInsets.all(20),
          child: Form(
            key: _formKey,
            child: Column(
              children: [
                Icon(Icons.assignment, size: 80, color: Colors.blue),
                SizedBox(height: 20),
                Text(
                  'Mi Compromiso Personal',
                  style: TextStyle(fontSize: 24, fontWeight: FontWeight.bold),
                ),
                SizedBox(height: 30),
                TextFormField(
                  controller: _nombreController,
                  decoration: InputDecoration(
                    labelText: 'Nombre del usuario',
                    border: OutlineInputBorder(),
                    prefixIcon: Icon(Icons.person),
                  ),
                  validator: (value) {
                    if (value == null || value.isEmpty) {
                      return 'Por favor ingresa tu nombre';
                    }
                    return null;
                  },
                ),
                SizedBox(height: 15),
                TextFormField(
                  controller: _habitoController,
                  decoration: InputDecoration(
                    labelText: 'Hábito que deseas mejorar',
                    border: OutlineInputBorder(),
                    prefixIcon: Icon(Icons.favorite),
                  ),
                  validator: (value) {
                    if (value == null || value.isEmpty) {
                      return 'Por favor ingresa el hábito';
                    }
                    return null;
                  },
                ),
                SizedBox(height: 15),
                TextFormField(
                  controller: _metaController,
                  decoration: InputDecoration(
                    labelText: 'Meta semanal',
                    border: OutlineInputBorder(),
                    prefixIcon: Icon(Icons.flag),
                  ),
                  validator: (value) {
                    if (value == null || value.isEmpty) {
                      return 'Por favor ingresa tu meta';
                    }
                    if (value.length < 5) {
                      return 'La meta debe tener al menos 5 caracteres';
                    }
                    return null;
                  },
                ),
                SizedBox(height: 15),
                TextFormField(
                  controller: _motivoController,
                  decoration: InputDecoration(
                    labelText: 'Motivo personal',
                    border: OutlineInputBorder(),
                    prefixIcon: Icon(Icons.lightbulb),
                  ),
                  maxLines: 3,
                  validator: (value) {
                    if (value == null || value.isEmpty) {
                      return 'Por favor ingresa tu motivo';
                    }
                    if (value.length < 10) {
                      return 'El motivo debe tener al menos 10 caracteres';
                    }
                    return null;
                  },
                ),
                SizedBox(height: 30),
                ElevatedButton(
                  onPressed: () {
                    if (_formKey.currentState!.validate()) {
                      showDialog(
                        context: context,
                        builder: (context) => AlertDialog(
                          title: Text('¡Compromiso Registrado!'),
                          content: Text(
                            'Hola ${_nombreController.text},\n\nTu compromiso para mejorar ${_habitoController.text} ha sido registrado.',
                          ),
                          actions: [
                            TextButton(
                              onPressed: () {
                                Navigator.pop(context);
                                Navigator.pop(context);
                              },
                              child: Text('Aceptar'),
                            ),
                          ],
                        ),
                      );
                    }
                  },
                  style: ElevatedButton.styleFrom(
                    backgroundColor: Colors.blue,
                    padding: EdgeInsets.symmetric(horizontal: 50, vertical: 15),
                  ),
                  child: Text('Registrar Compromiso', style: TextStyle(fontSize: 16, color: Colors.white)),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}

class ConsejosScreen extends StatelessWidget {
  final List<Map<String, dynamic>> consejos = [
    {
      'titulo': 'Empieza poco a poco',
      'descripcion': 'No intentes cambiar todo de una vez. Comienza con un hábito a la vez.',
      'icono': Icons.trending_up,
      'color': Colors.green,
    },
    {
      'titulo': 'Sé consistente',
      'descripcion': 'Practica tu hábito diariamente para que se vuelva automático.',
      'icono': Icons.schedule,
      'color': Colors.blue,
    },
    {
      'titulo': 'Recompénsate',
      'descripcion': 'Celebra pequeñas victorias para mantener la motivación.',
      'icono': Icons.star,
      'color': Colors.amber,
    },
    {
      'titulo': 'Busca apoyo',
      'descripcion': 'Comparte tus metas con amigos o familia para obtener apoyo.',
      'icono': Icons.people,
      'color': Colors.purple,
    },
    {
      'titulo': 'Mantén un registro',
      'descripcion': 'Anota tu progreso diario para visualizar tu avance.',
      'icono': Icons.notes,
      'color': Colors.orange,
    },
  ];

  ConsejosScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text('Consejos para el Éxito'),
        backgroundColor: Colors.orange,
      ),
      body: ListView.builder(
        padding: EdgeInsets.all(10),
        itemCount: consejos.length,
        itemBuilder: (context, index) {
          final consejo = consejos[index];
          return Card(
            margin: EdgeInsets.symmetric(vertical: 8),
            child: ListTile(
              leading: Icon(consejo['icono'], color: consejo['color'], size: 40),
              title: Text(consejo['titulo'], style: TextStyle(fontWeight: FontWeight.bold)),
              subtitle: Text(consejo['descripcion']),
            ),
          );
        },
      ),
    );
  }
}

