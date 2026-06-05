import 'package:flutter/material.dart';

void main() {
  runApp(const EventosApp());
}

class EventosApp extends StatelessWidget {
  const EventosApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'Eventos Académicos',
      theme: ThemeData(
        primarySwatch: Colors.indigo,
      ),
      home: const MenuPrincipal(),
    );
  }
}



class MenuPrincipal extends StatelessWidget {
  const MenuPrincipal({super.key});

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
      appBar: AppBar(
        title: const Text("Eventos Académicos"),
        backgroundColor: Colors.indigo,
        foregroundColor: Colors.white,
      ),
      body: Padding(
        padding: const EdgeInsets.all(20),
        child: Column(
          children: [
            const Icon(
              Icons.event,
              size: 100,
              color: Colors.indigo,
            ),
            const SizedBox(height: 15),
            const Text(
              "Bienvenido",
              style: TextStyle(
                fontSize: 28,
                fontWeight: FontWeight.bold,
              ),
            ),
            const SizedBox(height: 30),

            Card(
              child: ListTile(
                leading: const Icon(Icons.list, color: Colors.blue),
                title: const Text("Ver eventos"),
                trailing: const Icon(Icons.arrow_forward_ios),
                onTap: () {
                  abrirPantalla(
                    context,
                    const ListaEventosScreen(),
                  );
                },
              ),
            ),

            Card(
              child: ListTile(
                leading: const Icon(Icons.app_registration,
                    color: Colors.green),
                title: const Text("Inscribirse"),
                trailing: const Icon(Icons.arrow_forward_ios),
                onTap: () {
                  abrirPantalla(
                    context,
                    const FormularioScreen(),
                  );
                },
              ),
            ),
          ],
        ),
      ),
    );
  }
}



class ListaEventosScreen extends StatelessWidget {
  const ListaEventosScreen({super.key});

  final List<Map<String, String>> eventos = const [
    {
      "nombre": "Hackathon ADSO",
      "fecha": "15/06/2026",
      "lugar": "Auditorio Principal",
      "duracion": "8 horas",
      "tipo": "Tecnología"
    },
    {
      "nombre": "Seminario de IA",
      "fecha": "20/06/2026",
      "lugar": "Sala Multimedia",
      "duracion": "4 horas",
      "tipo": "Investigación"
    },
    {
      "nombre": "Feria de Proyectos",
      "fecha": "25/06/2026",
      "lugar": "Plaza Central",
      "duracion": "6 horas",
      "tipo": "Exposición"
    },
    {
      "nombre": "Taller Flutter",
      "fecha": "28/06/2026",
      "lugar": "Laboratorio 2",
      "duracion": "5 horas",
      "tipo": "Desarrollo"
    },
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text("Lista de Eventos"),
        backgroundColor: Colors.blue,
        foregroundColor: Colors.white,
      ),
      body: ListView.builder(
        padding: const EdgeInsets.all(12),
        itemCount: eventos.length,
        itemBuilder: (context, index) {
          final evento = eventos[index];

          return Card(
            elevation: 4,
            margin: const EdgeInsets.only(bottom: 12),
            child: ListTile(
              leading: const Icon(
                Icons.event_available,
                color: Colors.blue,
                size: 40,
              ),
              title: Text(
                evento["nombre"]!,
                style: const TextStyle(
                  fontWeight: FontWeight.bold,
                ),
              ),
              subtitle: Text(
                  "${evento["fecha"]} - ${evento["lugar"]}"),
              trailing: const Icon(Icons.arrow_forward_ios),
              onTap: () {
                Navigator.push(
                  context,
                  MaterialPageRoute(
                    builder: (context) =>
                        DetalleEventoScreen(evento: evento),
                  ),
                );
              },
            ),
          );
        },
      ),
    );
  }
}



class DetalleEventoScreen extends StatelessWidget {
  final Map<String, String> evento;

  const DetalleEventoScreen({
    super.key,
    required this.evento,
  });

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text("Detalle del Evento"),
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
                  Icons.event_note,
                  size: 90,
                  color: Colors.orange,
                ),
                const SizedBox(height: 15),

                Text(
                  evento["nombre"]!,
                  textAlign: TextAlign.center,
                  style: const TextStyle(
                    fontSize: 24,
                    fontWeight: FontWeight.bold,
                  ),
                ),

                const SizedBox(height: 20),

                ListTile(
                  leading: const Icon(Icons.calendar_month),
                  title: Text(evento["fecha"]!),
                ),

                ListTile(
                  leading: const Icon(Icons.location_on),
                  title: Text(evento["lugar"]!),
                ),

                ListTile(
                  leading: const Icon(Icons.timer),
                  title: Text(evento["duracion"]!),
                ),

                ListTile(
                  leading: const Icon(Icons.category),
                  title: Text(evento["tipo"]!),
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

class FormularioScreen extends StatefulWidget {
  const FormularioScreen({super.key});

  @override
  State<FormularioScreen> createState() =>
      _FormularioScreenState();
}

class _FormularioScreenState
    extends State<FormularioScreen> {

  final formKey = GlobalKey<FormState>();

  final nombreController = TextEditingController();
  final correoController = TextEditingController();
  final documentoController = TextEditingController();
  final programaController = TextEditingController();

  String mensaje = "";

  bool validarCorreo(String correo) {
    return correo.contains("@") &&
        correo.contains(".");
  }

  void registrar() {
    if (formKey.currentState!.validate()) {
      setState(() {
        mensaje =
            "Inscripción realizada correctamente para ${nombreController.text}";
      });
    }
  }

  @override
  void dispose() {
    nombreController.dispose();
    correoController.dispose();
    documentoController.dispose();
    programaController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text("Inscripción"),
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
                Icons.app_registration,
                size: 90,
                color: Colors.green,
              ),

              const SizedBox(height: 20),

              TextFormField(
                controller: nombreController,
                decoration: const InputDecoration(
                  labelText: "Nombre",
                  border: OutlineInputBorder(),
                  prefixIcon: Icon(Icons.person),
                ),
                validator: (value) {
                  if (value == null || value.isEmpty) {
                    return "Nombre obligatorio";
                  }
                  return null;
                },
              ),

              const SizedBox(height: 15),

              TextFormField(
                controller: correoController,
                decoration: const InputDecoration(
                  labelText: "Correo",
                  border: OutlineInputBorder(),
                  prefixIcon: Icon(Icons.email),
                ),
                validator: (value) {
                  if (value == null || value.isEmpty) {
                    return "Correo obligatorio";
                  }

                  if (!validarCorreo(value)) {
                    return "Correo inválido";
                  }

                  return null;
                },
              ),

              const SizedBox(height: 15),

              TextFormField(
                controller: documentoController,
                decoration: const InputDecoration(
                  labelText: "Documento",
                  border: OutlineInputBorder(),
                  prefixIcon: Icon(Icons.badge),
                ),
                validator: (value) {
                  if (value == null || value.isEmpty) {
                    return "Documento obligatorio";
                  }

                  if (value.length < 6) {
                    return "Mínimo 6 caracteres";
                  }

                  return null;
                },
              ),

              const SizedBox(height: 15),

              TextFormField(
                controller: programaController,
                decoration: const InputDecoration(
                  labelText: "Programa de formación",
                  border: OutlineInputBorder(),
                  prefixIcon: Icon(Icons.school),
                ),
                validator: (value) {
                  if (value == null || value.isEmpty) {
                    return "Campo obligatorio";
                  }
                  return null;
                },
              ),

              const SizedBox(height: 20),

              ElevatedButton(
                onPressed: registrar,
                child: const Text("Inscribirse"),
              ),

              const SizedBox(height: 20),

              if (mensaje.isNotEmpty)
                Container(
                  width: double.infinity,
                  padding: const EdgeInsets.all(15),
                  decoration: BoxDecoration(
                    color: Colors.green.shade100,
                    borderRadius:
                        BorderRadius.circular(12),
                  ),
                  child: Text(
                    mensaje,
                    textAlign: TextAlign.center,
                  ),
                )
            ],
          ),
        ),
      ),
    );
  }
}