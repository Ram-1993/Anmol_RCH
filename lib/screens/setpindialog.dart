import 'package:anmol/screens/dashboard.dart';
import 'package:anmol/screens/splash_screen.dart';
import 'package:flutter/material.dart';

import '../utils/sync_state.dart';


class SetPinDialog extends StatefulWidget {
  const SetPinDialog({super.key});

  @override
  State<SetPinDialog> createState() => _SetPinDialogState();
}

class _SetPinDialogState extends State<SetPinDialog> {
  final _formKey = GlobalKey<FormState>();
  final TextEditingController _pinController = TextEditingController();
  final TextEditingController _confirmPinController = TextEditingController();

  bool _isLoading = false;

  Future<void> _submit() async {
    if (!_formKey.currentState!.validate()) return;

    setState(() => _isLoading = true);

    try {
      // Save PIN using your existing API or secure storage logic.
      await Future.delayed(const Duration(seconds: 1)); // Replace with actual PIN save operation.

      // Mark PIN as successfully set only after saving succeeds.
      await SyncState.setPinSet(true);

      if (!mounted) return;

      // Redirect to Dashboard and clear previous routes/dialogs.
      Navigator.of(context, rootNavigator: true).pushAndRemoveUntil(
        MaterialPageRoute(
          builder: (context) => const Dashboard(),
        ),
            (route) => false,
      );
    } catch (e) {
      if (!mounted) return;

      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text("Failed to set PIN: $e")),
      );
    } finally {
      if (mounted) {
        setState(() => _isLoading = false);
      }
    }
  }

  void _clear() {
    _pinController.clear();
    _confirmPinController.clear();
  }

  @override
  Widget build(BuildContext context) {
    return Dialog(
      backgroundColor: const Color(0xFF8CAF2E),
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(8),
      ),
      child: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 30),
        child: Form(
          key: _formKey,
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              /// Title
              const Text(
                "Set PIN",
                style: TextStyle(
                  fontSize: 22,
                  color: Colors.white,
                  fontWeight: FontWeight.w500,
                ),
              ),
              const SizedBox(height: 25),

              /// Enter PIN
              TextFormField(
                controller: _pinController,
                keyboardType: TextInputType.number,
                obscureText: true,
                maxLength: 6,
                decoration: _inputDecoration("Enter New 6 Digits PIN"),
                validator: (value) {
                  if (value == null || value.isEmpty) {
                    return "Please enter PIN";
                  }
                  if (value.length != 6) {
                    return "PIN must be 6 digits";
                  }
                  return null;
                },
              ),

              const SizedBox(height: 10),

              /// Confirm PIN
              TextFormField(
                controller: _confirmPinController,
                keyboardType: TextInputType.number,
                obscureText: true,
                maxLength: 6,
                decoration: _inputDecoration("Confirm New 6 Digits PIN"),
                validator: (value) {
                  if (value == null || value.isEmpty) {
                    return "Please confirm PIN";
                  }
                  if (value != _pinController.text) {
                    return "PIN does not match";
                  }
                  return null;
                },
              ),

              const SizedBox(height: 20),

              /// Submit Button
              SizedBox(
                width: double.infinity,
                height: 50,
                child: ElevatedButton(
                  style: _buttonStyle(),
                  onPressed: _isLoading ? null : _submit,
                  child: _isLoading
                      ? const CircularProgressIndicator(
                    color: Colors.white,
                  )
                      : const Text("SUBMIT"),

                ),

              ),

              const SizedBox(height: 15),

              /// Clear & Cancel
              Row(
                children: [
                  Expanded(
                    child: SizedBox(
                      height: 45,
                      child: ElevatedButton(
                        style: _buttonStyle(),
                        onPressed: _clear,
                        child: const Text("CLEAR"),
                      ),
                    ),
                  ),
                  const SizedBox(width: 10),
                  Expanded(
                    child: SizedBox(
                      height: 45,
                      child: ElevatedButton(
                        style: _buttonStyle(),
                        onPressed: () => Navigator.pop(context),
                        child: const Text("CANCEL"),
                      ),
                    ),
                  ),
                ],
              ),
            ],
          ),
        ),
      ),
    );
  }

  InputDecoration _inputDecoration(String hint) {
    return InputDecoration(
      hintText: hint,
      counterText: "",
      filled: true,
      fillColor: const Color(0xFF99B63A),
      border: OutlineInputBorder(
        borderRadius: BorderRadius.circular(4),
        borderSide: BorderSide.none,
      ),
    );
  }

  ButtonStyle _buttonStyle() {
    return ElevatedButton.styleFrom(
      backgroundColor: const Color(0xFF5C730E),
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(4),
      ),
    );
  }
}