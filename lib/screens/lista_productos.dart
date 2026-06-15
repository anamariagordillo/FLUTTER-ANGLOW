import 'package:flutter/material.dart';
import '../models/producto.dart';
import '../theme/anglow_colors.dart';
import '../widgets/anglow_sidebar.dart';
import '../database/db_helper.dart';
import 'agregar_producto.dart';
import 'detalle_producto.dart';

class ListaProductosScreen extends StatefulWidget {
  const ListaProductosScreen({super.key});
  @override
  State<ListaProductosScreen> createState() => _ListaProductosScreenState();
}

class _ListaProductosScreenState extends State<ListaProductosScreen> {
  List<Producto> _productos = [];
  String _busqueda = '';

  @override
  void initState() {
    super.initState();
    _cargarProductos();
  }

  Future<void> _cargarProductos() async {
    final lista = await DBHelper.obtenerTodos();
    setState(() => _productos = lista);
  }

  List<Producto> get _filtrados => _productos
      .where((p) => p.nombre.toLowerCase().contains(_busqueda.toLowerCase()))
      .toList();

  void _confirmarEliminar(int index) {
    showDialog(
      context: context,
      builder: (_) => AlertDialog(
        backgroundColor: AnglowColors.surface,
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
        title: const Text('Eliminar producto', style: TextStyle(color: AnglowColors.textPrimary)),
        content: Text('¿Eliminar "${_productos[index].nombre}"?', style: const TextStyle(color: AnglowColors.textMuted)),
        actions: [
          TextButton(onPressed: () => Navigator.pop(context), child: const Text('Cancelar')),
          ElevatedButton(
            style: ElevatedButton.styleFrom(backgroundColor: AnglowColors.red, foregroundColor: Colors.white),
            onPressed: () async {
              await DBHelper.eliminar(_productos[index].id);
              Navigator.pop(context);
              _cargarProductos();
            },
            child: const Text('Eliminar'),
          ),
        ],
      ),
    );
  }

  Future<void> _irAgregar() async {
    final nuevo = await Navigator.push<Producto>(
        context, MaterialPageRoute(builder: (_) => const AgregarProductoScreen()));
    if (nuevo != null) {
      await DBHelper.insertar(nuevo);
      _cargarProductos();
    }
  }

  Future<void> _irEditar(int index) async {
    final editado = await Navigator.push<Producto>(
        context, MaterialPageRoute(
            builder: (_) => AgregarProductoScreen(productoExistente: _productos[index])));
    if (editado != null) {
      await DBHelper.actualizar(editado);
      _cargarProductos();
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AnglowColors.bg,
      body: Row(children: [
        const AnglowSidebar(),
        Expanded(
          child: Padding(
            padding: const EdgeInsets.all(32),
            child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
              // Header
              Row(mainAxisAlignment: MainAxisAlignment.spaceBetween, children: [
                Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
                  const Text('Gestión de productos',
                      style: TextStyle(fontSize: 22, fontWeight: FontWeight.w500, color: AnglowColors.textPrimary)),
                  const SizedBox(height: 4),
                  Text('Anglow · ${_productos.length} productos',
                      style: const TextStyle(fontSize: 13, color: AnglowColors.textMuted)),
                ]),
                ElevatedButton.icon(
                  onPressed: _irAgregar,
                  style: ElevatedButton.styleFrom(
                    backgroundColor: AnglowColors.purple,
                    foregroundColor: Colors.white,
                    padding: const EdgeInsets.symmetric(horizontal: 18, vertical: 13),
                    shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(10)),
                    elevation: 0,
                  ),
                  icon: const Icon(Icons.add, size: 18),
                  label: const Text('Nuevo producto', style: TextStyle(fontSize: 13)),
                ),
              ]),
              const SizedBox(height: 28),

              // Stats
              Row(children: [
                _statCard('Total productos', '${_productos.length}',
                    Icons.inventory_2_outlined, AnglowColors.purple, AnglowColors.purpleLight),
                const SizedBox(width: 14),
                _statCard('Stock bajo', '${_productos.where((p) => p.cantidad < 5).length}',
                    Icons.warning_amber_outlined, AnglowColors.red, AnglowColors.redLight),
                const SizedBox(width: 14),
                _statCard(
                    'Valor inventario',
                    '\$${_productos.fold(0.0, (s, p) => s + p.precio * p.cantidad).toStringAsFixed(0)}',
                    Icons.attach_money, AnglowColors.green, AnglowColors.greenLight),
              ]),
              const SizedBox(height: 24),

              // Tabla
              Expanded(
                child: Container(
                  decoration: BoxDecoration(
                    color: AnglowColors.surface,
                    borderRadius: BorderRadius.circular(14),
                    border: Border.all(color: AnglowColors.border, width: 0.5),
                  ),
                  child: Column(children: [
                    Padding(
                      padding: const EdgeInsets.fromLTRB(20, 16, 20, 12),
                      child: Row(mainAxisAlignment: MainAxisAlignment.spaceBetween, children: [
                        const Text('Listado de productos',
                            style: TextStyle(fontSize: 14, fontWeight: FontWeight.w500, color: AnglowColors.textPrimary)),
                        SizedBox(
                          width: 200,
                          child: TextField(
                            onChanged: (v) => setState(() => _busqueda = v),
                            style: const TextStyle(fontSize: 13, color: AnglowColors.textPrimary),
                            decoration: InputDecoration(
                              hintText: 'Buscar...',
                              hintStyle: const TextStyle(color: AnglowColors.textMuted, fontSize: 13),
                              prefixIcon: const Icon(Icons.search, size: 16, color: AnglowColors.textMuted),
                              filled: true,
                              fillColor: AnglowColors.bg,
                              border: OutlineInputBorder(
                                  borderRadius: BorderRadius.circular(9),
                                  borderSide: const BorderSide(color: AnglowColors.border)),
                              enabledBorder: OutlineInputBorder(
                                  borderRadius: BorderRadius.circular(9),
                                  borderSide: const BorderSide(color: AnglowColors.border, width: 0.5)),
                              isDense: true,
                              contentPadding: const EdgeInsets.symmetric(vertical: 10),
                            ),
                          ),
                        ),
                      ]),
                    ),
                    const Divider(height: 1, color: AnglowColors.border),

                    // Encabezados tabla
                    Container(
                      color: const Color(0xFFFAFAFE),
                      padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 10),
                      child: const Row(children: [
                        Expanded(child: Text('PRODUCTO',
                            style: TextStyle(fontSize: 11, color: AnglowColors.textMuted, letterSpacing: 0.5))),
                        SizedBox(width: 100, child: Text('PRECIO',
                            style: TextStyle(fontSize: 11, color: AnglowColors.textMuted, letterSpacing: 0.5))),
                        SizedBox(width: 90, child: Text('STOCK',
                            style: TextStyle(fontSize: 11, color: AnglowColors.textMuted, letterSpacing: 0.5))),
                        SizedBox(width: 110, child: Text('ESTADO',
                            style: TextStyle(fontSize: 11, color: AnglowColors.textMuted, letterSpacing: 0.5))),
                        SizedBox(width: 100, child: Text('ACCIONES',
                            style: TextStyle(fontSize: 11, color: AnglowColors.textMuted, letterSpacing: 0.5))),
                      ]),
                    ),
                    const Divider(height: 1, color: AnglowColors.border),

                    // Lista
                    Expanded(
                      child: _filtrados.isEmpty
                          ? Center(
                              child: Column(mainAxisSize: MainAxisSize.min, children: [
                                Icon(Icons.inventory_2_outlined,
                                    size: 52, color: AnglowColors.textMuted.withOpacity(0.4)),
                                const SizedBox(height: 12),
                                const Text('Sin productos aún',
                                    style: TextStyle(color: AnglowColors.textMuted, fontSize: 14)),
                                const SizedBox(height: 6),
                                const Text('Pulsa "Nuevo producto" para comenzar',
                                    style: TextStyle(color: AnglowColors.textMuted, fontSize: 12)),
                              ]),
                            )
                          : ListView.separated(
                              itemCount: _filtrados.length,
                              separatorBuilder: (_, __) => const Divider(height: 1, color: AnglowColors.border),
                              itemBuilder: (context, i) {
                                final p = _filtrados[i];
                                final real = _productos.indexOf(p);
                                return _productoRow(
                                  p,
                                  () => _irEditar(real),
                                  () => _confirmarEliminar(real),
                                  () => Navigator.push(context,
                                      MaterialPageRoute(builder: (_) => DetalleProductoScreen(producto: p))),
                                );
                              },
                            ),
                    ),
                  ]),
                ),
              ),
            ]),
          ),
        ),
      ]),
    );
  }

  Widget _statCard(String label, String value, IconData icon, Color color, Color bgColor) {
    return Expanded(
      child: Container(
        padding: const EdgeInsets.all(18),
        decoration: BoxDecoration(
          color: AnglowColors.surface,
          borderRadius: BorderRadius.circular(12),
          border: Border.all(color: AnglowColors.border, width: 0.5),
        ),
        child: Row(children: [
          Container(
            width: 42, height: 42,
            decoration: BoxDecoration(color: bgColor, borderRadius: BorderRadius.circular(10)),
            child: Icon(icon, color: color, size: 20),
          ),
          const SizedBox(width: 14),
          Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
            Text(label, style: const TextStyle(fontSize: 11, color: AnglowColors.textMuted, letterSpacing: 0.3)),
            const SizedBox(height: 4),
            Text(value, style: const TextStyle(fontSize: 22, fontWeight: FontWeight.w500, color: AnglowColors.textPrimary)),
          ]),
        ]),
      ),
    );
  }

  Widget _productoRow(Producto p, VoidCallback onEdit, VoidCallback onDelete, VoidCallback onView) {
    Color color; Color bgColor; String estado;
    if (p.cantidad < 5) {
      color = AnglowColors.red; bgColor = AnglowColors.redLight; estado = 'Stock bajo';
    } else if (p.cantidad < 15) {
      color = AnglowColors.amber; bgColor = AnglowColors.amberLight; estado = 'Stock medio';
    } else {
      color = AnglowColors.green; bgColor = AnglowColors.greenLight; estado = 'Activo';
    }

    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 12),
      child: Row(children: [
        Expanded(child: Row(children: [
          Container(
            width: 34, height: 34,
            decoration: BoxDecoration(color: AnglowColors.purpleLight, borderRadius: BorderRadius.circular(8)),
            child: Center(child: Text(p.nombre[0].toUpperCase(),
                style: const TextStyle(color: AnglowColors.purple, fontWeight: FontWeight.w600, fontSize: 13))),
          ),
          const SizedBox(width: 12),
          Text(p.nombre, style: const TextStyle(fontSize: 13, color: AnglowColors.textPrimary, fontWeight: FontWeight.w500)),
        ])),
        SizedBox(width: 100, child: Text('\$${p.precio.toStringAsFixed(2)}',
            style: const TextStyle(fontSize: 13, color: AnglowColors.textBody))),
        SizedBox(width: 90, child: Text('${p.cantidad} un.',
            style: const TextStyle(fontSize: 13, color: AnglowColors.textBody))),
        SizedBox(width: 110, child: Container(
          padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 4),
          decoration: BoxDecoration(color: bgColor, borderRadius: BorderRadius.circular(20)),
          child: Text(estado, style: TextStyle(fontSize: 11, color: color, fontWeight: FontWeight.w500)),
        )),
        SizedBox(width: 100, child: Row(children: [
          _actionBtn(Icons.visibility_outlined, onView),
          const SizedBox(width: 6),
          _actionBtn(Icons.edit_outlined, onEdit),
          const SizedBox(width: 6),
          _actionBtn(Icons.delete_outline, onDelete),
        ])),
      ]),
    );
  }

  Widget _actionBtn(IconData icon, VoidCallback onTap) => InkWell(
    onTap: onTap,
    borderRadius: BorderRadius.circular(7),
    child: Container(
      width: 30, height: 30,
      decoration: BoxDecoration(
        color: AnglowColors.bg,
        border: Border.all(color: AnglowColors.border, width: 0.5),
        borderRadius: BorderRadius.circular(7),
      ),
      child: Icon(icon, size: 15, color: AnglowColors.textMuted),
    ),
  );
}