import 'package:flutter/material.dart';

void main() {
  runApp(const ProyectoApp());
}

class ProyectoApp extends StatelessWidget {
  const ProyectoApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'Seguimiento de Proyectos',
      theme: ThemeData(primarySwatch: Colors.indigo),
      home: const DashboardScreen(),
    );
  }
}

class DashboardScreen extends StatelessWidget {
  const DashboardScreen({super.key});

  void abrirPantalla(BuildContext context, Widget pantalla) {
    Navigator.push(
      context,
      MaterialPageRoute(
        builder: (context) => pantalla,
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SafeArea(
        child: SingleChildScrollView(
          child: Column(
            children: [
              Container(
                width: double.infinity,
                padding: const EdgeInsets.all(25),
                decoration: const BoxDecoration(
                  color: Colors.indigo,
                  borderRadius: BorderRadius.only(
                    bottomLeft: Radius.circular(30),
                    bottomRight: Radius.circular(30),
                  ),
                ),
                child: Column(
                  children: const [
                    Icon(
                      Icons.engineering,
                      size: 80,
                      color: Colors.white,
                    ),
                    SizedBox(height: 10),
                    Text(
                      "Seguimiento de Proyectos",
                      style: TextStyle(
                        color: Colors.white,
                        fontSize: 26,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                  ],
                ),
              ),

              const SizedBox(height: 20),

              Padding(
                padding: const EdgeInsets.all(15),
                child: Column(
                  children: [

                    Card(
                      child: ListTile(
                        leading: const Icon(
                          Icons.list_alt,
                          color: Colors.blue,
                        ),
                        title: const Text("Ver proyectos"),
                        trailing:
                            const Icon(Icons.arrow_forward_ios),
                        onTap: () {
                          abrirPantalla(
                            context,
                            const ProyectosScreen(),
                          );
                        },
                      ),
                    ),

                    Card(
                      child: ListTile(
                        leading: const Icon(
                          Icons.edit_document,
                          color: Colors.green,
                        ),
                        title: const Text("Reportar avance"),
                        trailing:
                            const Icon(Icons.arrow_forward_ios),
                        onTap: () {
                          abrirPantalla(
                            context,
                            const ReporteScreen(),
                          );
                        },
                      ),
                    ),

                    Card(
                      child: ListTile(
                        leading: const Icon(
                          Icons.lightbulb,
                          color: Colors.orange,
                        ),
                        title:
                            const Text("Recomendaciones"),
                        trailing:
                            const Icon(Icons.arrow_forward_ios),
                        onTap: () {
                          abrirPantalla(
                            context,
                            const RecomendacionesScreen(),
                          );
                        },
                      ),
                    ),
                  ],
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

// ================= LISTA DE PROYECTOS =================

class ProyectosScreen extends StatelessWidget {
  const ProyectosScreen({super.key});

  final List<Map<String, dynamic>> proyectos = const [
    {
      "nombre": "Sistema de Biblioteca",
      "equipo": "Equipo A",
      "avance": "80%",
      "estado": "En desarrollo",
      "entrega": "20/06/2026"
    },
    {
      "nombre": "App de Turismo",
      "equipo": "Equipo B",
      "avance": "60%",
      "estado": "En revisión",
      "entrega": "25/06/2026"
    },
    {
      "nombre": "Control de Inventario",
      "equipo": "Equipo C",
      "avance": "90%",
      "estado": "Finalizando",
      "entrega": "30/06/2026"
    },
    {
      "nombre": "Eventos Académicos",
      "equipo": "Equipo D",
      "avance": "40%",
      "estado": "Iniciando",
      "entrega": "05/07/2026"
    },
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text("Proyectos"),
        backgroundColor: Colors.blue,
        foregroundColor: Colors.white,
      ),
      body: ListView.builder(
        padding: const EdgeInsets.all(15),
        itemCount: proyectos.length,
        itemBuilder: (context, index) {

          final proyecto = proyectos[index];

          return Card(
            elevation: 4,
            margin: const EdgeInsets.only(bottom: 12),
            child: ListTile(
              leading: const Icon(
                Icons.folder,
                color: Colors.blue,
                size: 40,
              ),
              title: Text(
                proyecto["nombre"],
                style: const TextStyle(
                  fontWeight: FontWeight.bold,
                ),
              ),
              subtitle: Text(
                "Equipo: ${proyecto["equipo"]}\nAvance: ${proyecto["avance"]}",
              ),
              trailing: Column(
                mainAxisAlignment:
                    MainAxisAlignment.center,
                children: [
                  Text(proyecto["estado"]),
                ],
              ),
            ),
          );
        },
      ),
    );
  }
}

// ================= FORMULARIO =================

class ReporteScreen extends StatefulWidget {
  const ReporteScreen({super.key});

  @override
  State<ReporteScreen> createState() =>
      _ReporteScreenState();
}

class _ReporteScreenState extends State<ReporteScreen> {

  final GlobalKey<FormState> formKey =
      GlobalKey<FormState>();

  final nombreController =
      TextEditingController();

  final avanceController =
      TextEditingController();

  final dificultadController =
      TextEditingController();

  final mejoraController =
      TextEditingController();

  String resultado = "";

  void guardarReporte() {
    if (formKey.currentState!.validate()) {
      setState(() {
        resultado =
            "Reporte registrado correctamente.";
      });
    }
  }

  @override
  void dispose() {
    nombreController.dispose();
    avanceController.dispose();
    dificultadController.dispose();
    mejoraController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {

    return Scaffold(
      appBar: AppBar(
        title: const Text("Reporte de Avance"),
        backgroundColor: Colors.green,
        foregroundColor: Colors.white,
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(20),
        child: Form(
          key: formKey,
          child: Column(
            children: [

              const Icon(
                Icons.edit_document,
                size: 90,
                color: Colors.green,
              ),

              const SizedBox(height: 20),

              TextFormField(
                controller: nombreController,
                decoration: const InputDecoration(
                  labelText: "Nombre del proyecto",
                  border: OutlineInputBorder(),
                ),
                validator: (value) {
                  if (value == null ||
                      value.isEmpty) {
                    return "Campo obligatorio";
                  }
                  return null;
                },
              ),

              const SizedBox(height: 15),

              TextFormField(
                controller: avanceController,
                decoration: const InputDecoration(
                  labelText: "Avance actual",
                  border: OutlineInputBorder(),
                ),
                validator: (value) {
                  if (value == null ||
                      value.isEmpty) {
                    return "Debe escribir el avance";
                  }
                  return null;
                },
              ),

              const SizedBox(height: 15),

              TextFormField(
                controller: dificultadController,
                maxLines: 3,
                decoration: const InputDecoration(
                  labelText:
                      "Dificultad encontrada",
                  border: OutlineInputBorder(),
                ),
                validator: (value) {
                  if (value == null ||
                      value.length < 10) {
                    return "Mínimo 10 caracteres";
                  }
                  return null;
                },
              ),

              const SizedBox(height: 15),

              TextFormField(
                controller: mejoraController,
                maxLines: 3,
                decoration: const InputDecoration(
                  labelText: "Acción de mejora",
                  border: OutlineInputBorder(),
                ),
                validator: (value) {
                  if (value == null ||
                      value.length < 10) {
                    return "Mínimo 10 caracteres";
                  }
                  return null;
                },
              ),

              const SizedBox(height: 20),

              ElevatedButton(
                onPressed: guardarReporte,
                child: const Text(
                  "Guardar reporte",
                ),
              ),

              const SizedBox(height: 20),

              if (resultado.isNotEmpty)
                Container(
                  width: double.infinity,
                  padding: const EdgeInsets.all(15),
                  decoration: BoxDecoration(
                    color: Colors.green.shade100,
                    borderRadius:
                        BorderRadius.circular(15),
                  ),
                  child: Text(
                    resultado,
                    textAlign: TextAlign.center,
                  ),
                ),
            ],
          ),
        ),
      ),
    );
  }
}

// ================= RECOMENDACIONES =================

class RecomendacionesScreen extends StatelessWidget {
  const RecomendacionesScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text("Recomendaciones"),
        backgroundColor: Colors.orange,
        foregroundColor: Colors.white,
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(20),
        child: Card(
          elevation: 5,
          child: Padding(
            padding: const EdgeInsets.all(20),
            child: Column(
              children: [

                const Icon(
                  Icons.lightbulb,
                  color: Colors.orange,
                  size: 90,
                ),

                const SizedBox(height: 20),

                const Text(
                  "Consejos para mejorar el avance de los proyectos",
                  textAlign: TextAlign.center,
                  style: TextStyle(
                    fontSize: 22,
                    fontWeight: FontWeight.bold,
                  ),
                ),

                const SizedBox(height: 20),

                const ListTile(
                  leading: Icon(Icons.check),
                  title: Text(
                      "Actualizar avances semanalmente"),
                ),

                const ListTile(
                  leading: Icon(Icons.check),
                  title: Text(
                      "Registrar dificultades oportunamente"),
                ),

                const ListTile(
                  leading: Icon(Icons.check),
                  title: Text(
                      "Documentar las mejoras realizadas"),
                ),

                const ListTile(
                  leading: Icon(Icons.check),
                  title: Text(
                      "Mantener comunicación con el equipo"),
                ),

                const SizedBox(height: 20),

                ElevatedButton(
                  onPressed: () {
                    Navigator.pop(context);
                  },
                  child: const Text("Regresar"),
                )
              ],
            ),
          ),
        ),
      ),
    );
  }
}