import 'package:flutter/material.dart';

void main() {
  runApp(const MainApp());
}

class MainApp extends StatelessWidget {
  const MainApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Lanterna Inteligente',
      theme: ThemeData(
        //habilitar material 3
        useMaterial3: true,
        //brilho escuro
        brightness: Brightness.dark,

        colorScheme: ColorScheme.fromSeed(
          //cor semente FFD700 (amarelo meio dourado)
          seedColor: const Color(0xFFFFD700),
          brightness: Brightness.dark,
        ),
        scaffoldBackgroundColor: Color(0xFF0D0D0D),

        appBarTheme: AppBarTheme(
          backgroundColor: Color(0xFF1A1A1A),
          foregroundColor: Colors.white,
          centerTitle: true,
          elevation: 0,
        ),
      ),
      home: const LanternaScreen(),
    );
  }
}
class AppCores{
  static const amarelo = Color(0xFFFFD700); //Mantenha o padrão desta linha
  static const cinzaEscuro = Color(0xFF1A1A1A);
  static const cinzaMedio = Color(0xFF2C2C2C);
  static const cinzaTexto = Color(0xFF888888);
  static const vermelho = Color(0xFFEF5350);
  static const azul = Color(0xFF42A5F5);
  static const verde = Color(0xFF66BB6A);
  static const roxo = Color(0xFFAB47BC);
}

class PermissionWrapper extends StatefulWidget{
  const PermissionWrapper({super.key});
  @override
  State<PermissionWrapper> createState() => _PermissionWrapperState();
}

class _PermissionWrapperState extends State<PermissionWrapper>
  with WidgetsBindingObserver{
    PermissionStatus _status = PermissionStatus.denied;
    bool _verificando = true;

    @override
    void initState() {
      super.initState();
      WidgetsBinding.instance.addObserver(this);
      _verificar();
    }

    @override 
    void dispose() {
      WidgetsBinding.instance.removeObserver(this);
      super.dispose();
    }

    @override
    void didChangeAppLifecycleState(AppLifecycleState state) {
      if(state == AppLifecycleState.resumed) _verificar ();
    }

    Future<void> _verificar() async{
      setState(() => _verificando = true);
      final s = await Permission.camera.status;
      setState(() {_status = s; _verificando = false; });
    }
    Future<void> _solicitar() async{
       setState(() => _verificando = true);
      final s = await Permission.camera.status;
      setState(() {_status = s; _verificando = false; });
    }
    
  }


class LanternaScreen extends StatefulWidget{
  const LanternaScreen({super.key});
  @override
  State<LanternaScreen> createState() => _LanternaScreenState();
}

class _LanternaScreenState extends State<LanternaScreen>{
  
  void initState(){
    super.initState();
  }

  Widget build(BuildContext context){
    return Scaffold(
      backgroundColor: const Color(0xFF0D0D0D),
      body: SafeArea(
        child: Column(
          children: [

            Padding(
              // padding: simétrico horizontal 20, vertical 16
              padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 16),
              child: Row(
                // alinhamento mínimo do eixo: spaceBetween
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  // Text '🔦 Lanterna'
                  //   tamanho da fonte 20, negrito, branco, letterSpacing 1.5
                 const Text(
                    '🔦 Lanterna',
                    style: TextStyle(
                      fontSize: 20,
                      fontWeight: FontWeight.bold,
                      color: Colors.white,
                      letterSpacing: 1.5,
                    ),
                  ),

                  // Container (badge de status)
                  Container(
                    padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
                    decoration: BoxDecoration(
                      
                      color: Ligada ? AppCores.amarelo : AppCores.cinzaMedio,
                      borderRadius: BorderRadius.circular(20),
                    ),

                    // Texto : 'LIGADA' ou 'DESLIGADA'
                    child: Text(
                      Ligada ? 'LIGADA' : 'DESLIGADA',
                      style: TextStyle(
                        color: Ligada ? Colors.black : AppCores.cinzaTexto,
                        fontWeight: FontWeight.bold,
                        fontSize: 12,
                      ),
                    ),
                  ),
                ],
              ),
            ),
                
            
        // AQUI VAMOS INSERIR UM CONTAINER JUNTOS

            Container(
              decoration: BoxDecoration(
                color: _modoAutomatico ? AppCores.roxo : AppCores.cinzaEscuro,
                borderRadius: BorderRadius.circular(12),
              ),
              child: Row(
                children: [
                  // Icon: auto_mode
                  

                  const SizedBox(width: 16),
                  // Expanded: título e descrição
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          'Modo Automático',
                          style: TextStyle(
                            color: Colors.white,
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                        Text(
                          'Liga com base na luz ambiente',
                          style: TextStyle(
                            color: _modoAutomatico ? Colors.white70 : AppCores.cinzaTexto,
                            fontSize: 12,
                          ),
                        ),
                      ],
                    ),
                  ),
                  // Switch: value _modoAutomatico, onChanged _alternarModoAutomatico
                  Switch(
                    value: _modoAutomatico,
                    onChanged: _alternarModoAutomatico,
                    activeColor: Colors.white,
                    activeTrackColor: AppCores.roxo.withOpacity(0.5),
                  ),
                ],
              ),
            ),

            Expanded(
              child: Center(
                child: AnimatedContainer(
                  // duration: 400ms
                  duration: const Duration(milliseconds: 400),

                   // width/height: 160 se ligada, 120 se não
                  width: Ligada ? 160 : 120,
                  height: Ligada ? 160 : 120,

                  decoration: BoxDecoration(
                    shape: BoxShape.circle,
                    color: Ligada ? AppCores.amarelo.withOpacity(0.2) : AppCores.cinzaEscuro,
                    boxShadow: Ligada ? [
                      BoxShadow(
                        color: AppCores.amarelo.withOpacity(0.4),
                        blurRadius: 30,
                        spreadRadius: 10,
                      )
                    ] : [],
                  ),

                  // Icon: flashlight_on

                ),
              ),
            ),

            Padding(
              // padding: bottom 60
              padding: const EdgeInsets.only(bottom: 60),
              
              child: GestureDetector(
                // AQUI VAMOS INSERIR A AçÃO DEPOIS
                
                child: AnimatedContainer(
                  duration: const Duration(milliseconds: 300),
                  width: 90,
                  height: 90,
                  decoration: BoxDecoration(
                    shape: BoxShape.circle,
                    color: Ligada ? AppCores.amarelo : AppCores.cinzaMedio,
                  ),
                 // Icon: power_settings_new, tamanho 40
                  ),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}