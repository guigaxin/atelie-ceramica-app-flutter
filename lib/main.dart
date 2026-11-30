import 'package:flutter/material.dart';

void main() => runApp(MaterialApp(
      debugShowCheckedModeBanner: false,
      theme: ThemeData(colorSchemeSeed: Colors.brown, useMaterial3: true),
      home: const TelaPrincipal(),
    ));

class TelaPrincipal extends StatefulWidget {
  const TelaPrincipal({super.key});

  @override
  State<TelaPrincipal> createState() => _TelaPrincipalState();
}

class _TelaPrincipalState extends State<TelaPrincipal> {
  final List pecas = [
    {'objeto': 'Vaso', 'argila': 'Branca', 'cor': 'Azul'}
  ];

  void abrirFormulario({Map? item, int? index}) async {
    final resultado = await Navigator.push(
      context,
      MaterialPageRoute(builder: (_) => TelaFormulario(item: item)),
    );

    if (resultado != null) {
      setState(() {
        index != null ? pecas[index] = resultado : pecas.add(resultado);
      });
    }
  }

  void excluir(int index) {
    showDialog(
      context: context,
      builder: (_) => AlertDialog(
        title: const Text('Remover registro'),
        content: Text('Excluir ${pecas[index]['objeto']}?'),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context),
            child: const Text('Cancelar'),
          ),
          FilledButton(
            style: FilledButton.styleFrom(backgroundColor: Colors.red),
            onPressed: () {
              setState(() => pecas.removeAt(index));
              Navigator.pop(context);
            },
            child: const Text('Excluir'),
          ),
        ],
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFF6F4F2),
      appBar: AppBar(
        title: const Text('Ateliê de Cerâmica', style: TextStyle(color: Colors.white)),
        backgroundColor: Colors.brown.shade700,
      ),
      body: pecas.isEmpty
          ? const Center(child: Text('Nenhuma peça cadastrada.'))
          : ListView.builder(
              padding: const EdgeInsets.all(12),
              itemCount: pecas.length,
              itemBuilder: (_, index) {
                final p = pecas[index];
                return Card(
                  margin: const EdgeInsets.only(bottom: 10),
                  child: ListTile(
                    leading: CircleAvatar(
                      backgroundColor: Colors.brown.shade100,
                      child: Icon(Icons.local_florist_outlined, color: Colors.brown.shade800),
                    ),
                    title: Text(p['objeto'], style: const TextStyle(fontWeight: FontWeight.bold)),
                    subtitle: Text('Argila: ${p['argila']} • Cor: ${p['cor']}'),
                    onTap: () => abrirFormulario(item: p, index: index),
                    trailing: IconButton(
                      icon: const Icon(Icons.delete_outline, color: Colors.red),
                      onPressed: () => excluir(index),
                    ),
                  ),
                );
              },
            ),
      floatingActionButton: FloatingActionButton.extended(
        onPressed: () => abrirFormulario(),
        backgroundColor: Colors.brown.shade700,
        foregroundColor: Colors.white,
        icon: const Icon(Icons.add),
        label: const Text('Novo'),
      ),
    );
  }
}

class TelaFormulario extends StatefulWidget {
  final Map? item;
  const TelaFormulario({super.key, this.item});

  @override
  State<TelaFormulario> createState() => _TelaFormularioState();
}

class _TelaFormularioState extends State<TelaFormulario> {
  final formKey = GlobalKey<FormState>();
  final objetoCtrl = TextEditingController();
  final argilaCtrl = TextEditingController();
  final corCtrl = TextEditingController();

  @override
  void initState() {
    super.initState();
    if (widget.item != null) {
      objetoCtrl.text = widget.item!['objeto'];
      argilaCtrl.text = widget.item!['argila'];
      corCtrl.text = widget.item!['cor'];
    }
  }

  void salvar() {
    if (formKey.currentState!.validate()) {
      Navigator.pop(context, {
        'objeto': objetoCtrl.text.trim(),
        'argila': argilaCtrl.text.trim(),
        'cor': corCtrl.text.trim(),
      });
    }
  }

  String? validar(String? v) => (v == null || v.trim().isEmpty) ? 'Campo obrigatório' : null;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text(widget.item == null ? 'Nova Peça' : 'Editar Peça', style: const TextStyle(color: Colors.white)),
        backgroundColor: Colors.brown.shade700,
        iconTheme: const IconThemeData(color: Colors.white),
      ),
      body: Padding(
        padding: const EdgeInsets.all(16),
        child: Form(
          key: formKey,
          child: Column(
            children: [
              TextFormField(
                controller: objetoCtrl,
                decoration: const InputDecoration(labelText: 'Objeto', border: OutlineInputBorder()),
                validator: validar,
              ),
              const SizedBox(height: 14),
              TextFormField(
                controller: argilaCtrl,
                decoration: const InputDecoration(labelText: 'Argila', border: OutlineInputBorder()),
                validator: validar,
              ),
              const SizedBox(height: 10),
              Wrap(
                spacing: 8,
                children: ['Branca', 'Terracota', 'Tabaco'].map((a) {
                  return ActionChip(
                    label: Text(a),
                    onPressed: () => setState(() => argilaCtrl.text = a),
                  );
                }).toList(),
              ),
              const SizedBox(height: 14),
              TextFormField(
                controller: corCtrl,
                decoration: const InputDecoration(labelText: 'Cor', border: OutlineInputBorder()),
                validator: validar,
              ),
              const SizedBox(height: 20),
              SizedBox(
                width: double.infinity,
                height: 48,
                child: FilledButton(
                  style: FilledButton.styleFrom(backgroundColor: Colors.brown.shade700),
                  onPressed: salvar,
                  child: const Text('Salvar'),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}