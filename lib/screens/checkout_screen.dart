import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

import '../theme/app_theme.dart';

class CheckoutScreen extends StatefulWidget {
  const CheckoutScreen({super.key});

  @override
  State<CheckoutScreen> createState() => _CheckoutScreenState();
}

class _CheckoutScreenState extends State<CheckoutScreen> {
  int _currentStep = 0;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text(
          'Checkout',
          style: GoogleFonts.epilogue(fontSize: 20, fontWeight: FontWeight.w600),
        ),
      ),
      body: Stepper(
        currentStep: _currentStep,
        onStepContinue: () {
          if (_currentStep < 3) {
            setState(() => _currentStep++);
          } else {
            _showOrderConfirmation();
          }
        },
        controlsBuilder: (context, details) {
          return Padding(
            padding: const EdgeInsets.only(top: 24),
            child: ElevatedButton(
              onPressed: details.onStepContinue,
              child: Text(
                _currentStep == 3 ? 'Place Order' : 'Continue',
                style: GoogleFonts.manrope(fontSize: 12, fontWeight: FontWeight.w600),
              ),
            ),
          );
        },
        steps: [
          Step(
            title: Text('Delivery Address', style: GoogleFonts.manrope(fontWeight: FontWeight.w600)),
            content: _buildAddressForm(),
            isActive: _currentStep >= 0,
            state: _currentStep > 0 ? StepState.complete : StepState.indexed,
          ),
          Step(
            title: Text('Contact Details', style: GoogleFonts.manrope(fontWeight: FontWeight.w600)),
            content: _buildContactForm(),
            isActive: _currentStep >= 1,
            state: _currentStep > 1 ? StepState.complete : StepState.indexed,
          ),
          Step(
            title: Text('Payment Method', style: GoogleFonts.manrope(fontWeight: FontWeight.w600)),
            content: _buildPaymentForm(),
            isActive: _currentStep >= 2,
            state: _currentStep > 2 ? StepState.complete : StepState.indexed,
          ),
          Step(
            title: Text('Order Summary', style: GoogleFonts.manrope(fontWeight: FontWeight.w600)),
            content: _buildOrderSummary(),
            isActive: _currentStep >= 3,
            state: _currentStep > 3 ? StepState.complete : StepState.indexed,
          ),
        ],
      ),
    );
  }

  Widget _buildAddressForm() {
    return Column(
      children: [
        TextFormField(
          decoration: const InputDecoration(labelText: 'Full Name'),
        ),
        const SizedBox(height: 16),
        TextFormField(
          decoration: const InputDecoration(labelText: 'Address Line 1'),
        ),
        const SizedBox(height: 16),
        Row(
          children: [
            Expanded(
              child: TextFormField(
                decoration: const InputDecoration(labelText: 'City'),
              ),
            ),
            const SizedBox(width: 16),
            Expanded(
              child: TextFormField(
                decoration: const InputDecoration(labelText: 'Postal Code'),
              ),
            ),
          ],
        ),
      ],
    );
  }

  Widget _buildContactForm() {
    return Column(
      children: [
        TextFormField(
          decoration: const InputDecoration(labelText: 'Email Address'),
        ),
        const SizedBox(height: 16),
        TextFormField(
          decoration: const InputDecoration(labelText: 'Phone Number'),
        ),
      ],
    );
  }

  Widget _buildPaymentForm() {
    return Column(
      children: [
        ListTile(
          leading: const Icon(Icons.credit_card),
          title: const Text('Credit Card'),
          subtitle: const Text('•••• 8821'),
          trailing: const Icon(Icons.check_circle, color: AppTheme.primary),
          contentPadding: EdgeInsets.zero,
        ),
        ListTile(
          leading: const Icon(Icons.phone_iphone),
          title: const Text('Apple Pay'),
          trailing: const Icon(Icons.arrow_forward_ios, size: 16),
          contentPadding: EdgeInsets.zero,
        ),
      ],
    );
  }

  Widget _buildOrderSummary() {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          'Estimated Total: \$454.65',
          style: GoogleFonts.epilogue(fontSize: 18, fontWeight: FontWeight.w600),
        ),
        const SizedBox(height: 8),
        Text(
          'Includes shipping and tax',
          style: GoogleFonts.manrope(fontSize: 12, color: AppTheme.secondary),
        ),
      ],
    );
  }

  void _showOrderConfirmation() {
    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        title: const Text('Order Placed!'),
        content: const Text('Your order has been successfully placed.'),
        actions: [
          TextButton(
            onPressed: () {
              Navigator.of(context).pushNamedAndRemoveUntil('/home', (route) => false);
            },
            child: const Text('Continue Shopping'),
          ),
        ],
      ),
    );
  }
}