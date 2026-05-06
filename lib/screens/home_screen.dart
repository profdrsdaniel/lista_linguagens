import 'package:flutter/material.dart';
import 'package:untitled7/widgets/lista_languages.dart';

var linguagensDeProgramacao = [
  'Dart',
  'Java',
  'Kotlin',
  'Swift',
  'Objective-C',
  'JavaScript',
  'Python',
  'C#',
  'C++',
  'Ruby',
  'Go',
  'Rust',
  'PHP',
  'TypeScript',
  'CSS',
  'SQL',
  'Shell',
  'Scala',
  'R',
  'Perl',
  'Haskell',
  'Lua',
  'Julia',
  'Groovy',
];

var subtitles = [
  'Teste',
  'Teste',
  'Teste',
  'Teste',
  'Teste-C',
  'Teste',
  'Teste',
  'Teste',
  'Teste',
  'Teste',
  'Teste',
  'Teste',
  'Teste',
  'Teste',
  'Teste',
  'Teste',
  'Teste',
  'Teste',
  'Teste',
  'Teste',
  'Teste',
  'Teste',
  'Teste',
  'Teste',
];

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key, required this.title});

  final String title;

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  var textController = TextEditingController();

  List<String> listaFiltrada = linguagensDeProgramacao;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        backgroundColor: Theme.of(context).colorScheme.inversePrimary,
        title: Text(widget.title),
      ),
      body: Column(
        children: [
          ListaLanguages(lista: listaFiltrada, subtitles: subtitles),

          Padding(
            padding: const EdgeInsets.all(12),
            child: TextField(
              controller: textController,
              onChanged: (textDigitado) {
                setState(() {
                  listaFiltrada = linguagensDeProgramacao
                      .where(
                        (valor) => valor.toLowerCase().contains(
                          textDigitado.toLowerCase(),
                        ),
                      )
                      .toList();
                });
              },
              decoration: InputDecoration(border: OutlineInputBorder()),
            ),
          ),
        ],
      ),
    );
  }
}
