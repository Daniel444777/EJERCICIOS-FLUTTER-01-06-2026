import 'package:flutter/material.dart';
import 'package:flutter/services.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      home: PeliFav(),
    );
  }
}





//primer ejercicio 
class ContadorAsistente extends StatelessWidget {
  const ContadorAsistente({super.key});

  @override
  Widget build(BuildContext context) {
    return const MaterialApp(
      debugShowCheckedModeBanner: false,
      home: AsistenciaScreen(),
    );
  }
}

class AsistenciaScreen extends StatefulWidget {
  const AsistenciaScreen({super.key});

  @override
  State<AsistenciaScreen> createState() => _AsistenciaScreenState();
}

class _AsistenciaScreenState extends State<AsistenciaScreen> {
  int asistentes = 0;

  void ingresoPersona() {
    setState(() {
      asistentes++;
    });
  }

  void salidaPersona() {
    setState(() {
      if (asistentes > 0) {
        asistentes--;
      }
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text("Contador de Asistencia"),
        backgroundColor: Colors.blue,
        foregroundColor: Colors.white,
      ),
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            const Text(
              "Evento de Tecnología 2026",
              style: TextStyle(
                fontSize: 24,
                fontWeight: FontWeight.bold,
              ),
            ),

            const SizedBox(height: 30),

            const Text(
              "Número actual de asistentes",
              style: TextStyle(fontSize: 18),
            ),

            const SizedBox(height: 10),

            Text(
              "$asistentes",
              style: const TextStyle(
                fontSize: 50,
                fontWeight: FontWeight.bold,
              ),
            ),

            const SizedBox(height: 30),

            ElevatedButton(
              onPressed: ingresoPersona,
              child: const Text("Ingresó persona"),
            ),

            const SizedBox(height: 15),

            ElevatedButton(
              onPressed: salidaPersona,
              child: const Text("Salió persona"),
            ),
          ],
        ),
      ),
    );
  }
}



//segundo ejercicio
class SelectorColor extends StatelessWidget {
  const SelectorColor({super.key});

  @override
  Widget build(BuildContext context) {
    return const MaterialApp(
      debugShowCheckedModeBanner: false,
      home: SelectorColorScreen(),
    );
  }
}

class SelectorColorScreen extends StatefulWidget {
  const SelectorColorScreen({super.key});

  @override
  State<SelectorColorScreen> createState() => _SelectorColorScreenState();
}

class _SelectorColorScreenState extends State<SelectorColorScreen> {

  Color colorFondo = Colors.white;

  void cambiarAzul() {
    setState(() {
      colorFondo = Colors.blue;
    });
  }

  void cambiarVerde() {
    setState(() {
      colorFondo = Colors.green;
    });
  }

  void cambiarNaranja() {
    setState(() {
      colorFondo = Colors.orange;
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: colorFondo,

      appBar: AppBar(
        title: const Text("Selector de color"),
        backgroundColor: Colors.black87,
        foregroundColor: Colors.white,
      ),

      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [

            const Text(
              "¡Cambia el color del fondo!",
              style: TextStyle(
                fontSize: 24,
                fontWeight: FontWeight.bold,
              ),
            ),

            const SizedBox(height: 30),

            ElevatedButton(
              onPressed: cambiarAzul,
              child: const Text("Azul"),
            ),

            const SizedBox(height: 10),

            ElevatedButton(
              onPressed: cambiarVerde,
              child: const Text("Verde"),
            ),

            const SizedBox(height: 10),

            ElevatedButton(
              onPressed: cambiarNaranja,
              child: const Text("Naranja"),
            ),
          ],
        ),
      ),
    );
  }
}


//tercer ejemplo

class RegistroTareas extends StatelessWidget {
  const RegistroTareas({super.key});

  @override
  Widget build(BuildContext context) {
    return const MaterialApp(
      debugShowCheckedModeBanner: false,
      home: TareasScreen(),
    );
  }
}

class TareasScreen extends StatefulWidget {
  const TareasScreen({super.key});

  @override
  State<TareasScreen> createState() => _TareasScreenState();
}

class _TareasScreenState extends State<TareasScreen> {

  final TextEditingController tareaController = TextEditingController();

  List<String> tareas = [];

  void agregarTarea() {

    String nuevaTarea = tareaController.text.trim();

    if (nuevaTarea.isNotEmpty) {

      setState(() {
        tareas.add(nuevaTarea);
      });

      tareaController.clear();
    }
  }

  @override
  void dispose() {
    tareaController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {

    return Scaffold(
      appBar: AppBar(
        title: const Text("Registro rápido de tareas"),
        backgroundColor: Colors.green,
        foregroundColor: Colors.white,
      ),

      body: Padding(
        padding: const EdgeInsets.all(16),

        child: Column(
          children: [

            TextField(
              controller: tareaController,
              decoration: const InputDecoration(
                labelText: "Escribe una tarea",
                border: OutlineInputBorder(),
                prefixIcon: Icon(Icons.task),
              ),
            ),

            const SizedBox(height: 15),

            ElevatedButton(
              onPressed: agregarTarea,
              child: const Text("Agregar"),
            ),

            const SizedBox(height: 20),

            Expanded(
              child: ListView.builder(
                itemCount: tareas.length,

                itemBuilder: (context, index) {
                  return Card(
                    child: ListTile(
                      leading: const Icon(Icons.check_circle),
                      title: Text(tareas[index]),
                    ),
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

//ejercicio 4

class SimuladorTemp extends StatelessWidget {
  const SimuladorTemp({super.key});

  @override
  Widget build(BuildContext context) {
    return const MaterialApp(
      debugShowCheckedModeBanner: false,
      home: TemperaturaScreen(),
    );
  }
}

class TemperaturaScreen extends StatefulWidget {
  const TemperaturaScreen({super.key});

  @override
  State<TemperaturaScreen> createState() => _TemperaturaScreenState();
}

class _TemperaturaScreenState extends State<TemperaturaScreen> {

  int temperatura = 20;

  void aumentarTemperatura() {
    setState(() {
      temperatura++;
    });
  }

  void disminuirTemperatura() {
    setState(() {
      temperatura--;
    });
  }

  String obtenerMensaje() {

    if (temperatura < 18) {
      return " Frío";
    } else if (temperatura <= 25) {
      return " Agradable";
    } else {
      return " Caluroso";
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text("Simulador de temperatura"),
        backgroundColor: Colors.red,
        foregroundColor: Colors.white,
      ),

      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [

            const Text(
              "Temperatura de la habitación",
              style: TextStyle(
                fontSize: 24,
                fontWeight: FontWeight.bold,
              ),
            ),

            const SizedBox(height: 20),

            Text(
              "$temperatura°C",
              style: const TextStyle(
                fontSize: 50,
                fontWeight: FontWeight.bold,
              ),
            ),

            const SizedBox(height: 20),

            Text(
              obtenerMensaje(),
              style: const TextStyle(
                fontSize: 28,
                fontWeight: FontWeight.bold,
              ),
            ),

            const SizedBox(height: 30),

            Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [

                ElevatedButton(
                  onPressed: disminuirTemperatura,
                  child: const Text("-"),
                ),

                const SizedBox(width: 20),

                ElevatedButton(
                  onPressed: aumentarTemperatura,
                  child: const Text("+"),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}

//ejerccicio 5

class PeliFav extends StatelessWidget {
  const PeliFav({super.key});

  @override
  Widget build(BuildContext context) {
    return const MaterialApp(
      debugShowCheckedModeBanner: false,
      home: PeliculasScreen(),
    );
  }
}

class PeliculasScreen extends StatefulWidget {
  const PeliculasScreen({super.key});

  @override
  State<PeliculasScreen> createState() => _PeliculasScreenState();
}

class _PeliculasScreenState extends State<PeliculasScreen> {

  List<Map<String, dynamic>> peliculas = [
    {"nombre": "Avatar", "favorita": false},
    {"nombre": "Interestelar", "favorita": false},
    {"nombre": "Titanic", "favorita": false},
    {"nombre": "Minecraft Movie", "favorita": false},
    {"nombre": "Deadpool", "favorita": false},
  ];

  void cambiarFavorito(int index) {
    setState(() {
      peliculas[index]["favorita"] =
          !peliculas[index]["favorita"];
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text("Catálogo de películas favoritas"),
        backgroundColor: Colors.red,
        foregroundColor: Colors.white,
      ),

      body: ListView.builder(
        itemCount: peliculas.length,

        itemBuilder: (context, index) {
          return ListTile(

            title: Text(
              peliculas[index]["nombre"],
            ),

            trailing: IconButton(
              onPressed: () {
                cambiarFavorito(index);
              },

              icon: Icon(
                peliculas[index]["favorita"]
                    ? Icons.favorite
                    : Icons.favorite_border,

                color: peliculas[index]["favorita"]
                    ? Colors.red
                    : Colors.grey,
              ),
            ),
          );
        },
      ),
    );
  }
}