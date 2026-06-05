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
      title: 'Ejercicio 4 - Inventario de Herramientas',
      theme: ThemeData(primarySwatch: Colors.indigo),
      home: InventarioHerramientas(),
    );
  }
}

class InventarioHerramientas extends StatefulWidget {
  const InventarioHerramientas({super.key});

  @override
  State<InventarioHerramientas> createState() => _InventarioHerramientasState();
}

class _InventarioHerramientasState extends State<InventarioHerramientas> {
  final List<Map<String, dynamic>> herramientas = [
    {
      'nombre': 'Taladro',
      'cantidad': 2,
      'estado': 'Disponible',
      'ubicacion': 'Taller 1',
      'icono': Icons.build,
    },
    {
      'nombre': 'Martillo',
      'cantidad': 3,
      'estado': 'En uso',
      'ubicacion': 'Mesa central',
      'icono': Icons.handyman,
    },
    {
      'nombre': 'Cinta métrica',
      'cantidad': 4,
      'estado': 'Por revisar',
      'ubicacion': 'Armario A',
      'icono': Icons.straighten,
    },
  ];

  void abrirLista() {
    Navigator.push(
      context,
      MaterialPageRoute(
        builder: (context) =>
            ListaHerramientasScreen(herramientas: herramientas),
      ),
    );
  }

  void abrirFormulario() {
    Navigator.push<Map<String, dynamic>>(
      context,
      MaterialPageRoute(
        builder: (context) => const FormularioHerramientaScreen(),
      ),
    ).then((nuevaHerramienta) {
      if (nuevaHerramienta != null) {
        setState(() {
          herramientas.add(nuevaHerramienta);
        });
      }
    });
  }

  void abrirRecomendaciones() {
    Navigator.push(
      context,
      MaterialPageRoute(builder: (context) => const RecomendacionesScreen()),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Inventario de herramientas')),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Container(
              width: double.infinity,
              padding: const EdgeInsets.all(16),
              decoration: BoxDecoration(
                color: Colors.grey,
                borderRadius: BorderRadius.circular(16),
              ),
              child: Column(
                children: [
                  Icon(Icons.inventory_2, color: Colors.white, size: 36),
                  SizedBox(height: 10),
                  Text(
                    'Inventario de herramientas',
                    textAlign: TextAlign.center,
                    style: TextStyle(
                      color: Colors.white,
                      fontSize: 22,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                ],
              ),
            ),
            SizedBox(height: 16),
            Card(
              child: ListTile(
                leading: Icon(Icons.list, color: Colors.indigo),
                title: Text('Lista dinámica'),
                subtitle: Text('Ver herramientas'),
                trailing: Icon(Icons.arrow_forward_ios),
                onTap: abrirLista,
              ),
            ),
            Card(
              child: ListTile(
                leading: Icon(Icons.assignment, color: Colors.orange),
                title: Text('Formulario'),
                subtitle: Text('Registrar una herramienta'),
                trailing: Icon(Icons.arrow_forward_ios),
                onTap: abrirFormulario,
              ),
            ),
            Card(
              child: ListTile(
                leading: Icon(Icons.tips_and_updates, color: Colors.blue),
                title: Text('Recomendaciones'),
                subtitle: Text('Ver cuidados básicos'),
                trailing: Icon(Icons.arrow_forward_ios),
                onTap: abrirRecomendaciones,
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class ListaHerramientasScreen extends StatelessWidget {
  const ListaHerramientasScreen({super.key, required this.herramientas});

  final List<Map<String, dynamic>> herramientas;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text('Lista de herramientas')),
      body: ListView.builder(
        padding: const EdgeInsets.all(16),
        itemCount: herramientas.length,
        itemBuilder: (context, index) {
          final herramienta = herramientas[index];

          return Card(
            margin: const EdgeInsets.only(bottom: 12),
            child: ListTile(
              leading: Icon(
                herramienta['icono'] as IconData,
                color: Colors.indigo,
              ),
              title: Text(herramienta['nombre'] as String),
              subtitle: Text(
                'Cantidad: ${herramienta['cantidad']}\nEstado: ${herramienta['estado']}\nUbicación: ${herramienta['ubicacion']}',
              ),
              isThreeLine: true,
            ),
          );
        },
      ),
      bottomNavigationBar: Padding(
        padding: const EdgeInsets.all(16),
        child: ElevatedButton(
          onPressed: () {
            Navigator.pop(context);
          },
          child: Text('Regresar'),
        ),
      ),
    );
  }
}

class FormularioHerramientaScreen extends StatefulWidget {
  const FormularioHerramientaScreen({super.key});

  @override
  State<FormularioHerramientaScreen> createState() =>
      _FormularioHerramientaScreenState();
}

class _FormularioHerramientaScreenState
    extends State<FormularioHerramientaScreen> {
  final GlobalKey<FormState> formKey = GlobalKey<FormState>();
  final TextEditingController nombreController = TextEditingController();
  final TextEditingController cantidadController = TextEditingController();
  final TextEditingController estadoController = TextEditingController();
  final TextEditingController observacionController = TextEditingController();

  void guardar() {
    if (formKey.currentState!.validate()) {
      Navigator.pop(context, {
        'nombre': nombreController.text,
        'cantidad': cantidadController.text,
        'estado': estadoController.text,
        'ubicacion': 'Por asignar',
        'icono': Icons.handyman,
      });
    }
  }

  @override
  void dispose() {
    nombreController.dispose();
    cantidadController.dispose();
    estadoController.dispose();
    observacionController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text('Formulario de reporte')),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16),
        child: Form(
          key: formKey,
          child: Column(
            children: [
              Icon(Icons.assignment, size: 90, color: Colors.indigo),
              SizedBox(height: 12),
              Text(
                'Reporte de herramienta',
                style: TextStyle(fontSize: 24, fontWeight: FontWeight.bold),
              ),
              SizedBox(height: 20),
              TextFormField(
                controller: nombreController,
                decoration: InputDecoration(
                  labelText: 'Nombre de la herramienta',
                  border: OutlineInputBorder(),
                ),
                validator: (value) {
                  if (value == null || value.isEmpty) {
                    return 'El nombre de la herramienta es obligatorio';
                  }
                  return null;
                },
              ),
              SizedBox(height: 15),
              TextFormField(
                controller: cantidadController,
                decoration: InputDecoration(
                  labelText: 'Cantidad',
                  border: OutlineInputBorder(),
                ),
                validator: (value) {
                  if (value == null || value.isEmpty) {
                    return 'La cantidad no puede estar vacía';
                  }
                  return null;
                },
              ),
              SizedBox(height: 15),
              TextFormField(
                controller: estadoController,
                decoration: InputDecoration(
                  labelText: 'Estado',
                  border: OutlineInputBorder(),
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
                controller: observacionController,
                maxLines: 3,
                decoration: InputDecoration(
                  labelText: 'Observación',
                  border: OutlineInputBorder(),
                ),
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
              SizedBox(height: 20),
              Row(
                children: [
                  Expanded(
                    child: ElevatedButton(
                      onPressed: guardar,
                      child: Text('Guardar reporte'),
                    ),
                  ),
                  SizedBox(width: 12),
                  Expanded(
                    child: ElevatedButton(
                      onPressed: () {
                        Navigator.pop(context);
                      },
                      child: Text('Regresar'),
                    ),
                  ),
                ],
              ),
            ],
          ),
        ),
      ),
    );
  }
}

class RecomendacionesScreen extends StatelessWidget {
  const RecomendacionesScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text('Recomendaciones de cuidado')),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16),
        child: Column(
          children: [
            Card(
              child: ListTile(
                leading: Icon(Icons.store, color: Colors.indigo),
                title: Text('Guardar en su lugar'),
                subtitle: Text('Cada herramienta debe quedar en la ubicación asignada.',),
              ),
            ),
            Card(
              child: ListTile(
                leading: Icon(Icons.search, color: Colors.orange),
                title: Text('Revisar estado'),
                subtitle: Text('Si una herramienta presenta daño, debe reportarse.',),
              ),
            ),
            Card(
              child: ListTile(
                leading: Icon(Icons.cleaning_services, color: Colors.green),
                title: Text('Mantener limpieza'),
                subtitle: Text('Después de usar una herramienta, límpiala antes de guardarla.',),
              ),
            ),
            Card(
              child: ListTile(
                leading: Icon(Icons.format_list_numbered, color: Colors.red),
                title: Text('Controlar cantidad'),
                subtitle: Text('Verifica cuántas herramientas hay disponibles antes de iniciar la actividad.',),
              ),
            ),
            SizedBox(height: 16),
            ElevatedButton(
              onPressed: () {
                Navigator.pop(context);
              },
              child: Text('Volver al inicio'),
            ),
          ],
        ),
      ),
    );
  }
}
