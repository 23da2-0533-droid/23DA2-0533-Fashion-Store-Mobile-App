import 'package:flutter/material.dart';

class StepProgressIndicator extends StatelessWidget {
  final int currentStep;
  final int totalSteps;
  final List<String> labels;

  const StepProgressIndicator({
    super.key,
    required this.currentStep,
    required this.totalSteps,
    required this.labels,
  });

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        // Progress bar
        Row(
          children: List.generate(totalSteps, (index) {
            final isCompleted = index < currentStep;
            final isCurrent = index == currentStep;
            
            return Expanded(
              child: Container(
                height: 4,
                margin: EdgeInsets.only(right: index < totalSteps - 1 ? 8 : 0),
                decoration: BoxDecoration(
                  borderRadius: BorderRadius.circular(2),
                  color: isCompleted || isCurrent
                      ? const Color(0xFF1A1A1A)
                      : const Color(0xFFE0D8CE),
                ),
              ),
            );
          }),
        ),
        const SizedBox(height: 16),
        
        // Labels
        Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: List.generate(totalSteps, (index) {
            final isCompleted = index < currentStep;
            final isCurrent = index == currentStep;
            
            return Column(
              children: [
                CircleAvatar(
                  radius: 18,
                  backgroundColor: isCompleted || isCurrent
                      ? const Color(0xFF1A1A1A)
                      : const Color(0xFFF5F0EA),
                  child: Text(
                    '${index + 1}',
                    style: TextStyle(
                      color: isCompleted || isCurrent ? Colors.white : const Color(0xFF888888),
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                ),
                const SizedBox(height: 8),
                Text(
                  labels[index],
                  style: TextStyle(
                    fontSize: 9,
                    fontWeight: isCompleted || isCurrent ? FontWeight.bold : FontWeight.normal,
                    letterSpacing: 1.0,
                    color: isCompleted || isCurrent ? const Color(0xFF1A1A1A) : const Color(0xFF888888),
                  ),
                  textAlign: TextAlign.center,
                ),
              ],
            );
          }),
        ),
      ],
    );
  }
}
