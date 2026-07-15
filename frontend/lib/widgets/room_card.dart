import 'package:flutter/material.dart';

import '../constants/colors.dart';
import '../models/room.dart';
import 'status_badge.dart';

class RoomCard extends StatelessWidget {
  final Room room;

  final VoidCallback? onBook;

  final VoidCallback? onEdit;

  final bool isBookedByUser;

  const RoomCard({
    super.key,
    required this.room,
    this.onBook,
    this.onEdit,
    this.isBookedByUser = false,
  });

  @override
  Widget build(BuildContext context) {
    return Card(
      elevation: 3,

      margin: const EdgeInsets.symmetric(horizontal: 20, vertical: 10),

      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),

      child: Padding(
        padding: const EdgeInsets.all(20),

        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,

          children: [
            Column(
              crossAxisAlignment: CrossAxisAlignment.start,

              children: [
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,

                  children: [
                    Expanded(
                      child: Text(
                        room.name,

                        style: const TextStyle(
                          fontSize: 20,

                          fontWeight: FontWeight.bold,

                          color: AppColors.textPrimary,
                        ),
                      ),
                    ),

                    StatusBadge(status: room.status),
                  ],
                ),

                if (isBookedByUser)
                  const Padding(
                    padding: EdgeInsets.only(top: 10),

                    child: Text(
                      "✓ You booked this room",

                      style: TextStyle(
                        color: AppColors.primary,

                        fontWeight: FontWeight.bold,
                      ),
                    ),
                  ),
              ],
            ),

            Row(
              children: [
                const Icon(
                  Icons.attach_money,

                  size: 20,

                  color: AppColors.secondary,
                ),

                const SizedBox(width: 5),

                Text(
                  "\$${room.price.toStringAsFixed(0)}",

                  style: const TextStyle(
                    fontSize: 17,

                    color: AppColors.textSecondary,
                  ),
                ),
              ],
            ),

            const SizedBox(height: 20),

            if (onBook != null)
              SizedBox(
                width: double.infinity,

                child: ElevatedButton.icon(
                  onPressed: room.status.toLowerCase() == "available"
                      ? onBook
                      : null,

                  icon: const Icon(Icons.book_online),

                  label: const Text("Book Room"),
                ),
              ),

            if (onEdit != null)
              SizedBox(
                width: double.infinity,

                child: ElevatedButton.icon(
                  onPressed: onEdit,

                  icon: const Icon(Icons.edit),

                  label: const Text("Edit Room"),
                ),
              ),
          ],
        ),
      ),
    );
  }
}
