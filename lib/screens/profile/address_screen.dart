import 'package:material_ui/material_ui.dart';
import '../../data/sample_data.dart';
import '../../models/customer_model.dart';

class AddressScreen extends StatefulWidget {
  const AddressScreen({super.key});

  @override
  State<AddressScreen> createState() => _AddressScreenState();
}

class _AddressScreenState extends State<AddressScreen> {
  static const Color _primaryColor = Color(0xFF0B7285);
  static const Color _bgColor = Color(0xFFF1F5F9);
  static const Color _surfaceColor = Color(0xFFFFFFFF);
  static const Color _textPrimary = Color(0xFF111827);
  static const Color _textSecondary = Color(0xFF64748B);

  late final List<CustomerAddressModel> _addresses =
      List<CustomerAddressModel>.from(SampleData.addresses);

  void _setDefault(String addressId) {
    setState(() {
      for (var i = 0; i < _addresses.length; i++) {
        final item = _addresses[i];
        _addresses[i] = CustomerAddressModel(
          addressId: item.addressId,
          userId: item.userId,
          recipientName: item.recipientName,
          phoneNumber: item.phoneNumber,
          address: item.address,
          city: item.city,
          province: item.province,
          postalCode: item.postalCode,
          defaultAddress: item.addressId == addressId,
        );
      }
    });
  }

  void _openAddAddressSheet() {
    final recipientCtrl =
        TextEditingController(text: SampleData.currentCustomer.fullName);
    final phoneCtrl =
        TextEditingController(text: SampleData.currentCustomer.phoneNumber);
    final streetCtrl = TextEditingController();
    final cityCtrl = TextEditingController(text: 'Phnom Penh');
    final postalCtrl = TextEditingController(text: '12000');

    showModalBottomSheet<void>(
      context: context,
      isScrollControlled: true,
      backgroundColor: _surfaceColor,
      shape: const RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(top: Radius.circular(16)),
      ),
      builder: (ctx) {
        return Padding(
          padding: EdgeInsets.only(
            left: 16,
            right: 16,
            top: 20,
            bottom: MediaQuery.of(ctx).viewInsets.bottom + 20,
          ),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              const Text(
                'Add Delivery Address',
                style: TextStyle(
                  fontSize: 16,
                  fontWeight: FontWeight.w700,
                  color: _textPrimary,
                ),
              ),
              const SizedBox(height: 12),
              TextField(
                controller: recipientCtrl,
                decoration: const InputDecoration(labelText: 'Recipient Name'),
              ),
              TextField(
                controller: phoneCtrl,
                decoration: const InputDecoration(labelText: 'Phone Number'),
              ),
              TextField(
                controller: streetCtrl,
                decoration: const InputDecoration(labelText: 'Street / Sangkat'),
              ),
              Row(
                children: [
                  Expanded(
                    child: TextField(
                      controller: cityCtrl,
                      decoration: const InputDecoration(labelText: 'City/Province'),
                    ),
                  ),
                  const SizedBox(width: 12),
                  Expanded(
                    child: TextField(
                      controller: postalCtrl,
                      decoration: const InputDecoration(labelText: 'Postal Code'),
                    ),
                  ),
                ],
              ),
              const SizedBox(height: 16),
              SizedBox(
                width: double.infinity,
                height: 48,
                child: ElevatedButton(
                  style: ElevatedButton.styleFrom(
                    backgroundColor: _primaryColor,
                    foregroundColor: _surfaceColor,
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(8),
                    ),
                  ),
                  onPressed: () {
                    if (streetCtrl.text.trim().isEmpty) return;
                    final newAddr = CustomerAddressModel(
                      addressId: 'ADDR-00${_addresses.length + 1}',
                      userId: SampleData.currentCustomer.userId,
                      recipientName: recipientCtrl.text.trim(),
                      phoneNumber: phoneCtrl.text.trim(),
                      address: streetCtrl.text.trim(),
                      city: cityCtrl.text.trim(),
                      province: cityCtrl.text.trim(),
                      postalCode: postalCtrl.text.trim(),
                      defaultAddress: _addresses.isEmpty,
                    );
                    setState(() => _addresses.add(newAddr));
                    Navigator.pop(ctx);
                  },
                  child: const Text('Save Address'),
                ),
              ),
            ],
          ),
        );
      },
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: _bgColor,
      appBar: AppBar(
        backgroundColor: _surfaceColor,
        foregroundColor: _textPrimary,
        elevation: 0,
        title: const Text(
          'Saved Addresses',
          style: TextStyle(fontSize: 16, fontWeight: FontWeight.w700),
        ),
      ),
      floatingActionButton: FloatingActionButton.extended(
        backgroundColor: _primaryColor,
        foregroundColor: _surfaceColor,
        onPressed: _openAddAddressSheet,
        icon: const Icon(Icons.add),
        label: const Text('Add Address'),
      ),
      body: ListView.separated(
        padding: const EdgeInsets.all(16),
        itemCount: _addresses.length,
        separatorBuilder: (_, __) => const SizedBox(height: 12),
        itemBuilder: (context, index) {
          final item = _addresses[index];
          return Container(
            padding: const EdgeInsets.all(16),
            decoration: BoxDecoration(
              color: _surfaceColor,
              borderRadius: BorderRadius.circular(12),
              border: Border.all(
                color: item.defaultAddress
                    ? _primaryColor
                    : const Color(0xFFE2E8F0),
              ),
            ),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Text(
                      item.recipientName,
                      style: const TextStyle(
                        fontSize: 15,
                        fontWeight: FontWeight.w700,
                        color: _textPrimary,
                      ),
                    ),
                    if (item.defaultAddress)
                      Container(
                        padding: const EdgeInsets.symmetric(
                          horizontal: 8,
                          vertical: 3,
                        ),
                        decoration: BoxDecoration(
                          color: _primaryColor.withValues(alpha: 0.12),
                          borderRadius: BorderRadius.circular(6),
                        ),
                        child: const Text(
                          'Default',
                          style: TextStyle(
                            fontSize: 11,
                            fontWeight: FontWeight.w700,
                            color: _primaryColor,
                          ),
                        ),
                      ),
                  ],
                ),
                const SizedBox(height: 4),
                Text(
                  item.phoneNumber,
                  style: const TextStyle(fontSize: 12, color: _textSecondary),
                ),
                const SizedBox(height: 6),
                Text(
                  '${item.address}, ${item.city}, ${item.province} (${item.postalCode})',
                  style: const TextStyle(fontSize: 13, color: _textPrimary),
                ),
                if (!item.defaultAddress) ...[
                  const SizedBox(height: 10),
                  TextButton(
                    onPressed: () => _setDefault(item.addressId),
                    child: const Text(
                      'Set as Default',
                      style: TextStyle(color: _primaryColor),
                    ),
                  ),
                ],
              ],
            ),
          );
        },
      ),
    );
  }
}