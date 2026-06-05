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
      title: 'Control de Asistencia',
      home: Inicio(),
    );
  }
}

class Aprendiz {
  String nombre;
  String ficha;
  String estado;

  Aprendiz({
    required this.nombre,
    required this.ficha,
    required this.estado,
  });
}

class Novedad {
  String nombre;
  String fecha;
  String motivo;
  String instructor;

  Novedad({
    required this.nombre,
    required this.fecha,
    required this.motivo,
    required this.instructor,
  });
}

class Inicio extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text('Control de Asistencia'),
        backgroundColor: Colors.blue,
      ),
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Icon(Icons.assignment, size: 80, color: Colors.blue),
            SizedBox(height: 30),
            ElevatedButton(
              onPressed: () {
                Navigator.push(
                  context,
                  MaterialPageRoute(builder: (context) => Aprendices()),
                );
              },
              child: Text('Ver Aprendices'),
            ),
            SizedBox(height: 15),
            ElevatedButton(
              onPressed: () {
                Navigator.push(
                  context,
                  MaterialPageRoute(builder: (context) => Formulario()),
                );
              },
              child: Text('Reportar Novedad'),
            ),
            SizedBox(height: 15),
            ElevatedButton(
              onPressed: () {
                Navigator.push(
                  context,
                  MaterialPageRoute(builder: (context) => Resumen()),
                );
              },
              child: Text('Ver Resumen'),
            ),
          ],
        ),
      ),
    );
  }
}

class Aprendices extends StatefulWidget {
  @override
  State<Aprendices> createState() => _AprendicesState();
}

class _AprendicesState extends State<Aprendices> {
  List<Aprendiz> aprendices = [
    Aprendiz(nombre: 'Juan Pérez', ficha: '3203082', estado: 'asistió'),
    Aprendiz(nombre: 'María García', ficha: '3203082', estado: 'tarde'),
    Aprendiz(nombre: 'Carlos López', ficha: '3203082', estado: 'no_asistió'),
    Aprendiz(nombre: 'Laura Martínez', ficha: '3203082', estado: 'asistió'),
    Aprendiz(nombre: 'Ana Rodríguez', ficha: '3203082', estado: 'asistió'),
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text('Aprendices'),
        backgroundColor: Colors.blue,
      ),
      body: ListView.builder(
        itemCount: aprendices.length,
        itemBuilder: (context, index) {
          Aprendiz aprendiz = aprendices[index];
          Color color = aprendiz.estado == 'asistió'
              ? Colors.green
              : aprendiz.estado == 'tarde'
                  ? Colors.orange
                  : Colors.red;
          IconData icono = aprendiz.estado == 'asistió'
              ? Icons.check_circle
              : aprendiz.estado == 'tarde'
                  ? Icons.schedule
                  : Icons.cancel;

          return Card(
            margin: EdgeInsets.all(10),
            child: ListTile(
              leading: Icon(icono, color: color),
              title: Text(aprendiz.nombre),
              subtitle: Text('Ficha: ${aprendiz.ficha}'),
              trailing: Container(
                padding: EdgeInsets.symmetric(horizontal: 10, vertical: 5),
                decoration: BoxDecoration(
                  color: color,
                  borderRadius: BorderRadius.circular(15),
                ),
                child: Text(
                  aprendiz.estado == 'asistió'
                      ? 'Asistió'
                      : aprendiz.estado == 'tarde'
                          ? 'Tarde'
                          : 'No asistió',
                  style: TextStyle(color: Colors.white, fontSize: 12),
                ),
              ),
            ),
          );
        },
      ),
    );
  }
}

class Formulario extends StatefulWidget {
  @override
  State<Formulario> createState() => _FormularioState();
}

class _FormularioState extends State<Formulario> {
  final _formKey = GlobalKey<FormState>();
  TextEditingController nombre = TextEditingController();
  TextEditingController fecha = TextEditingController();
  TextEditingController motivo = TextEditingController();
  TextEditingController instructor = TextEditingController();
  List<Novedad> novedades = [];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text('Reportar Novedad'),
        backgroundColor: Colors.blue,
      ),
      body: SingleChildScrollView(
        padding: EdgeInsets.all(20),
        child: Form(
          key: _formKey,
          child: Column(
            children: [
              TextFormField(
                controller: nombre,
                decoration: InputDecoration(
                  labelText: 'Nombre del aprendiz',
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
                controller: fecha,
                decoration: InputDecoration(
                  labelText: 'Fecha',
                  border: OutlineInputBorder(),
                  prefixIcon: Icon(Icons.calendar_today),
                ),
                readOnly: true,
                onTap: () async {
                  DateTime? date = await showDatePicker(
                    context: context,
                    initialDate: DateTime.now(),
                    firstDate: DateTime(2024),
                    lastDate: DateTime.now(),
                  );
                  if (date != null) {
                    fecha.text = '${date.day}/${date.month}/${date.year}';
                  }
                },
                validator: (value) {
                  if (value == null || value.isEmpty) {
                    return 'La fecha es obligatoria';
                  }
                  return null;
                },
              ),
              SizedBox(height: 15),
              TextFormField(
                controller: motivo,
                decoration: InputDecoration(
                  labelText: 'Motivo',
                  border: OutlineInputBorder(),
                  prefixIcon: Icon(Icons.description),
                ),
                maxLines: 3,
                validator: (value) {
                  if (value == null || value.isEmpty) {
                    return 'El motivo es obligatorio';
                  }
                  if (value.length < 10) {
                    return 'Mínimo 10 caracteres';
                  }
                  return null;
                },
              ),
              SizedBox(height: 15),
              TextFormField(
                controller: instructor,
                decoration: InputDecoration(
                  labelText: 'Instructor',
                  border: OutlineInputBorder(),
                  prefixIcon: Icon(Icons.school),
                ),
                validator: (value) {
                  if (value == null || value.isEmpty) {
                    return 'El instructor es obligatorio';
                  }
                  return null;
                },
              ),
              SizedBox(height: 20),
              ElevatedButton(
                onPressed: () {
                  if (_formKey.currentState!.validate()) {
                    novedades.add(Novedad(
                      nombre: nombre.text,
                      fecha: fecha.text,
                      motivo: motivo.text,
                      instructor: instructor.text,
                    ));
                    nombre.clear();
                    fecha.clear();
                    motivo.clear();
                    instructor.clear();
                    ScaffoldMessenger.of(context).showSnackBar(
                      SnackBar(content: Text('Novedad reportada')),
                    );
                  }
                },
                child: Text('Reportar'),
              ),
              SizedBox(height: 30),
              if (novedades.isNotEmpty)
                Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text('Novedades:', style: TextStyle(fontWeight: FontWeight.bold)),
                    SizedBox(height: 10),
                    ...novedades.map((nov) => Card(
                          child: Padding(
                            padding: EdgeInsets.all(10),
                            child: Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                Text('${nov.nombre} - ${nov.fecha}'),
                                Text('Motivo: ${nov.motivo}'),
                                Text('Instructor: ${nov.instructor}'),
                              ],
                            ),
                          ),
                        )),
                  ],
                ),
            ],
          ),
        ),
      ),
    );
  }
}

class Resumen extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text('Resumen'),
        backgroundColor: Colors.blue,
      ),
      body: SingleChildScrollView(
        padding: EdgeInsets.all(20),
        child: Column(
          children: [
            Container(
              padding: EdgeInsets.all(20),
              decoration: BoxDecoration(
                color: Colors.blue.shade50,
                borderRadius: BorderRadius.circular(10),
              ),
              child: Column(
                children: [
                  Text('Asistencia del Día', style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold)),
                  SizedBox(height: 20),
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                    children: [
                      tarjeta('Asistieron', '8', Colors.green),
                      tarjeta('Tarde', '3', Colors.orange),
                      tarjeta('No Asistieron', '2', Colors.red),
                    ],
                  ),
                ],
              ),
            ),
            SizedBox(height: 30),
            Card(
              child: Padding(
                padding: EdgeInsets.all(15),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text('Estadísticas', style: TextStyle(fontWeight: FontWeight.bold, fontSize: 16)),
                    SizedBox(height: 10),
                    fila('Total de aprendices', '13'),
                    fila('Presentes', '8'),
                    fila('Retardos', '3'),
                    fila('Inasistencias', '2'),
                  ],
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget tarjeta(String titulo, String cantidad, Color color) {
    return Container(
      padding: EdgeInsets.all(15),
      decoration: BoxDecoration(
        color: color,
        borderRadius: BorderRadius.circular(10),
      ),
      child: Column(
        children: [
          Text(cantidad, style: TextStyle(fontSize: 24, fontWeight: FontWeight.bold, color: Colors.white)),
          Text(titulo, style: TextStyle(color: Colors.white, fontSize: 12)),
        ],
      ),
    );
  }

  Widget fila(String titulo, String valor) {
    return Padding(
      padding: EdgeInsets.symmetric(vertical: 5),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Text(titulo),
          Text(valor, style: TextStyle(fontWeight: FontWeight.bold)),
        ],
      ),
    );
  }
}
