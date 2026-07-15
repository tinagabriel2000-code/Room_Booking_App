import 'dart:convert';

import 'package:http/http.dart' as http;
import 'package:shared_preferences/shared_preferences.dart';

import '../models/room.dart';
import '../models/user.dart';


class ApiService {


  static const String baseUrl = "http://localhost:3000";


  // =========================
  // TOKEN MANAGEMENT
  // =========================


  Future<String?> getToken() async {

    final prefs = await SharedPreferences.getInstance();

    return prefs.getString("token");

  }


  Future<void> saveLoginData(
      String token,
      User user,
  ) async {

    final prefs = await SharedPreferences.getInstance();


    await prefs.setString(
      "token",
      token,
    );


    await prefs.setString(
      "role",
      user.role,
    );


    await prefs.setString(
      "email",
      user.email,
    );


    await prefs.setString(
      "name",
      user.name,
    );

  }



  Future<String?> getRole() async {

    final prefs = await SharedPreferences.getInstance();

    return prefs.getString("role");

  }



  Future<void> logout() async {

    final prefs = await SharedPreferences.getInstance();

    await prefs.clear();

  }



  // =========================
  // AUTH
  // =========================


  Future<void> register({

    required String name,

    required String email,

    required String password,

  }) async {


    final response = await http.post(

      Uri.parse(
        "$baseUrl/auth/register",
      ),


      headers: {

        "Content-Type": "application/json",

      },


      body: jsonEncode({

        "name": name,

        "email": email,

        "password": password,

      }),

    );



    final data = jsonDecode(response.body);



    if(response.statusCode != 201 &&
       response.statusCode != 200){

      throw Exception(
        data["message"],
      );

    }

  }



  Future<User> login({

    required String email,

    required String password,

  }) async {


    final response = await http.post(

      Uri.parse(
        "$baseUrl/auth/login",
      ),


      headers: {

        "Content-Type": "application/json",

      },


      body: jsonEncode({

        "email": email,

        "password": password,

      }),

    );



    final data = jsonDecode(response.body);



    if(response.statusCode != 200){

      throw Exception(
        data["message"],
      );

    }



    User user = User.fromJson(
      data["user"],
    );



    await saveLoginData(
      data["token"],
      user,
    );



    return user;

  }



  // =========================
  // ROOMS
  // =========================


  Future<List<Room>> getRooms() async {


    final response = await http.get(

      Uri.parse(
        "$baseUrl/rooms",
      ),

    );


    final List data = jsonDecode(
      response.body,
    );


    return data
        .map(
          (room)=>Room.fromJson(room),
        )
        .toList();

  }





  Future<void> addRoom({

    required String name,

    required double price,

    required String status,

  }) async {


    final token = await getToken();



    final response = await http.post(

      Uri.parse(
        "$baseUrl/rooms",
      ),


      headers: {

        "Content-Type":"application/json",

        "Authorization":
        "Bearer $token",

      },


      body: jsonEncode({

        "name":name,

        "price":price,

        "status":status,

      }),

    );



    final data=jsonDecode(response.body);



    if(response.statusCode != 201 &&
       response.statusCode != 200){

      throw Exception(
        data["message"],
      );

    }

  }




  Future<void> updateRoom({

    required int id,

    required String name,

    required double price,

    required String status,

  }) async {


    final token = await getToken();



    final response = await http.put(

      Uri.parse(
        "$baseUrl/rooms/$id",
      ),


      headers: {

        "Content-Type":"application/json",

        "Authorization":
        "Bearer $token",

      },


      body: jsonEncode({

        "name":name,

        "price":price,

        "status":status,

      }),

    );



    final data=jsonDecode(response.body);



    if(response.statusCode != 200){

      throw Exception(
        data["message"],
      );

    }


  }




  // =========================
  // BOOKING
  // =========================


  Future<void> bookRoom(
      int roomId,
  ) async {


    final token = await getToken();


    final response = await http.post(

      Uri.parse(
        "$baseUrl/bookings",
      ),


      headers:{

        "Content-Type":"application/json",

        "Authorization":
        "Bearer $token",

      },


      body:jsonEncode({

        "room_id":roomId,

      }),

    );



    final data=jsonDecode(response.body);



    if(response.statusCode != 201 &&
       response.statusCode != 200){

      throw Exception(
        data["message"],
      );

    }


  }

Future<void> saveBookedRoom(int roomId) async {

  final prefs = await SharedPreferences.getInstance();

  List<String> rooms =
      prefs.getStringList("bookedRooms") ?? [];

  rooms.add(roomId.toString());

  await prefs.setStringList(
    "bookedRooms",
    rooms,
  );

}



Future<bool> isRoomBooked(int roomId) async {

  final prefs = await SharedPreferences.getInstance();

  List<String> rooms =
      prefs.getStringList("bookedRooms") ?? [];

  return rooms.contains(
    roomId.toString(),
  );

}

}