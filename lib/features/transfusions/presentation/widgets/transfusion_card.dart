import 'package:flutter/material.dart';

import '../../../../core/presentation/utils.dart';
import '../../../../core/presentation/widgets/tag.dart';
import '../../domain/entities/transfusion.dart';

class TransfusionCard extends StatelessWidget {
  final Transfusion transfusion;

  const TransfusionCard({
    super.key,
    required this.transfusion,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(12),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(16),
        boxShadow: [BoxShadow(color: Colors.grey.shade200, blurRadius: 5)],
      ),
      child: Row(
        children: [
          Image.asset('assets/images/logo.png', width: 40),
          const SizedBox(width: 12),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                    '${transfusion.bloodGroup?.name} (${transfusion.units.length} Unit)',
                    style: TextStyle(
                        color: Colors.red, fontWeight: FontWeight.bold)),
                Text(
                    '${calculateAge(transfusion.patient.dateOfBirth)} years old ${transfusion.patient.gender?.name}',
                    style: const TextStyle(fontSize: 16)),
                Row(
                  children: [
                    const Icon(Icons.location_on,
                        size: 14, color: Colors.orange),
                    const SizedBox(width: 4),
                    Expanded(
                        child: Text(transfusion.hospital.location,
                            style: TextStyle(
                                fontSize: 13, color: Colors.grey[700]))),
                  ],
                ),
                const SizedBox(height: 4),
                Row(
                  children: [
                    Tag(
                        label: formatDate(transfusion.usageDate),
                        color: Colors.green.shade100,
                        textColor: Colors.green.shade800),
                    const SizedBox(width: 4),
                  ],
                ),
                const SizedBox(height: 4),
              ],
            ),
          ),
          const Icon(Icons.more_vert),
        ],
      ),
    );
  }
}
