// lib/presentation/checkout/checkout_page.dart
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import '../../application/state/app_state.dart';
import '../../core/utils/money.dart';
import '../../data/datasources/memory.dart' show MemoryDataSource;
import '../../domain/entities/entities.dart';

enum ShippingType { innerCity, suburban, express }

enum PaymentMethod { cod, momo, vnpay }

class CheckoutPage extends StatefulWidget {
  const CheckoutPage({super.key});

  @override
  State<CheckoutPage> createState() => _CheckoutPageState();
}

class _CheckoutPageState extends State<CheckoutPage> {
  // Form
  final _nameCtl = TextEditingController();
  final _phoneCtl = TextEditingController();
  final _addrCtl = TextEditingController();

  // Coupon
  final _couponCtl = TextEditingController();
  String? _couponError;
  int _couponPercent = 0;

  // chọn ship/pay
  ShippingType _ship = ShippingType.innerCity;
  PaymentMethod _pay = PaymentMethod.cod;

  static const Map<String, int> _couponTable = {
    'SALE10': 10,
    'SPORTS15': 15,
    'FREESHIP': 0,
  };

  @override
  void initState() {
    super.initState();
    final app = context.read<AppState>();
    _nameCtl.text = app.address?.fullName ?? '';
    _phoneCtl.text = app.address?.phone ?? '';
    _addrCtl.text = [
      app.address?.line1 ?? '',
      app.address?.city ?? '',
    ].where((e) => e.trim().isNotEmpty).join(', ');
  }

  @override
  void dispose() {
    _nameCtl.dispose();
    _phoneCtl.dispose();
    _addrCtl.dispose();
    _couponCtl.dispose();
    super.dispose();
  }

  int _shippingFee(ShippingType t) {
    switch (t) {
      case ShippingType.innerCity:
        return 15000;
      case ShippingType.suburban:
        return 30000;
      case ShippingType.express:
        return 45000;
    }
  }

  void _applyCoupon() {
    final code = _couponCtl.text.trim().toUpperCase();
    if (code.isEmpty) {
      setState(() {
        _couponPercent = 0;
        _couponError = 'Nhập mã giảm giá';
      });
      return;
    }
    final p = _couponTable[code];
    if (p != null) {
      setState(() {
        _couponPercent = p;
        _couponError = null;
      });
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text('Áp dụng mã $code: giảm $_couponPercent%')),
      );
    } else {
      setState(() {
        _couponPercent = 0;
        _couponError = 'Mã không hợp lệ';
      });
    }
  }

  ({int subtotal, int shipFee, int discount, int total}) _calc(
      List<CartItem> items) {
    final int subtotal =
        items.fold<int>(0, (t, it) => t + it.book.salePrice * it.qty);
    final int shipFee = _shippingFee(_ship);
    final int discount = (subtotal * _couponPercent ~/ 100);
    final int total = (subtotal + shipFee - discount).clamp(0, 1 << 31);
    return (
      subtotal: subtotal,
      shipFee: shipFee,
      discount: discount,
      total: total
    );
  }

  Future<void> _placeOrder(List<CartItem> items) async {
    if (items.isEmpty) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('Giỏ hàng trống')),
      );
      return;
    }
    if (_nameCtl.text.trim().isEmpty ||
        _phoneCtl.text.trim().isEmpty ||
        _addrCtl.text.trim().isEmpty) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('Vui lòng điền đủ thông tin người nhận')),
      );
      return;
    }

    // mô phỏng thanh toán ví/QR
    switch (_pay) {
      case PaymentMethod.cod:
        break;
      case PaymentMethod.momo:
      case PaymentMethod.vnpay:
        final ok = await showDialog<bool>(
          context: context,
          builder: (_) => AlertDialog(
            title: Text(_pay == PaymentMethod.momo
                ? 'Thanh toán MoMo'
                : 'Thanh toán VNPay'),
            content: const Text('Mô phỏng thanh toán thành công.'),
            actions: [
              TextButton(
                  onPressed: () => Navigator.pop(context, true),
                  child: const Text('OK')),
            ],
          ),
        );
        if (ok != true) return;
        break;
    }

    final pricing = _calc(items);
    final app = context.read<AppState>();

    final orderId = await app.placeOrderFromCart(
      fullName: _nameCtl.text.trim(),
      phone: _phoneCtl.text.trim(),
      addressLine: _addrCtl.text.trim(),
      paymentMethodText: switch (_pay) {
        PaymentMethod.cod => 'COD',
        PaymentMethod.momo => 'MoMo',
        PaymentMethod.vnpay => 'VNPay',
      },
      shippingText: switch (_ship) {
        ShippingType.innerCity => 'Nội thành',
        ShippingType.suburban => 'Ngoại thành',
        ShippingType.express => 'Hoả tốc',
      },
      subtotal: pricing.subtotal,
      shippingFee: pricing.shipFee,
      discount: pricing.discount,
      total: pricing.total,
    );

    if (!mounted) return;
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(content: Text('Đặt hàng thành công (#$orderId)')),
    );

    // Không crash nếu chưa có /orders
    if (Navigator.canPop(context)) {
      Navigator.of(context).popUntil((r) => r.isFirst);
    } else {
      Navigator.of(context).pushNamed('/orders');
    }
  }

  @override
  Widget build(BuildContext context) {
    final app = context.watch<AppState>();
    final items = app.cart;
    final pricing = _calc(items);

    final bottomInset = MediaQuery.of(context).viewInsets.bottom;

    return Scaffold(
      resizeToAvoidBottomInset: true,
      appBar: AppBar(title: const Text('Thanh toán')),
      body: SafeArea(
        child: SingleChildScrollView(
          keyboardDismissBehavior: ScrollViewKeyboardDismissBehavior.onDrag,
          padding: EdgeInsets.fromLTRB(12, 12, 12, 12 + bottomInset + 72),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              // ===== Thông tin khách hàng =====
              _sectionTitle(context, 'Thông tin khách hàng'),
              Card(
                child: Padding(
                  padding: const EdgeInsets.all(12),
                  child: Column(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      TextField(
                        controller: _nameCtl,
                        decoration: const InputDecoration(
                          labelText: 'Họ và tên',
                          border: OutlineInputBorder(),
                        ),
                        textInputAction: TextInputAction.next,
                      ),
                      const SizedBox(height: 8),
                      TextField(
                        controller: _phoneCtl,
                        keyboardType: TextInputType.phone,
                        decoration: const InputDecoration(
                          labelText: 'Số điện thoại',
                          border: OutlineInputBorder(),
                        ),
                        textInputAction: TextInputAction.next,
                      ),
                      const SizedBox(height: 8),
                      TextField(
                        controller: _addrCtl,
                        decoration: const InputDecoration(
                          labelText: 'Địa chỉ nhận hàng',
                          border: OutlineInputBorder(),
                        ),
                        minLines: 1,
                        maxLines: 2,
                        textInputAction: TextInputAction.done,
                      ),
                    ],
                  ),
                ),
              ),

              const SizedBox(height: 12),

              // ===== Mã giảm giá =====
              _sectionTitle(context, 'Mã giảm giá'),
              Card(
                child: Padding(
                  padding: const EdgeInsets.all(12),
                  child: TextField(
                    controller: _couponCtl,
                    decoration: InputDecoration(
                      hintText: 'Nhập mã (SALE10, SPORTS15, FREESHIP...)',
                      border: const OutlineInputBorder(),
                      errorText: _couponError,
                      suffixIcon: TextButton(
                        onPressed: _applyCoupon,
                        child: const Text('Áp dụng'),
                      ),
                    ),
                    onSubmitted: (_) => _applyCoupon(),
                  ),
                ),
              ),

              const SizedBox(height: 12),

              // ===== Giao hàng =====
              _sectionTitle(context, 'Hình thức giao hàng'),
              Card(
                child: Column(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    RadioListTile<ShippingType>(
                      value: ShippingType.innerCity,
                      groupValue: _ship,
                      onChanged: (v) => setState(() {
                        if (v != null) _ship = v;
                      }),
                      title: const Text('Nội thành (tiết kiệm)'),
                      subtitle: Text(
                        'Phí: ${formatVnd(_shippingFee(ShippingType.innerCity))} • 1–2 ngày',
                        maxLines: 1,
                        overflow: TextOverflow.ellipsis,
                      ),
                    ),
                    RadioListTile<ShippingType>(
                      value: ShippingType.suburban,
                      groupValue: _ship,
                      onChanged: (v) => setState(() {
                        if (v != null) _ship = v;
                      }),
                      title: const Text('Ngoại thành'),
                      subtitle: Text(
                        'Phí: ${formatVnd(_shippingFee(ShippingType.suburban))} • 2–4 ngày',
                        maxLines: 1,
                        overflow: TextOverflow.ellipsis,
                      ),
                    ),
                    RadioListTile<ShippingType>(
                      value: ShippingType.express,
                      groupValue: _ship,
                      onChanged: (v) => setState(() {
                        if (v != null) _ship = v;
                      }),
                      title: const Text('Hoả tốc (trong ngày)'),
                      subtitle: Text(
                        'Phí: ${formatVnd(_shippingFee(ShippingType.express))}',
                        maxLines: 1,
                        overflow: TextOverflow.ellipsis,
                      ),
                    ),
                  ],
                ),
              ),

              const SizedBox(height: 12),

              // ===== Phương thức thanh toán =====
              _sectionTitle(context, 'Phương thức thanh toán'),
              Card(
                child: Column(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    RadioListTile<PaymentMethod>(
                      value: PaymentMethod.cod,
                      groupValue: _pay,
                      onChanged: (v) => setState(() {
                        if (v != null) _pay = v;
                      }),
                      title: const Text('Thanh toán khi nhận hàng (COD)'),
                    ),
                    RadioListTile<PaymentMethod>(
                      value: PaymentMethod.momo,
                      groupValue: _pay,
                      onChanged: (v) => setState(() {
                        if (v != null) _pay = v;
                      }),
                      title: const Text('Ví MoMo'),
                    ),
                    RadioListTile<PaymentMethod>(
                      value: PaymentMethod.vnpay,
                      groupValue: _pay,
                      onChanged: (v) => setState(() {
                        if (v != null) _pay = v;
                      }),
                      title: const Text('VNPay QR'),
                    ),
                  ],
                ),
              ),

              const SizedBox(height: 12),

              // ===== Sản phẩm =====
              _sectionTitle(context, 'Sản phẩm'),
              ...items.map((it) => Card(
                    child: ListTile(
                      leading: ClipRRect(
                        borderRadius: BorderRadius.circular(8),
                        child: SizedBox(
                          width: 56,
                          height: 56,
                          child: it.book.image != null
                              ? MemoryDataSource.safeImage(it.book.image,
                                  fit: BoxFit.cover)
                              : Container(color: Colors.black12),
                        ),
                      ),
                      title: Text(it.book.title,
                          maxLines: 1, overflow: TextOverflow.ellipsis),
                      subtitle:
                          Text('${it.qty} × ${formatVnd(it.book.salePrice)}'),
                      trailing: Text(
                        formatVnd(it.book.salePrice * it.qty),
                        style: const TextStyle(fontWeight: FontWeight.w700),
                      ),
                    ),
                  )),

              const SizedBox(height: 12),

              // ===== Tổng tiền =====
              Card(
                child: Padding(
                  padding: const EdgeInsets.all(12),
                  child: Builder(builder: (_) {
                    final p = _calc(items);
                    return Column(
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        _line('Tạm tính', formatVnd(p.subtotal)),
                        _line('Phí vận chuyển', formatVnd(p.shipFee)),
                        _line('Giảm giá (${_couponPercent}%)',
                            '-${formatVnd(p.discount)}'),
                        const Divider(),
                        _line('TỔNG', formatVnd(p.total), bold: true),
                      ],
                    );
                  }),
                ),
              ),
            ],
          ),
        ),
      ),
      bottomNavigationBar: SafeArea(
        minimum: const EdgeInsets.fromLTRB(12, 8, 12, 12),
        child: SizedBox(
          width: double.infinity,
          child: FilledButton.icon(
            onPressed: app.cart.isEmpty ? null : () => _placeOrder(app.cart),
            icon: const Icon(Icons.lock),
            label: Text('Thanh toán ${formatVnd(pricing.total)}'),
          ),
        ),
      ),
    );
  }

  Widget _sectionTitle(BuildContext context, String text) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 8),
      child: Text(
        text,
        style: Theme.of(context)
            .textTheme
            .titleMedium
            ?.copyWith(fontWeight: FontWeight.w700),
      ),
    );
  }

  Widget _line(String label, String value, {bool bold = false}) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 6),
      child: Row(
        children: [
          Expanded(child: Text(label)),
          Text(value,
              style: TextStyle(
                  fontWeight: bold ? FontWeight.w800 : FontWeight.w500)),
        ],
      ),
    );
  }
}
