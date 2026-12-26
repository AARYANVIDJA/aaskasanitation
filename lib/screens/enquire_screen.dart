import 'package:flutter/material.dart';

import '../models/product.dart';
import '../state/enquiry_model.dart';
import '../theme/app_colors.dart';

class EnquireScreen extends StatefulWidget {
  const EnquireScreen({super.key});

  @override
  State<EnquireScreen> createState() => _EnquireScreenState();
}

class _EnquireScreenState extends State<EnquireScreen> {
  final _name = TextEditingController();
  final _phone = TextEditingController();
  final _city = TextEditingController();
  final _note = TextEditingController();
  String? _error;
  bool _sent = false;

  @override
  void dispose() {
    _name.dispose();
    _phone.dispose();
    _city.dispose();
    _note.dispose();
    super.dispose();
  }

  void _submit() {
    if (_name.text.trim().isEmpty || _phone.text.trim().length < 8) {
      setState(() {
        _error = 'Add your name and a phone number.';
        _sent = false;
      });
      return;
    }
    setState(() {
      _error = null;
      _sent = true;
    });
    _name.clear();
    _phone.clear();
    _city.clear();
    _note.clear();
  }

  @override
  Widget build(BuildContext context) {
    final enquiry = EnquiryScope.of(context);
    return ListView(
      padding: const EdgeInsets.fromLTRB(20, 8, 20, 28),
      children: [
        Text(
          'Enquire',
          style: Theme.of(context).textTheme.headlineSmall?.copyWith(fontWeight: FontWeight.w700),
        ),
        const SizedBox(height: 6),
        const Text(
          'Tell us what you need. This stays on the device for now.',
          style: TextStyle(color: AppColors.stone, fontSize: 16),
        ),
        const SizedBox(height: 18),
        if (enquiry.items.isEmpty)
          const _EmptyList()
        else ...[
          Container(
            margin: const EdgeInsets.only(bottom: 10),
            padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 14),
            decoration: BoxDecoration(
              color: AppColors.ink,
              borderRadius: BorderRadius.circular(18),
            ),
            child: Row(
              children: [
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        '${enquiry.items.length} ${enquiry.items.length == 1 ? 'FITTING' : 'FITTINGS'} SELECTED',
                        style: const TextStyle(
                          color: AppColors.brass,
                          fontSize: 11,
                          fontWeight: FontWeight.w700,
                          letterSpacing: 1.1,
                        ),
                      ),
                      const SizedBox(height: 4),
                      Text(
                        'Estimated ${formatInr(enquiry.totalEstimate)}',
                        style: const TextStyle(
                          color: Colors.white,
                          fontSize: 18,
                          fontWeight: FontWeight.w700,
                        ),
                      ),
                    ],
                  ),
                ),
                TextButton(
                  style: TextButton.styleFrom(foregroundColor: AppColors.brassSoft),
                  onPressed: enquiry.clear,
                  child: const Text('Clear all'),
                ),
              ],
            ),
          ),
          for (var i = 0; i < enquiry.items.length; i++)
            Padding(
              padding: const EdgeInsets.only(bottom: 8),
              child: Container(
                padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 10),
                decoration: BoxDecoration(
                  color: AppColors.paper,
                  borderRadius: BorderRadius.circular(16),
                  border: Border.all(color: AppColors.line),
                ),
                child: Row(
                  children: [
                    Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            enquiry.items[i].product.name,
                            style: const TextStyle(fontWeight: FontWeight.w700),
                          ),
                          Text(
                            '${enquiry.items[i].finish} · ${formatInr(enquiry.items[i].product.price)}',
                            style: const TextStyle(color: AppColors.stone),
                          ),
                        ],
                      ),
                    ),
                    IconButton(
                      tooltip: 'Remove',
                      onPressed: () => enquiry.removeAt(i),
                      icon: const Icon(Icons.close),
                    ),
                  ],
                ),
              ),
            ),
        ],
        const SizedBox(height: 12),
        TextField(controller: _name, textCapitalization: TextCapitalization.words, decoration: const InputDecoration(labelText: 'Name')),
        const SizedBox(height: 10),
        TextField(controller: _phone, keyboardType: TextInputType.phone, decoration: const InputDecoration(labelText: 'Phone')),
        const SizedBox(height: 10),
        TextField(controller: _city, textCapitalization: TextCapitalization.words, decoration: const InputDecoration(labelText: 'City')),
        const SizedBox(height: 10),
        TextField(
          controller: _note,
          minLines: 3,
          maxLines: 5,
          decoration: const InputDecoration(labelText: 'What do you need?', alignLabelWithHint: true),
        ),
        if (_error != null) ...[
          const SizedBox(height: 10),
          Text(_error!, style: const TextStyle(color: Color(0xFF8C3A2F))),
        ],
        if (_sent) ...[
          const SizedBox(height: 10),
          const Text(
            'Enquiry noted on this device. A later step can send it to the company.',
            style: TextStyle(color: AppColors.deep, fontWeight: FontWeight.w600),
          ),
        ],
        const SizedBox(height: 16),
        FilledButton(onPressed: _submit, child: const Text('Send enquiry')),
      ],
    );
  }
}

class _EmptyList extends StatelessWidget {
  const _EmptyList();

  @override
  Widget build(BuildContext context) {
    return Container(
      width: double.infinity,
      margin: const EdgeInsets.only(bottom: 8),
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: AppColors.paper,
        borderRadius: BorderRadius.circular(16),
        border: Border.all(color: AppColors.line),
      ),
      child: const Text(
        'No fittings added yet. Open a product and tap Add to enquiry.',
        style: TextStyle(color: AppColors.stone, height: 1.4),
      ),
    );
  }
}
