import 'package:flutter/material.dart';

import '../models/room.dart';
import '../services/api_service.dart';
import '../widgets/loading_widget.dart';
import '../widgets/room_card.dart';
import '../constants/colors.dart';

class CustomerRoomScreen extends StatefulWidget {
  const CustomerRoomScreen({super.key});

  @override
  State<CustomerRoomScreen> createState() => _CustomerRoomScreenState();
}

class _CustomerRoomScreenState extends State<CustomerRoomScreen> {
  final ApiService _api = ApiService();

  List<Room> rooms = [];

  bool loading = true;

  Map<int, bool> bookedRooms = {};

  @override
  void initState() {
    super.initState();

    loadRooms();
  }

  Future<void> loadRooms() async {
    setState(() {
      loading = true;
    });

    try {
      rooms = await _api.getRooms();
      for (final room in rooms) {
        bookedRooms[room.id] = await _api.isRoomBooked(room.id);
      }
    } finally {
      if (mounted) {
        setState(() {
          loading = false;
        });
      }
    }
  }

  Future<void> bookRoom(int id) async {
    try {
      await _api.bookRoom(id);

      await _api.saveBookedRoom(id);

      ScaffoldMessenger.of(
        context,
      ).showSnackBar(const SnackBar(content: Text("Room booked successfully")));

      loadRooms();
    } catch (e) {
      ScaffoldMessenger.of(
        context,
      ).showSnackBar(SnackBar(content: Text(e.toString())));
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text("Available Rooms")),

      body: loading
          ? const LoadingWidget()
          : rooms.isEmpty
          ? Center(
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,

                children: [
                  Icon(
                    Icons.meeting_room_outlined,

                    size: 80,

                    color: AppColors.textSecondary,
                  ),

                  const SizedBox(height: 20),

                  const Text(
                    "No rooms available",

                    style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
                  ),

                  const SizedBox(height: 10),

                  const Text("No rooms available, Please check again later"),
                ],
              ),
            )
          : RefreshIndicator(
              onRefresh: loadRooms,

              child: ListView.builder(
                itemCount: rooms.length,

                itemBuilder: (context, index) {
                  final room = rooms[index];

                  return RoomCard(
                    room: room,

                    isBookedByUser: bookedRooms[room.id] ?? false,

                    onBook: () {
                      bookRoom(room.id);
                    },
                  );
                },
              ),
            ),
    );
  }
}
