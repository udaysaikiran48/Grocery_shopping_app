import 'package:flutter/material.dart';

class OrderTrackingPage extends StatelessWidget {
  final List<String> steps = [
    'Order Placed',
    'Order Confirmed',
    'Packed',
    'Shipped',
    'Out for Delivery',
    'Delivered'
  ];

  final int currentStep = 3; // Example: Currently "Shipped"

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text('Order Tracking')),
      body: Stepper(
        currentStep: currentStep,
        steps: steps.map((step) {
          int index = steps.indexOf(step);
          return Step(
            title: Text(step),
            content: Text('Status: $step'),
            isActive: index <= currentStep,
            state: index < currentStep
                ? StepState.complete
                : index == currentStep
                ? StepState.editing
                : StepState.indexed,
          );
        }).toList(),
      ),
    );
  }
}
