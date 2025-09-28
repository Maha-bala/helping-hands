import 'dart:convert';
import 'package:flutter/material.dart';
import 'package:google_maps_flutter/google_maps_flutter.dart';
import 'package:geolocator/geolocator.dart';
import 'package:http/http.dart' as http;
import 'listpage.dart';



class MapBackgroundPage extends StatefulWidget {
  const MapBackgroundPage({super.key});

  @override
  State<MapBackgroundPage> createState() => _MapBackgroundPageState();
}

class _MapBackgroundPageState extends State<MapBackgroundPage> {


  TextEditingController searchController = TextEditingController();

  List orphanages = [];
  bool isLoading = false;


  Future<void> fetchOrphanagesByCity(String city) async {
    if (city.isEmpty) return;

    setState(() => isLoading = true);

    try {
      final response = await http.get(
        Uri.parse("http://92.205.109.210:8132/orphanage/getAll/?city=$city"),
      );

      if (response.statusCode == 200) {
        final decoded = json.decode(response.body);

        setState(() {
          orphanages = (decoded["data"] as List)
              .where((o) =>
          (o["city"]?.toString().toLowerCase() ?? "") ==
              city.toLowerCase())
              .toList();
          isLoading = false;
        });
      }

    } catch (e) {
      setState(() => isLoading = false);
      debugPrint("Error: $e");
    }
  }


  GoogleMapController? mapController;
  LatLng? currentLatLng;
  bool permissionGranted = false;

  @override
  void initState() {
    super.initState();
    _checkPermissionAndFetchLocation();
  }

  Future<void> _checkPermissionAndFetchLocation() async {
    bool serviceEnabled;
    LocationPermission permission;
    serviceEnabled = await Geolocator.isLocationServiceEnabled();
    if (!serviceEnabled) {
      await _showError('Location services are disabled.');
      return;
    }
    permission = await Geolocator.checkPermission();
    if (permission == LocationPermission.denied) {
      permission = await Geolocator.requestPermission();
      if (permission == LocationPermission.denied) {
        await _showError('Location permissions are denied');
        return;
      }
    }
    if (permission == LocationPermission.deniedForever) {
      await _showError(
          'Location permissions are permanently denied, cannot request.');
      return;
    }
    setState(() {
      permissionGranted = true;
    });
    Position position = await Geolocator.getCurrentPosition(
        desiredAccuracy: LocationAccuracy.high);
    setState(() {
      currentLatLng = LatLng(position.latitude, position.longitude);
    });
  }
  Future<void> _showError(String message) async {
    showDialog(
      context: context,
      builder: (_) => AlertDialog(
        title: const Text('Permission Error'),
        content: Text(message),
        actions: [
          TextButton(
              onPressed: () => Navigator.pop(context), child: const Text('OK'))
        ],
      ),
    );
  }
  @override
  Widget build(BuildContext context) {
    return Scaffold(




      body: !permissionGranted
          ? const Center(child: Text('Requesting location permission...'))
          : currentLatLng == null
          ? const Center(child: CircularProgressIndicator())
          : Stack(
        children: [
          GoogleMap(
            initialCameraPosition: CameraPosition(
              target: currentLatLng!,
              zoom: 15,
            ),
            myLocationEnabled: true,
            myLocationButtonEnabled: true,
            onMapCreated: (controller) {
              mapController = controller;
            },
          ),


          Positioned(
            top: 50,

            child: Padding(
              padding: const EdgeInsets.all(8.0),
              child: GestureDetector(
                onTap: ()
                {
                  Navigator.push(context, MaterialPageRoute(builder: (context)=>OrphanageListPage(locationName: "Coimbatore")));
                },
                child: Container(
                  height: 80,
                  width:   350,
                  decoration: BoxDecoration(
                      borderRadius: BorderRadius.circular(25)
                  ),
                  padding: const EdgeInsets.all(12),
                  // color: Colors.white,
                  child: TextField(
                    controller: searchController,
                    decoration: InputDecoration(
                      hintText: "Enter city or location (e.g. Avinashi)",
                      suffixIcon: IconButton(
                        icon: const Icon(Icons.search),
                        onPressed: () {
                          final city = searchController.text.trim();
                          if (city.isNotEmpty) {
                            Navigator.push(
                              context,
                              MaterialPageRoute(
                                builder: (context) => OrphanageListPage(locationName: city),
                              ),
                            );
                          }
                        },

                      ),
                    ),
                    onSubmitted: (value) {
                      fetchOrphanagesByCity(value.trim());
                    },
                  ),

                ),
              ),
            ),
          ),
        ],
      ),
    );
  }
}
