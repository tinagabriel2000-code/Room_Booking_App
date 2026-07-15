import 'package:flutter/material.dart';

import '../models/room.dart';
import '../services/api_service.dart';
import '../widgets/loading_widget.dart';
import '../widgets/room_card.dart';

import 'add_room_screen.dart';
import 'edit_room_screen.dart';
import '../constants/colors.dart';

class AdminRoomScreen extends StatefulWidget {
  const AdminRoomScreen({super.key});

  @override
  State<AdminRoomScreen> createState() => _AdminRoomScreenState();
}

class _AdminRoomScreenState extends State<AdminRoomScreen> {
  final ApiService _api = ApiService();

  List<Room> rooms = [];

  bool loading = true;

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
      final data = await _api.getRooms();

      setState(() {
        rooms = data;
      });
    } catch (e) {
      if (!mounted) return;

      ScaffoldMessenger.of(
        context,
      ).showSnackBar(SnackBar(content: Text(e.toString())));
    } finally {
      if (mounted) {
        setState(() {
          loading = false;
        });
      }
    }
  }

  Future<void> openAddRoom() async {
    final result = await Navigator.push(
      context,

      MaterialPageRoute(builder: (_) => const AddRoomScreen()),
    );

    if (result == true) {
      loadRooms();
    }
  }

  Future<void> openEditRoom(Room room) async {
    final result = await Navigator.push(
      context,

      MaterialPageRoute(builder: (_) => EditRoomScreen(room: room)),
    );

    if (result == true) {
      loadRooms();
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text("Admin Rooms")),

      floatingActionButton: FloatingActionButton(
        onPressed: openAddRoom,

        child: const Icon(Icons.add),
      ),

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

                  const Text("Add a room to get started"),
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

                    onEdit: () {
                      openEditRoom(room);
                    },
                  );
                },
              ),
            ),
    );
  }
}
