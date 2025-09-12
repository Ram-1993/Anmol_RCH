import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../provider/ecs_provider.dart';
import 'package:easy_localization/easy_localization.dart';
class BankSearchField extends ConsumerStatefulWidget {
  final TextEditingController controller;
  const BankSearchField({super.key, required this.controller, required void Function(dynamic _) onChanged});

  @override
  ConsumerState<BankSearchField> createState() => _BankSearchFieldState();
}

class _BankSearchFieldState extends ConsumerState<BankSearchField> {
  List<String> suggestions = [];

  @override
  Widget build(BuildContext context) {
    final ecsProv = ref.watch(ecsProviderProvider);

    return Column(
      children: [
        TextField(
          controller: widget.controller,
          decoration:  InputDecoration(
            labelText: "bank_name".tr(),
            border: OutlineInputBorder(),
          ),
          onChanged: (value) async {
            final results = await ecsProv.searchBankByName(value);
            setState(() {
              suggestions = results.map((e) => e.bankName).toList();
            });
          },
        ),
        if (suggestions.isNotEmpty)
          Container(
            margin: const EdgeInsets.only(top: 4),
            decoration: BoxDecoration(
              border: Border.all(color: Colors.grey.shade300),
              borderRadius: BorderRadius.circular(8),
              color: Colors.white,
            ),
            constraints: const BoxConstraints(maxHeight: 200),
            child: ListView.builder(
              shrinkWrap: true,
              itemCount: suggestions.length,
              itemBuilder: (context, index) {
                final name = suggestions[index];
                return ListTile(
                  title: Text(name),
                  onTap: () {
                    widget.controller.text = name;
                    FocusScope.of(context).unfocus();
                    setState(() => suggestions.clear());
                  },
                );
              },
            ),
          ),
      ],
    );
  }
}
