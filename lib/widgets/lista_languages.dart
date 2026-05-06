import 'package:flutter/material.dart';

class ListaLanguages extends StatefulWidget {
  final List<String> lista;
  final IconData icon;
  final List<String> subtitles;

  const ListaLanguages({
    super.key,
    required this.lista,
    this.icon = Icons.rocket,
    required this.subtitles
  });

  @override
  State<ListaLanguages> createState() => _ListaLanguagesState();
}

class _ListaLanguagesState extends State<ListaLanguages> {
  @override
  Widget build(BuildContext context) {
    return SizedBox(
      height: 500,
      child: ListView.separated(
        itemBuilder: (context, index) {
          return ListTile(
            leading: Icon(widget.icon),
            title: Text(widget.lista[index]),
            subtitle: Text(widget.subtitles[index]),
          );
        },
        separatorBuilder: (context, indice) {
          return Divider();
        },
        itemCount: widget.lista.length,
      ),
    );
  }
}
