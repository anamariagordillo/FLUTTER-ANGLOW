import 'package:flutter/material.dart';
import '../models/producto.dart';
import '../theme/anglow_colors.dart';

class DetalleProductoScreen extends StatelessWidget {
  final Producto producto;
  const DetalleProductoScreen({super.key, required this.producto});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AnglowColors.bg,
      appBar: AppBar(
        backgroundColor: AnglowColors.surface,
        elevation: 0,
        leading: IconButton(icon: const Icon(Icons.arrow_back_ios_new, size: 16, color: AnglowColors.textPrimary), onPressed: () => Navigator.pop(context)),
        title: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
          Text(producto.nombre, style: const TextStyle(fontSize: 16, fontWeight: FontWeight.w500, color: AnglowColors.textPrimary)),
          const Text('Anglow · Detalle de producto', style: TextStyle(fontSize: 11, color: AnglowColors.textMuted)),
        ]),
        bottom: PreferredSize(preferredSize: const Size.fromHeight(0.5), child: Container(color: AnglowColors.border, height: 0.5)),
      ),
      body: Center(
        child: Container(
          width: 480,
          margin: const EdgeInsets.all(32),
          decoration: BoxDecoration(
            color: AnglowColors.surface,
            borderRadius: BorderRadius.circular(16),
            border: Border.all(color: AnglowColors.border, width: 0.5),
          ),
          child: Column(mainAxisSize: MainAxisSize.min, children: [
            Container(
              width: double.infinity,
              padding: const EdgeInsets.all(28),
              decoration: const BoxDecoration(
                color: AnglowColors.purpleLight,
                borderRadius: BorderRadius.vertical(top: Radius.circular(15)),
              ),
              child: Column(children: [
                Container(
                  width: 60, height: 60,
                  decoration: BoxDecoration(color: AnglowColors.purple, borderRadius: BorderRadius.circular(14)),
                  child: Center(child: Text(producto.nombre[0].toUpperCase(),
                    style: const TextStyle(fontSize: 26, color: Colors.white, fontWeight: FontWeight.w600))),
                ),
                const SizedBox(height: 12),
                Text(producto.nombre, style: const TextStyle(fontSize: 18, fontWeight: FontWeight.w500, color: AnglowColors.textPrimary)),
              ]),
            ),
            Padding(
              padding: const EdgeInsets.all(24),
              child: Column(children: [
                _fila(Icons.notes, 'Descripción', producto.descripcion),
                _fila(Icons.attach_money, 'Precio', '\$${producto.precio.toStringAsFixed(2)}'),
                _fila(Icons.inventory_2_outlined, 'Stock disponible', '${producto.cantidad} unidades'),
              ]),
            ),
          ]),
        ),
      ),
    );
  }

  Widget _fila(IconData icon, String label, String valor) => Padding(
    padding: const EdgeInsets.symmetric(vertical: 12),
    child: Row(children: [
      Container(
        width: 36, height: 36,
        decoration: BoxDecoration(color: AnglowColors.purpleLight, borderRadius: BorderRadius.circular(8)),
        child: Icon(icon, color: AnglowColors.purple, size: 18),
      ),
      const SizedBox(width: 14),
      Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
        Text(label, style: const TextStyle(fontSize: 11, color: AnglowColors.textMuted)),
        const SizedBox(height: 2),
        Text(valor, style: const TextStyle(fontSize: 14, color: AnglowColors.textPrimary, fontWeight: FontWeight.w500)),
      ]),
    ]),
  );
}