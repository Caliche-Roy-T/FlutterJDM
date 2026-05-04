import 'package:flutter/material.dart';
import 'package:flutterjdm/registro_screen.dart';

void main() {
  runApp(const JDM());

}

class JDM extends StatefulWidget {

  const JDM({super.key});

  @override
  State <JDM> createState() => _JDMState();
}
class _JDMState extends State<JDM>
    with WidgetsBindingObserver {
      @override
      void initState() {
        super.initState();

        WidgetsBinding.instance.addObserver(this);

        debugPrint('Ciclo de vida: initState → App Cerrada');
      }

      @override
      void dispose() {
        WidgetsBinding.instance.removeObserver(this);

        debugPrint ('Ciclo de vida: dipose → App cerrada');

        super.dispose();
      }

      @override
      void didChangeAppLifecycleState(AppLifecycleState State) {
        super.didChangeAppLifecycleState(State);

        switch (State) {

          case AppLifecycleState.resumed:
          debugPrint('Ciclo de vida: resumed → App en primer plano');
          break;

          case AppLifecycleState.inactive:
          debugPrint('Ciclo de vida: inactive → App en transicion');
          break;

          case AppLifecycleState.paused:
          debugPrint('Ciclo de vida: Paused → App en segundo plano');
          break;

          case AppLifecycleState.hidden:
          debugPrint('Ciclo de vida: Hidden → App no visible');
          break;
          
          case AppLifecycleState.detached:
          debugPrint('Ciclo de vida: detached → App cerrandose');
          break;
        }
      }

      @override
      Widget build(BuildContext content) {
        return MaterialApp(
          title:'Ciclo de vida Flutter',
          debugShowCheckedModeBanner: false, 
          home: const RegistroScreen(),
        );
      }
    }