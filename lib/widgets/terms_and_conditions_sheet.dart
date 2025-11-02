import 'package:flutter/material.dart';
import 'package:renta_app/widgets/custom_button.dart';

class TermsAndConditionsSheet extends StatelessWidget {
  const TermsAndConditionsSheet({super.key});

  @override
  Widget build(BuildContext context) {
    return Container(
      height: MediaQuery.of(context).size.height * 0.8,
      padding: const EdgeInsets.fromLTRB(24, 24, 24, 16),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // Header
          const Text(
            "Terms & Conditions",
            style: TextStyle(fontSize: 24, fontWeight: FontWeight.bold),
          ),
          const SizedBox(height: 16),

          // Scrollable Content
          const Expanded(
            child: SingleChildScrollView(
              child: Text(
                // --- START OF YOUR T&C TEXT ---
                "Welcome to Renta.\n\n"
                "By creating an account, you agree to these terms:\n\n"
                "1. Eligibility\n"
                "You must be at least 18 years old to use our service. You are responsible for maintaining the confidentiality of your account and password.\n\n"
                "2. Bookings and Payments\n"
                "All bookings are subject to availability. Payment must be made in full at the time of booking. Cancellations are subject to the property's cancellation policy, which will be displayed during the booking process.\n\n"
                "3. User Conduct\n"
                "You agree not to use the service for any unlawful purpose. You are solely responsible for all your activity in connection with the service.\n\n"
                "4. Limitation of Liability\n"
                "Renta acts as an intermediary between you and the property provider. We are not liable for any issues, damages, or disputes that arise from your stay.\n\n"
                "5. Changes to Terms\n"
                "We reserve the right to modify these terms at any time. We will notify you of any changes by posting the new terms on this site.\n\n"
                "Thank you for using Renta."
                // --- END OF YOUR T&C TEXT ---
                ,
                style: TextStyle(fontSize: 16, height: 1.5),
              ),
            ),
          ),

          const SizedBox(height: 24),

          CustomButton(
            text: "Done",
            onPressed: () {
              Navigator.pop(context); // Closes the bottom sheet
            },
          ),
        ],
      ),
    );
  }
}
