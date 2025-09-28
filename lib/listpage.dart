import 'dart:convert';
import 'package:flutter/material.dart';
import 'package:http/http.dart' as http;
import 'package:url_launcher/url_launcher.dart';

class OrphanageListPage extends StatefulWidget {
  final String locationName;

  OrphanageListPage({super.key, required this.locationName});

  @override
  State<OrphanageListPage> createState() => _OrphanageListPageState();
}

class _OrphanageListPageState extends State<OrphanageListPage> {

  void openGoogleMaps(double latitude, double longitude) async {
    final Uri googleMapsUrl = Uri.parse(
        'https://www.google.com/maps/dir/?api=1&destination=$latitude,$longitude&travelmode=driving');

    if (await canLaunchUrl(googleMapsUrl)) {
      await launchUrl(googleMapsUrl, mode: LaunchMode.externalApplication);
    } else {
      throw 'Could not open Google Maps.';
    }
  }

  Future<List<dynamic>> getdata() async {
    try {
      var apiResponse = await http.get(
        Uri.parse("http://92.205.109.210:8132/orphanage/getAll/?city=${widget.locationName}"),
      );

      if (apiResponse.statusCode == 200 || apiResponse.statusCode == 201) {
        final bodydata = jsonDecode(apiResponse.body);
        final allData = bodydata['data'] as List;

        // Ensure only matching city results
        return allData
            .where((o) =>
        (o["city"]?.toString().toLowerCase() ?? "") ==
            widget.locationName.toLowerCase())
            .toList();
      } else {
        throw Exception("Failed to fetch data");
      }
    } catch (e) {
      throw Exception(e.toString());
    }
  }


  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.grey[100],
      appBar: AppBar(
        title: Text("Orphanages in - ${widget.locationName}"),
        centerTitle: true,
        elevation: 0,
        backgroundColor: Colors.grey,
      ),
      body: Padding(
        padding: const EdgeInsets.all(16.0),
        child: FutureBuilder<List<dynamic>>(
          future: getdata(),
          builder: (context, snapshot) {
            if (snapshot.connectionState == ConnectionState.waiting) {
              return const Center(child: CircularProgressIndicator());
            } else if (snapshot.hasError) {
              return Center(child: Text("Error: ${snapshot.error}"));
            } else if (!snapshot.hasData || snapshot.data!.isEmpty) {
              return const Center(child: Text("No orphanages found."));
            }

            final items = snapshot.data!;
            return ListView.builder(
              itemCount: items.length,
              itemBuilder: (context, index) {
                final orphanage = items[index];
                return Container(
                  margin: const EdgeInsets.only(bottom: 16),
                  decoration: BoxDecoration(
                    color: Colors.white,
                    borderRadius: BorderRadius.circular(18),
                    boxShadow: [
                      BoxShadow(
                        color: Colors.black.withOpacity(0.08),
                        blurRadius: 10,
                        offset: const Offset(0, 4),
                      ),
                    ],
                  ),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      ClipRRect(
                        borderRadius:
                        const BorderRadius.vertical(top: Radius.circular(18)),
                        child: Container(
                          height: 140,
                          color: Colors.grey.shade100,
                          child: const Center(
                            child: Icon(
                              Icons.photo,
                              size: 50,
                              color: Colors.grey,
                            ),
                          ),
                        ),
                      ),
                      Padding(
                        padding: const EdgeInsets.all(14.0),
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Row(
                              mainAxisAlignment: MainAxisAlignment.spaceBetween,
                              children: [
                                Text(
                                  orphanage["name"] ?? "Unknown",
                                  style: const TextStyle(
                                    fontSize: 17,
                                    fontWeight: FontWeight.bold,
                                  ),
                                ),
                                Container(
                                  padding: const EdgeInsets.symmetric(
                                      horizontal: 10, vertical: 5),
                                  decoration: BoxDecoration(
                                    color: Colors.grey.shade50,
                                    borderRadius: BorderRadius.circular(20),
                                  ),
                                  child: Row(
                                    children: [
                                      IconButton(onPressed: ()
                                      {
                                        openGoogleMaps( orphanage["location"]["coordinates"][0],orphanage["location"]["coordinates"][1],);
                                      }, icon: Icon(Icons.location_on)),
                                      const SizedBox(width: 4),
                                      Text(
                                        "${index + 1}.2 km",
                                        style: TextStyle(
                                          fontSize: 13,
                                          color: Colors.grey.shade700,
                                          fontWeight: FontWeight.w500,
                                        ),
                                      ),
                                    ],
                                  ),
                                ),
                              ],
                            ),
                            const SizedBox(height: 6),
                            Text(
                              orphanage["address"] ?? "No address",
                              style: TextStyle(
                                fontSize: 14,
                                color: Colors.grey[700],
                              ),
                            ),
                            const SizedBox(height: 10),
                            Align(
                              alignment: Alignment.centerRight,
                              child: TextButton.icon(
                                onPressed: () {
                                  showDetailsDialog(context, orphanage);
                                },
                                icon: const Icon(Icons.info_outline, size: 18),
                                label: const Text("View Details"),
                                style: TextButton.styleFrom(
                                  foregroundColor: Colors.grey.shade700,
                                ),
                              ),
                            ),
                          ],
                        ),
                      ),
                    ],
                  ),
                );
              },
            );
          },
        ),
      ),
    );
  }

  void showDetailsDialog(BuildContext context, Map<String, dynamic> orphanage) {
    showDialog(
      context: context,
      builder: (context) {
        return AlertDialog(
          shape:
          RoundedRectangleBorder(borderRadius: BorderRadius.circular(15)),
          title: Text(orphanage["name"] ?? "No name"),
          content: Column(
            mainAxisSize: MainAxisSize.min,
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(" Address: ${orphanage["address"] ?? "N/A"}"),
              const SizedBox(height: 8),
              Text(" Peoples Count: ${orphanage["people"] ?? "N/A"}"),
              const SizedBox(height: 8),
              Text(" Phone: ${orphanage["phone"] ?? "N/A"}"),
            ],
          ),
          actions: [
            TextButton(
              onPressed: () => Navigator.pop(context),
              child: const Text("Close"),
            ),
          ],
        );
      },
    );
  }
}
