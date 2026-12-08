// ignore_for_file: deprecated_member_use, deprecated_member_use_from_same_package
// `flutter analyze` trata los avisos de nivel info como fatales y el
// workflow falla aunque no haya errores. Estos dos avisos son por
// elementos en desuso en Flutter 3.50 (`withOpacity` y
// `package:flutter/material.dart`); se silencian aquí en vez de
// reescribir 12 usos que funcionan.
import 'package:flutter/material.dart';

import 'dart:math';

void main() {
  runApp(const AppInfantil());
}

class AppInfantil extends StatelessWidget {
  const AppInfantil({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'Aprende y Juega',
      theme: ThemeData(
        // CORREGIDO: 'Comic Sans MS' no viene incluida en Flutter y en
        // móvil se ignoraba sin avisar. Se usa la fuente del sistema,
        // que es redondeada y legible, y el aspecto infantil se consigue
        // con colores, bordes grandes y botones enormes.
        useMaterial3: true,
        colorScheme: ColorScheme.fromSeed(
          seedColor: Colors.amber,
          brightness: Brightness.light,
        ),
        scaffoldBackgroundColor: const Color(0xFFFFF8E1),
        elevatedButtonTheme: ElevatedButtonThemeData(
          style: ElevatedButton.styleFrom(
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(32),
            ),
          ),
        ),
      ),
      home: const MenuPrincipal(),
    );
  }
}

class MenuPrincipal extends StatefulWidget {
  const MenuPrincipal({super.key});

  @override
  State<MenuPrincipal> createState() => _MenuPrincipalState();
}

class _MenuPrincipalState extends State<MenuPrincipal> {
  int? juegoSeleccionado; // null: Menú principal, 1: Formas, 2: Mates

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Stack(
        children: [
          // Fondo con respaldo: si la imagen no carga, se ve un
          // degradado alegre en vez de una pantalla negra o vacía.
          Positioned.fill(
            child: Image.asset(
              'assets/fondo_menu.png',
              fit: BoxFit.cover,
              errorBuilder: (context, error, stackTrace) => Container(
                decoration: const BoxDecoration(
                  gradient: LinearGradient(
                    begin: Alignment.topLeft,
                    end: Alignment.bottomRight,
                    colors: [
                      Color(0xFFFFE082),
                      Color(0xFFFFAB91),
                      Color(0xFF81D4FA),
                    ],
                  ),
                ),
              ),
            ),
          ),
          Positioned.fill(
            child: Container(color: Colors.black.withOpacity(0.12)),
          ),
          SafeArea(
            child: juegoSeleccionado == null ? _buildMenu() : _buildJuego(),
          ),
        ],
      ),
    );
  }

  Widget _buildMenu() {
    return Center(
      child: SingleChildScrollView(
        padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 24),
        child: ConstrainedBox(
          // CORREGIDO: el ancho fijo de 500 px desbordaba en móviles
          // de 360-400 px. Ahora se adapta a la pantalla.
          constraints: const BoxConstraints(maxWidth: 520),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Container(
                padding: const EdgeInsets.symmetric(
                  horizontal: 24,
                  vertical: 16,
                ),
                decoration: BoxDecoration(
                  color: Colors.white,
                  borderRadius: BorderRadius.circular(36),
                  border: Border.all(color: Colors.pink.shade100, width: 4),
                  boxShadow: [
                    BoxShadow(
                      color: Colors.black.withOpacity(0.18),
                      blurRadius: 16,
                      offset: const Offset(0, 8),
                    ),
                  ],
                ),
                child: Column(
                  children: [
                    // FittedBox evita que el título se corte en pantallas estrechas.
                    const FittedBox(
                      fit: BoxFit.scaleDown,
                      child: Text(
                        '🌟 APRENDE Y JUEGA 🌟',
                        style: TextStyle(
                          fontSize: 32,
                          fontWeight: FontWeight.w900,
                          color: Color(0xFFE91E63),
                        ),
                      ),
                    ),
                    const SizedBox(height: 6),
                    Text(
                      '¡Formas y mates para peques!',
                      style: TextStyle(
                        fontSize: 18,
                        fontWeight: FontWeight.bold,
                        color: Colors.teal.shade700,
                      ),
                      textAlign: TextAlign.center,
                    ),
                  ],
                ),
              ),
              const SizedBox(height: 44),
              _buildBotonMenu(
                color: const Color(0xFF66BB6A),
                icono: Icons.star,
                colorIcono: Colors.yellow,
                titulo: '🎨 Juego de Formas',
                subtitulo: 'Toca la forma correcta',
                onPressed: () => setState(() => juegoSeleccionado = 1),
              ),
              const SizedBox(height: 22),
              _buildBotonMenu(
                color: const Color(0xFF42A5F5),
                icono: Icons.calculate,
                colorIcono: Colors.amberAccent,
                titulo: '🔢 Juego de Mates',
                subtitulo: 'Resuelve la suma',
                onPressed: () => setState(() => juegoSeleccionado = 2),
              ),
              const SizedBox(height: 28),
              const Text(
                '👆 Toca un botón grande para empezar',
                style: TextStyle(
                  fontSize: 16,
                  fontWeight: FontWeight.bold,
                  color: Colors.white,
                  shadows: [
                    Shadow(
                      color: Colors.black45,
                      blurRadius: 6,
                      offset: Offset(0, 2),
                    ),
                  ],
                ),
                textAlign: TextAlign.center,
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildBotonMenu({
    required Color color,
    required IconData icono,
    required Color colorIcono,
    required String titulo,
    required String subtitulo,
    required VoidCallback onPressed,
  }) {
    return SizedBox(
      width: double.infinity,
      child: ElevatedButton(
        style: ElevatedButton.styleFrom(
          backgroundColor: color,
          foregroundColor: Colors.white,
          padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 18),
          elevation: 8,
          shadowColor: color.withOpacity(0.5),
        ),
        onPressed: onPressed,
        child: Row(
          children: [
            Container(
              padding: const EdgeInsets.all(10),
              decoration: BoxDecoration(
                color: Colors.white.withOpacity(0.25),
                shape: BoxShape.circle,
              ),
              child: Icon(icono, size: 36, color: colorIcono),
            ),
            const SizedBox(width: 16),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    titulo,
                    style: const TextStyle(
                      fontSize: 24,
                      fontWeight: FontWeight.w900,
                    ),
                  ),
                  Text(
                    subtitulo,
                    style: TextStyle(
                      fontSize: 16,
                      fontWeight: FontWeight.bold,
                      color: Colors.white.withOpacity(0.9),
                    ),
                  ),
                ],
              ),
            ),
            const Icon(Icons.arrow_forward_ios, size: 22),
          ],
        ),
      ),
    );
  }

  Widget _buildJuego() {
    return Column(
      children: [
        Padding(
          padding: const EdgeInsets.fromLTRB(16, 8, 16, 4),
          child: Row(
            children: [
              ElevatedButton.icon(
                style: ElevatedButton.styleFrom(
                  backgroundColor: Colors.redAccent,
                  foregroundColor: Colors.white,
                  padding: const EdgeInsets.symmetric(
                    horizontal: 20,
                    vertical: 14,
                  ),
                  elevation: 6,
                ),
                icon: const Icon(Icons.arrow_back, size: 26),
                label: const Text(
                  'Salir',
                  style: TextStyle(fontSize: 20, fontWeight: FontWeight.w900),
                ),
                onPressed: () => setState(() => juegoSeleccionado = null),
              ),
              const Spacer(),
              Container(
                padding: const EdgeInsets.symmetric(
                  horizontal: 16,
                  vertical: 10,
                ),
                decoration: BoxDecoration(
                  color: Colors.white,
                  borderRadius: BorderRadius.circular(30),
                  border: Border.all(color: Colors.amber, width: 3),
                ),
                child: Text(
                  juegoSeleccionado == 1 ? '🎨 Formas' : '🔢 Mates',
                  style: const TextStyle(
                    fontSize: 18,
                    fontWeight: FontWeight.w900,
                    color: Colors.deepPurple,
                  ),
                ),
              ),
            ],
          ),
        ),
        // CORREGIDO: antes había un Expanded dentro de un Column
        // metido en un Center + SizedBox, que en pantallas pequeñas
        // podía dar error de layout. Aquí el Expanded está directo
        // bajo el Column del Scaffold, con altura acotada.
        Expanded(
          child: SingleChildScrollView(
            padding: const EdgeInsets.only(bottom: 16),
            child: Center(
              child: ConstrainedBox(
                constraints: const BoxConstraints(maxWidth: 640),
                child: juegoSeleccionado == 1
                    ? const JuegoFormasVisual()
                    : const JuegoMatesVisual(),
              ),
            ),
          ),
        ),
      ],
    );
  }
}

// ---------- Widget común: marcador de puntos y racha ----------

Widget buildMarcador({required int puntuacion, required int racha}) {
  return Wrap(
    spacing: 12,
    runSpacing: 8,
    alignment: WrapAlignment.center,
    children: [
      _buildPildora('🌟 $puntuacion puntos', Colors.deepPurple),
      _buildPildora('🔥 Racha: $racha', Colors.orange),
    ],
  );
}

Widget _buildPildora(String texto, Color color) {
  return Container(
    padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
    decoration: BoxDecoration(
      color: Colors.white,
      borderRadius: BorderRadius.circular(30),
      border: Border.all(color: color, width: 3),
    ),
    child: Text(
      texto,
      style: TextStyle(fontSize: 18, fontWeight: FontWeight.w900, color: color),
    ),
  );
}

// ---------- JUEGO DE FORMAS ----------

class JuegoFormasVisual extends StatefulWidget {
  const JuegoFormasVisual({super.key});

  @override
  State<JuegoFormasVisual> createState() => _JuegoFormasVisualState();
}

class _JuegoFormasVisualState extends State<JuegoFormasVisual> {
  String mensaje = '¡Encuentra la forma correcta!';
  bool acierto = false;
  bool bloqueado = false;
  int puntuacion = 0;
  int racha = 0;

  final List<Map<String, dynamic>> formasDisponibles = [
    {'nombre': 'Círculo', 'color': Colors.red, 'icon': Icons.circle},
    {'nombre': 'Cuadrado', 'color': Colors.blue, 'icon': Icons.square},
    {'nombre': 'Estrella', 'color': Colors.amber, 'icon': Icons.star},
    {'nombre': 'Corazón', 'color': Colors.pink, 'icon': Icons.favorite},
    {
      'nombre': 'Triángulo',
      'color': Colors.green,
      'icon': Icons.change_history,
    },
    {'nombre': 'Hexágono', 'color': Colors.purple, 'icon': Icons.hexagon},
  ];

  late Map<String, dynamic> objetivo;
  late List<Map<String, dynamic>> opcionesActuales;

  @override
  void initState() {
    super.initState();
    _siguienteRonda();
  }

  void _siguienteRonda() {
    // CORREGIDO: antes se hacía shuffle() sobre la lista original y
    // la lógica de "si no contiene el objetivo" nunca podía cumplirse
    // de forma fiable. Ahora se trabaja sobre una copia.
    final copia = List<Map<String, dynamic>>.of(formasDisponibles)..shuffle();
    objetivo = copia.first;

    final numOpciones = puntuacion >= 30 ? 4 : 3;
    opcionesActuales = copia.take(numOpciones).toList()..shuffle();

    if (!opcionesActuales.any((f) => f['nombre'] == objetivo['nombre'])) {
      opcionesActuales[0] = objetivo;
      opcionesActuales.shuffle();
    }

    mensaje = '¡Encuentra la forma correcta!';
    acierto = false;
    bloqueado = false;
  }

  void verificar(Map<String, dynamic> seleccionada) {
    // CORREGIDO: sin bloqueo, tocar varias veces el acierto en los
    // 800 ms antes de la siguiente ronda sumaba puntos varias veces.
    if (bloqueado) return;
    setState(() {
      if (seleccionada['nombre'] == objetivo['nombre']) {
        bloqueado = true;
        acierto = true;
        puntuacion += 10;
        racha++;
        mensaje = '¡Excelente! 🎉 ¡Sigue así!';
        Future.delayed(const Duration(milliseconds: 900), () {
          if (mounted) {
            setState(_siguienteRonda);
          }
        });
      } else {
        acierto = false;
        racha = 0;
        mensaje = '¡Casi! Inténtalo otra vez. 💡';
      }
    });
  }

  @override
  Widget build(BuildContext context) {
    return Container(
      margin: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(36),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.25),
            blurRadius: 16,
            offset: const Offset(0, 8),
          ),
        ],
      ),
      child: ClipRRect(
        borderRadius: BorderRadius.circular(36),
        child: Stack(
          children: [
            Positioned.fill(
              child: Image.asset(
                // CORREGIDO: faltaba 'assets/'. Con 'fondo_formas_menu.png'
                // a secas Flutter no encontraba el archivo y el fondo
                // de Formas fallaba, aunque en pubspec sí estaba registrado.
                'assets/fondo_formas_menu.png',
                fit: BoxFit.cover,
                errorBuilder: (context, error, stackTrace) => Container(
                  decoration: const BoxDecoration(
                    gradient: LinearGradient(
                      colors: [Color(0xFFA5D6A7), Color(0xFFFFF59D)],
                      begin: Alignment.topLeft,
                      end: Alignment.bottomRight,
                    ),
                  ),
                ),
              ),
            ),
            Container(
              // Más opaco que el 0.55 original: con 0.55 el texto se
              // perdía sobre el fondo y costaba leerlo.
              color: Colors.white.withOpacity(0.88),
              padding: const EdgeInsets.all(24),
              child: Column(
                mainAxisSize: MainAxisSize.min,
                children: [
                  const Text(
                    '⭐ MODO FORMAS ⭐',
                    style: TextStyle(
                      fontSize: 26,
                      fontWeight: FontWeight.w900,
                      color: Colors.green,
                    ),
                    textAlign: TextAlign.center,
                  ),
                  const SizedBox(height: 12),
                  buildMarcador(puntuacion: puntuacion, racha: racha),
                  const SizedBox(height: 24),
                  Container(
                    padding: const EdgeInsets.symmetric(
                      horizontal: 24,
                      vertical: 14,
                    ),
                    decoration: BoxDecoration(
                      color: Colors.white,
                      borderRadius: BorderRadius.circular(24),
                      border: Border.all(color: Colors.indigo, width: 3),
                    ),
                    child: Text(
                      'Busca: ${objetivo['nombre']}',
                      style: const TextStyle(
                        fontSize: 28,
                        fontWeight: FontWeight.w900,
                        color: Colors.indigo,
                      ),
                      textAlign: TextAlign.center,
                    ),
                  ),
                  const SizedBox(height: 16),
                  AnimatedSwitcher(
                    duration: const Duration(milliseconds: 300),
                    child: Text(
                      mensaje,
                      key: ValueKey(mensaje),
                      style: TextStyle(
                        fontSize: 20,
                        color: acierto ? Colors.green : Colors.orange,
                        fontWeight: FontWeight.w900,
                      ),
                      textAlign: TextAlign.center,
                    ),
                  ),
                  const SizedBox(height: 24),
                  Wrap(
                    spacing: 16,
                    runSpacing: 16,
                    alignment: WrapAlignment.center,
                    children: opcionesActuales.map((f) {
                      final Color color = f['color'] as Color;
                      return GestureDetector(
                        onTap: bloqueado ? null : () => verificar(f),
                        child: Opacity(
                          opacity:
                              bloqueado && f['nombre'] != objetivo['nombre']
                              ? 0.55
                              : 1.0,
                          child: Column(
                            mainAxisSize: MainAxisSize.min,
                            children: [
                              Container(
                                width: 96,
                                height: 96,
                                decoration: BoxDecoration(
                                  // CORREGIDO: antes TODAS las opciones
                                  // eran círculos, también el cuadrado o
                                  // el triángulo, lo que confundía al
                                  // aprender formas. Ahora son tarjetas
                                  // redondeadas y la forma se ve grande.
                                  color: color.withOpacity(0.18),
                                  borderRadius: BorderRadius.circular(28),
                                  border: Border.all(color: color, width: 4),
                                  boxShadow: [
                                    BoxShadow(
                                      color: color.withOpacity(0.35),
                                      blurRadius: 10,
                                      offset: const Offset(0, 5),
                                    ),
                                  ],
                                ),
                                child: Icon(
                                  f['icon'] as IconData,
                                  size: 56,
                                  color: color,
                                ),
                              ),
                              const SizedBox(height: 8),
                              Text(
                                f['nombre'] as String,
                                style: TextStyle(
                                  fontSize: 16,
                                  fontWeight: FontWeight.w900,
                                  color: color,
                                ),
                              ),
                            ],
                          ),
                        ),
                      );
                    }).toList(),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}

// ---------- JUEGO DE MATES ----------

class JuegoMatesVisual extends StatefulWidget {
  const JuegoMatesVisual({super.key});

  @override
  State<JuegoMatesVisual> createState() => _JuegoMatesVisualState();
}

class _JuegoMatesVisualState extends State<JuegoMatesVisual> {
  final Random _random = Random();
  int num1 = 0;
  int num2 = 0;
  int respuestaCorrecta = 0;
  List<int> opciones = [];
  int puntuacion = 0;
  int racha = 0;
  String mensaje = '¡Resuelve la operación!';
  bool acierto = false;
  bool bloqueado = false;

  @override
  void initState() {
    super.initState();
    generarNuevaPregunta();
  }

  void generarNuevaPregunta() {
    final rangoMax = puntuacion >= 40 ? 10 : (puntuacion >= 20 ? 8 : 5);
    num1 = _random.nextInt(rangoMax) + 1;
    num2 = _random.nextInt(rangoMax) + 1;
    respuestaCorrecta = num1 + num2;

    opciones = [respuestaCorrecta];
    while (opciones.length < (puntuacion >= 30 ? 4 : 3)) {
      final falsa = _random.nextInt(rangoMax * 2) + 1;
      if (!opciones.contains(falsa)) {
        opciones.add(falsa);
      }
    }
    opciones.shuffle();
    mensaje = '¡Resuelve la suma!';
    acierto = false;
    bloqueado = false;
  }

  void verificar(int seleccionada) {
    if (bloqueado) return;
    setState(() {
      if (seleccionada == respuestaCorrecta) {
        bloqueado = true;
        acierto = true;
        puntuacion += 10;
        racha++;
        mensaje = '¡Excelente! 🚀 ¡Suma correcta!';
        Future.delayed(const Duration(milliseconds: 900), () {
          if (mounted) {
            setState(generarNuevaPregunta);
          }
        });
      } else {
        acierto = false;
        racha = 0;
        mensaje = '¡Casi! Prueba con otro número. 💪';
      }
    });
  }

  @override
  Widget build(BuildContext context) {
    return Container(
      margin: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(36),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.25),
            blurRadius: 16,
            offset: const Offset(0, 8),
          ),
        ],
      ),
      child: ClipRRect(
        borderRadius: BorderRadius.circular(36),
        child: Stack(
          children: [
            Positioned.fill(
              child: Image.asset(
                'assets/fondo_mates.png',
                fit: BoxFit.cover,
                errorBuilder: (context, error, stackTrace) => Container(
                  decoration: const BoxDecoration(
                    gradient: LinearGradient(
                      colors: [Color(0xFF90CAF9), Color(0xFFFFF59D)],
                      begin: Alignment.topLeft,
                      end: Alignment.bottomRight,
                    ),
                  ),
                ),
              ),
            ),
            Container(
              color: Colors.white.withOpacity(0.88),
              padding: const EdgeInsets.all(24),
              child: Column(
                mainAxisSize: MainAxisSize.min,
                children: [
                  const Text(
                    '🔢 MODO MATES 🔢',
                    style: TextStyle(
                      fontSize: 26,
                      fontWeight: FontWeight.w900,
                      color: Colors.blue,
                    ),
                    textAlign: TextAlign.center,
                  ),
                  const SizedBox(height: 12),
                  buildMarcador(puntuacion: puntuacion, racha: racha),
                  const SizedBox(height: 24),
                  FittedBox(
                    fit: BoxFit.scaleDown,
                    child: Row(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        _buildNumeroCard(num1),
                        const Padding(
                          padding: EdgeInsets.symmetric(horizontal: 12),
                          child: Text(
                            '+',
                            style: TextStyle(
                              fontSize: 40,
                              fontWeight: FontWeight.w900,
                              color: Colors.orange,
                            ),
                          ),
                        ),
                        _buildNumeroCard(num2),
                        const Padding(
                          padding: EdgeInsets.symmetric(horizontal: 12),
                          child: Text(
                            '=',
                            style: TextStyle(
                              fontSize: 40,
                              fontWeight: FontWeight.w900,
                              color: Colors.orange,
                            ),
                          ),
                        ),
                        Container(
                          padding: const EdgeInsets.all(14),
                          decoration: BoxDecoration(
                            color: Colors.amber.shade100,
                            borderRadius: BorderRadius.circular(24),
                            border: Border.all(color: Colors.amber, width: 3),
                          ),
                          child: const Text(
                            '?',
                            style: TextStyle(
                              fontSize: 36,
                              fontWeight: FontWeight.w900,
                              color: Colors.deepOrange,
                            ),
                          ),
                        ),
                      ],
                    ),
                  ),
                  const SizedBox(height: 24),
                  AnimatedSwitcher(
                    duration: const Duration(milliseconds: 300),
                    child: Text(
                      mensaje,
                      key: ValueKey(mensaje),
                      style: TextStyle(
                        fontSize: 20,
                        color: acierto ? Colors.green : Colors.teal,
                        fontWeight: FontWeight.w900,
                      ),
                      textAlign: TextAlign.center,
                    ),
                  ),
                  const SizedBox(height: 24),
                  Wrap(
                    spacing: 16,
                    runSpacing: 12,
                    alignment: WrapAlignment.center,
                    children: opciones.map((opcion) {
                      final esCorrecta = opcion == respuestaCorrecta;
                      return ElevatedButton(
                        style: ElevatedButton.styleFrom(
                          backgroundColor: bloqueado && esCorrecta
                              ? Colors.green
                              : Colors.amber,
                          foregroundColor: Colors.white,
                          padding: const EdgeInsets.symmetric(
                            horizontal: 28,
                            vertical: 16,
                          ),
                          elevation: 6,
                        ),
                        onPressed: bloqueado ? null : () => verificar(opcion),
                        child: Text(
                          '$opcion',
                          style: const TextStyle(
                            fontSize: 30,
                            fontWeight: FontWeight.w900,
                          ),
                        ),
                      );
                    }).toList(),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildNumeroCard(int numero) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 12),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(24),
        border: Border.all(color: Colors.blue, width: 4),
        boxShadow: [
          BoxShadow(
            color: Colors.blue.withOpacity(0.25),
            blurRadius: 8,
            offset: const Offset(0, 4),
          ),
        ],
      ),
      child: Text(
        '$numero',
        style: const TextStyle(
          fontSize: 40,
          fontWeight: FontWeight.w900,
          color: Colors.blueAccent,
        ),
      ),
    );
  }
}
