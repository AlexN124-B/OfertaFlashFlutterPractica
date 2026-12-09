import 'dart:async';

import 'package:connectivity_plus/connectivity_plus.dart';
import 'package:flutter/material.dart';

/// Oferta flash: unas naranjas a buen precio durante 30 segundos.
/// Busca los TODO (Ctrl + Mayús + F → «TODO»). Están en orden: 1, 2 y 3 son el nivel base.
/// La app de demostración (eg_tiempo) tiene todo lo que necesitas: cópiala y adáptala.
class OfertaScreen extends StatefulWidget {
  const OfertaScreen({super.key});

  @override
  State<OfertaScreen> createState() => _OfertaScreenState();
}

class _OfertaScreenState extends State<OfertaScreen> {
  // Datos de la oferta
  static const String _producto = 'Naranjas de Valencia';
  static const double _precio = 1.99;
  static const int _duracion = 30; // segundos que dura la oferta

  // Reloj: un stream que emite la hora cada segundo (ya está hecho, lo usas en el TODO 1)
  final Stream<DateTime> _reloj = Stream.periodic(
    const Duration(seconds: 1),
    (_) => DateTime.now(),
  );

  // Cuenta atrás
  int _segundos = _duracion;
  Timer? _timer;

  // Red (TODO 4)
  bool _hayRed = true;
  StreamSubscription<List<ConnectivityResult>>? _redSub;

  @override
  void initState() {
    super.initState();
    // TODO 2 (base) · paso c: llama aquí a _empezar() para que la oferta
    //   empiece sola al abrir la pantalla.
    _empezar();

    // TODO 4 (medio) · paso a: pregunta cómo está la red ahora y escucha los cambios.
    //   Copia las dos líneas del initState de la demo (Connectivity()...).
    //   Las dos llaman a _actualizarRed.
    Connectivity().checkConnectivity().then(_actualizarRed);
    _redSub = Connectivity().onConnectivityChanged.listen(_actualizarRed);
  }

  // TODO 2 (base) · Cuenta atrás con Timer.
  //   a) Primera línea: cancela el timer anterior (_timer?.cancel();).
  //   b) Crea un Timer.periodic de 1 segundo y guárdalo en _timer. En cada tic:
  //        - si _segundos <= 1: cancela el timer (t.cancel()), pon _segundos a 0
  //          con setState y sal con return;
  //        - si no: setState(() => _segundos--);
  //   c) Llámalo desde initState (arriba).
  //   d) Cancela el timer en dispose (abajo).
  //   ¡Ojo! Aquí NO pongas _segundos = _duracion: eso lo hace _reiniciar().
  void _empezar() {
    // Cancela el timer anterior si lo hay
    _timer?.cancel();

    _timer = Timer.periodic(const Duration(seconds: 1), (t) {
      if (_segundos <= 1) {
        t.cancel();
        setState(() => _segundos = 0);
        return;
      }
      setState(() => _segundos--);
    });
  }

  void _reiniciar() {
    setState(() => _segundos = _duracion);
    _empezar();
  }

  // TODO 4 (medio) · paso b: guarda si hay red.
  //   Hay red si la lista NO contiene ConnectivityResult.none:
  //     if (!mounted) return;
  //     setState(() => _hayRed = !tipos.contains(ConnectivityResult.none));
  //
  // TODO 6 (avanzado) · Si se va la red, la cuenta atrás se PAUSA.
  //   Cuando vuelve, SIGUE desde donde iba (no vuelve a 30).
  //   Y si se pulsa «Reiniciar oferta» sin red, no debe arrancar.
  //   Pista: _timer?.cancel() pausa; _empezar() reanuda; _timer?.isActive dice si va.
  void _actualizarRed(List<ConnectivityResult> tipos) {
    if (!mounted) return;
    setState(() => _hayRed = !tipos.contains(ConnectivityResult.none));
  }

  void _reservar() {
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Text(
          'Reservado: $_producto a ${_precio.toStringAsFixed(2)} €/kg',
        ),
      ),
    );
  }

  @override
  void dispose() {
    // TODO 2 (base) · paso d: cancela el timer.
    _timer?.cancel();
    // TODO 4 (medio) · paso c: cancela la suscripción a la red (_redSub?.cancel();).
    _redSub?.cancel();
    super.dispose();
  }

  String _dos(int n) => n.toString().padLeft(2, '0');

  @override
  Widget build(BuildContext context) {
    final estilo = Theme.of(context).textTheme;

    return Scaffold(
      appBar: AppBar(title: const Text('Frutería La Huerta')),
      body: Column(
        children: [
          // TODO 4 (medio) · paso d: si NO hay red, una franja roja que diga «Sin conexión».
          //   Copia el «if (!_hayRed) Container(...)» de la demo.
          if (!_hayRed)
            Container(
              width: double.infinity,
              color: Colors.red,
              padding: const EdgeInsets.all(8),
              child: const Text(
                'Sin conexión',
                textAlign: TextAlign.center,
                style: TextStyle(color: Colors.white),
              ),
            ),

          Expanded(
            child: ListView(
              padding: const EdgeInsets.all(24),
              children: [
                // TODO 1 (base) · El reloj. Cambia este Text por un StreamBuilder<DateTime>
                //   con stream: _reloj. Si todavía no hay dato, «Ahora: --:--:--»;
                //   si lo hay, «Ahora: 10:42:07» (usa _dos() para las dos cifras).
                StreamBuilder(
                  stream: _reloj,
                  builder: (context, snapshot) {
                    if (!snapshot.hasData) {
                      return Text("Ahora: --:--:--", style: estilo.titleLarge);
                    }
                    final ahora = snapshot.data!;
                    return Text(
                      'Ahora: ${_dos(ahora.hour)}:${_dos(ahora.minute)}:${_dos(ahora.second)}',
                      style: estilo.titleLarge,
                    );
                  },
                ),
                const SizedBox(height: 16),
                Card(
                  child: Padding(
                    padding: const EdgeInsets.all(24),
                    child: Column(
                      children: [
                        Text('OFERTA FLASH', style: estilo.labelLarge),
                        const SizedBox(height: 8),
                        Text(_producto, style: estilo.headlineSmall),
                        Text(
                          '${_precio.toStringAsFixed(2)} €/kg',
                          style: estilo.headlineMedium,
                        ),
                        const SizedBox(height: 16),
                        // TODO 3 (base) · Cuando _segundos llega a 0, este texto dice
                        //   «Oferta terminada» en vez de «Quedan 0 s».
                        //   Pista: condición ? 'texto si sí' : 'texto si no'
                        Text(
                          _segundos == 0
                              ? "Oferta terminada"
                              : 'Quedan $_segundos s',
                          style: estilo.displaySmall,
                        ),
                        const SizedBox(height: 16),
                        FilledButton(
                          // TODO 3 (base) · Con la oferta terminada, el botón se desactiva.
                          //   Un botón se desactiva con onPressed: null.
                          onPressed: _segundos > 0 && _hayRed ? _reservar : null,
                          // TODO 5 (medio) · Sin red, también se desactiva.
                          child: const Text('Reservar'),
                        ),
                      ],
                    ),
                  ),
                ),
                const SizedBox(height: 16),
                Center(
                  child: TextButton(
                    onPressed: _reiniciar,
                    child: const Text('Reiniciar oferta'),
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
