import 'package:flutter/material.dart';
import 'package:testing/pages/storePage/widgets/statsCard.dart';


class StatsCardRow extends StatelessWidget {
  const StatsCardRow({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        Expanded(
          child: StatsCard(
            icon: Icons.inventory_2_outlined,
            number: '6',
            label: 'Produk',
            backgroundColor: const Color(0xFF2E7D32),
          ),
        ),
        const SizedBox(width: 12),
        Expanded(
          child: StatsCard(
            icon: Icons.trending_up,
            number: '20',
            label: 'Penjualan',
            backgroundColor: const Color(0xFF66BB6A),
          ),
        ),
      ],
    );
  }
}