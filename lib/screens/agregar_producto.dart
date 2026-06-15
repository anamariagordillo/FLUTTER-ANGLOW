import 'package:flutter/material.dart';
import '../models/producto.dart';
import '../theme/anglow_colors.dart';

class AgregarProductoScreen extends StatefulWidget {
  final Producto? productoExistente;
  const AgregarProductoScreen({super.key, this.productoExistente});
  @override
  State<AgregarProductoScreen> createState() => _AgregarProductoScreenState();
}

class _AgregarProductoScreenState extends State<AgregarProductoScreen> {
  final _formKey = GlobalKey<FormState>();
  late TextEditingController _nombre, _descripcion, _precio, _cantidad;
  bool get esEdicion => widget.productoExistente != null;

  @override
  void initState() {
    super.initState();
    final p = widget.productoExistente;
    _nombre      = TextEditingController(text: p?.nombre ?? '');
    _descripcion = TextEditingController(text: p?.descripcion ?? '');
    _precio      = TextEditingController(text: p != null ? p.precio.toString() : '');
    _cantidad    = TextEditingController(text: p != null ? p.cantidad.toString() : '');
  }

  @override
  void dispose() {
    _nombre.dispose(); _descripcion.dispose(); _precio.dispose(); _cantidad.dispose();
    super.dispose();
  }

  void _guardar() {
    if (!_formKey.currentState!.validate()) return;
    Navigator.pop(context, Producto(
      id: esEdicion ? widget.productoExistente!.id : DateTime.now().millisecondsSinceEpoch.toString(),
      nombre: _nombre.text.trim(),
      descripcion: _descripcion.text.trim(),
      precio: double.parse(_precio.text),
      cantidad: int.parse(_cantidad.text),
    ));
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AnglowColors.bg,
      appBar: AppBar(
        backgroundColor: AnglowColors.surface,
        elevation: 0,
        leading: IconButton(icon: const Icon(Icons.arrow_back_ios_new, size: 16, color: AnglowColors.textPrimary), onPressed: () => Navigator.pop(context)),
        title: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
          Text(esEdicion ? 'Editar producto' : 'Nuevo producto', style: const TextStyle(fontSize: 16, fontWeight: FontWeight.w500, color: AnglowColors.textPrimary)),
          const Text('Anglow', style: TextStyle(fontSize: 11, color: AnglowColors.textMuted)),
        ]),
        bottom: PreferredSize(preferredSize: const Size.fromHeight(0.5), child: Container(color: AnglowColors.border, height: 0.5)),
      ),
      body: Center(
        child: Container(
          width: 520,
          margin: const EdgeInsets.all(32),
          padding: const EdgeInsets.all(32),
          decoration: BoxDecoration(
            color: AnglowColors.surface,
            borderRadius: BorderRadius.circular(16),
            border: Border.all(color: AnglowColors.border, width: 0.5),
          ),
          child: Form(
            key: _formKey,
            child: Column(crossAxisAlignment: CrossAxisAlignment.start, mainAxisSize: MainAxisSize.min, children: [
              Text(esEdicion ? 'Editar información' : 'Información del producto',
                  style: const TextStyle(fontSize: 16, fontWeight: FontWeight.w500, color: AnglowColors.textPrimary)),
              const SizedBox(height: 4),
              const Text('Completa los campos para continuar', style: TextStyle(fontSize: 13, color: AnglowColors.textMuted)),
              const SizedBox(height: 28),
              _campo('Nombre del producto', _nombre, Icons.label_outline),
              _campo('Descripción', _descripcion, Icons.notes),
              Row(children: [
                Expanded(child: _campo('Precio', _precio, Icons.attach_money, teclado: const TextInputType.numberWithOptions(decimal: true),
                  validar: (v) { if (v == null || v.isEmpty) return 'Requerido'; if (double.tryParse(v) == null) return 'Número inválido'; return null; })),
                const SizedBox(width: 16),
                Expanded(child: _campo('Stock', _cantidad, Icons.inventory_2_outlined, teclado: TextInputType.number,
                  validar: (v) { if (v == null || v.isEmpty) return 'Requerido'; if (int.tryParse(v) == null) return 'Número entero'; return null; })),
              ]),
              const SizedBox(height: 8),
              SizedBox(
                width: double.infinity,
                child: ElevatedButton.icon(
                  onPressed: _guardar,
                  style: ElevatedButton.styleFrom(
                    backgroundColor: AnglowColors.purple,
                    foregroundColor: Colors.white,
                    padding: const EdgeInsets.symmetric(vertical: 15),
                    shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(10)),
                    elevation: 0,
                  ),
                  icon: Icon(esEdicion ? Icons.save_outlined : Icons.add_circle_outline, size: 18),
                  label: Text(esEdicion ? 'Guardar cambios' : 'Registrar producto', style: const TextStyle(fontSize: 14, fontWeight: FontWeight.w500)),
                ),
              ),
            ]),
          ),
        ),
      ),
    );
  }

  Widget _campo(String label, TextEditingController ctrl, IconData icon,
      {TextInputType? teclado, String? Function(String?)? validar}) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 16),
      child: TextFormField(
        controller: ctrl,
        keyboardType: teclado,
        style: const TextStyle(fontSize: 13, color: AnglowColors.textPrimary),
        decoration: InputDecoration(
          labelText: label,
          labelStyle: const TextStyle(fontSize: 13, color: AnglowColors.textMuted),
          prefixIcon: Icon(icon, size: 18, color: AnglowColors.textMuted),
          filled: true,
          fillColor: AnglowColors.bg,
          border: OutlineInputBorder(borderRadius: BorderRadius.circular(10), borderSide: const BorderSide(color: AnglowColors.border)),
          enabledBorder: OutlineInputBorder(borderRadius: BorderRadius.circular(10), borderSide: const BorderSide(color: AnglowColors.border, width: 0.5)),
          focusedBorder: OutlineInputBorder(borderRadius: BorderRadius.circular(10), borderSide: const BorderSide(color: AnglowColors.purple, width: 1.5)),
          isDense: true,
        ),
        validator: validar ?? (v) => v == null || v.isEmpty ? 'Campo requerido' : null,
      ),
    );
  }
}