import 'package:flutter/material.dart';

class SearchBarWidget extends StatefulWidget {
  final List<String> items;
  const SearchBarWidget({super.key, required this.items});
  @override State<SearchBarWidget> createState() => _SearchBarWidgetState();
}

class _SearchBarWidgetState extends State<SearchBarWidget> {
  final _ctrl = TextEditingController();
  List<String> _results = [];

  @override
  void initState() { super.initState(); _results = widget.items; }

  void _search(String query) => setState(() {
    _results = query.isEmpty
        ? widget.items
        : widget.items.where((i) => i.toLowerCase().contains(query.toLowerCase())).toList();
  });

  @override
  Widget build(BuildContext context) => Scaffold(
    appBar: AppBar(title: const Text('Busqueda')),
    body: Column(children: [
      Padding(
        padding: const EdgeInsets.all(12),
        child: TextField(
          controller: _ctrl,
          decoration: InputDecoration(
            hintText: 'Buscar...',
            prefixIcon: const Icon(Icons.search),
            suffixIcon: _ctrl.text.isNotEmpty
                ? IconButton(icon: const Icon(Icons.clear), onPressed: () { _ctrl.clear(); _search(''); })
                : null,
            border: OutlineInputBorder(borderRadius: BorderRadius.circular(12)),
          ),
          onChanged: _search,
        ),
      ),
      Expanded(child: ListView.builder(
        itemCount: _results.length,
        itemBuilder: (_, i) => ListTile(leading: const Icon(Icons.label_outline), title: Text(_results[i])),
      )),
    ]),
  );
}
