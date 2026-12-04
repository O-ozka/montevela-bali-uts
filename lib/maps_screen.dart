
import 'package:flutter/material.dart';
import 'package:flutter_map/flutter_map.dart';
import 'package:latlong2/latlong.dart';
import 'package:url_launcher/url_launcher.dart';

class MapsScreen extends StatefulWidget {
  const MapsScreen({super.key});

  @override
  State<MapsScreen> createState() => _MapsScreenState();
}

class _MapsScreenState extends State<MapsScreen> {
  final MapController mapController = MapController();

  Map<String, dynamic>? selectedLocation;

  // Data lokasi Montevela
  final List<Map<String, dynamic>> locations = [
    {
      'name': 'Montevela Glamping Kintamani',
      'address': 'Kintamani, Bangli, Bali',
      'position': LatLng(
        -8.25531455616453,
        115.39854663916803,
      ),
      'category': 'Glamping',
    },
    {
      'name': 'Montevela Villa Kuta Bali',
      'address': 'Legian, Kuta, Badung, Bali',
      'position': LatLng(
        -8.705497760572477,
        115.18028739684529,
      ),
      'category': 'Villa',
    },
    {
      'name': 'Ray Fish by Montevela',
      'address': 'Pelabuhan Sanur, Bali',
      'position': LatLng(
        -8.670854579552392,
        115.26080466800981,
      ),
      'category': 'Cruise',
    },
  ];

  // Memilih lokasi
  void selectLocation(Map<String, dynamic> location) {
    final LatLng position = location['position'];

    setState(() {
      selectedLocation = location;
    });

    mapController.move(position, 14);
  }

  // Membuka Google Maps
  Future<void> openGoogleMaps() async {
    if (selectedLocation == null) return;

    final LatLng position = selectedLocation!['position'];

    final Uri googleMapsUrl = Uri.parse(
      'https://www.google.com/maps/dir/?api=1'
      '&destination=${position.latitude},${position.longitude}'
      '&travelmode=driving',
    );

    try {
      final bool launched = await launchUrl(
        googleMapsUrl,
        mode: LaunchMode.externalApplication,
      );

      if (!launched && mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          const SnackBar(
            content: Text('Tidak dapat membuka Google Maps.'),
          ),
        );
      }
    } catch (e) {
      if (!mounted) return;

      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(
          content: Text('Terjadi kesalahan saat membuka Google Maps.'),
        ),
      );
    }
  }

  // Kembali menampilkan seluruh lokasi
  void showAllLocations() {
    setState(() {
      selectedLocation = null;
    });

    mapController.move(
      const LatLng(-8.55, 115.20),
      9,
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFF0ECE1),

      // App Bar
      appBar: AppBar(
        title: const Text(
          'Explore Our Locations',
          style: TextStyle(
            color: Color(0xFF202020),
            fontWeight: FontWeight.bold,
          ),
        ),
        backgroundColor: const Color(0xFFF0ECE1),
        elevation: 0,
        iconTheme: const IconThemeData(
          color: Color(0xFF202020),
        ),
        actions: [
          IconButton(
            onPressed: showAllLocations,
            icon: const Icon(Icons.public),
            tooltip: 'Show all locations',
          ),
        ],
      ),

      body: Column(
        children: [

          // PETA
          Expanded(
            flex: 3,
            child: FlutterMap(
              mapController: mapController,
              options: const MapOptions(
                initialCenter: LatLng(-8.55, 115.20),
                initialZoom: 9,
              ),
              children: [

                // OpenStreetMap
                TileLayer(
                  urlTemplate:
                      'https://tile.openstreetmap.org/{z}/{x}/{y}.png',
                  userAgentPackageName:
                      'com.example.montevela_bali',
                ),

                // Marker lokasi
                MarkerLayer(
                  markers: locations.map((location) {
                    final LatLng position =
                        location['position'];

                    final bool isSelected =
                        selectedLocation?['name'] ==
                            location['name'];

                    return Marker(
                      point: position,
                      width: 50,
                      height: 60,
                      child: GestureDetector(
                        onTap: () {
                          selectLocation(location);
                        },
                        child: Icon(
                          Icons.location_on,
                          color: isSelected
                              ? Colors.orange
                              : const Color(0xFF288080),
                          size: 45,
                        ),
                      ),
                    );
                  }).toList(),
                ),
              ],
            ),
          ),

          // INFORMASI LOKASI DAN DAFTAR
          Expanded(
            flex: 2,
            child: Column(
              children: [

                // Kartu lokasi terpilih
                if (selectedLocation != null)
                  Container(
                    width: double.infinity,
                    margin: const EdgeInsets.fromLTRB(
                      16, 12, 16, 4,
                    ),
                    padding: const EdgeInsets.all(14),
                    decoration: BoxDecoration(
                      color: Colors.white,
                      borderRadius: BorderRadius.circular(14),
                    ),
                    child: Column(
                      crossAxisAlignment:
                          CrossAxisAlignment.start,
                      children: [

                        Text(
                          selectedLocation!['category'],
                          style: const TextStyle(
                            color: Color(0xFF288080),
                            fontWeight: FontWeight.bold,
                          ),
                        ),

                        const SizedBox(height: 6),

                        Text(
                          selectedLocation!['name'],
                          style: const TextStyle(
                            fontSize: 16,
                            fontWeight: FontWeight.bold,
                            color: Color(0xFF202020),
                          ),
                        ),

                        const SizedBox(height: 4),

                        Text(
                          selectedLocation!['address'],
                          style: const TextStyle(
                            color: Color(0xFF505250),
                          ),
                        ),

                        const SizedBox(height: 12),

                        // Tombol Get Directions
                        SizedBox(
                          width: double.infinity,
                          child: ElevatedButton.icon(
                            onPressed: openGoogleMaps,
                            icon: const Icon(Icons.directions),
                            label: const Text('Get Directions'),
                            style: ElevatedButton.styleFrom(
                              backgroundColor:
                                  const Color(0xFF288080),
                              foregroundColor: Colors.white,
                              padding:
                                  const EdgeInsets.symmetric(
                                vertical: 13,
                              ),
                              shape: RoundedRectangleBorder(
                                borderRadius:
                                    BorderRadius.circular(10),
                              ),
                            ),
                          ),
                        ),
                      ],
                    ),
                  ),

                // Judul daftar lokasi
                const Padding(
                  padding: EdgeInsets.fromLTRB(
                    16, 10, 16, 6,
                  ),
                  child: Align(
                    alignment: Alignment.centerLeft,
                    child: Text(
                      'Our Locations',
                      style: TextStyle(
                        fontSize: 17,
                        fontWeight: FontWeight.bold,
                        color: Color(0xFF202020),
                      ),
                    ),
                  ),
                ),

                // Daftar lokasi
                Expanded(
                  child: ListView.builder(
                    padding: const EdgeInsets.symmetric(
                      horizontal: 16,
                    ),
                    itemCount: locations.length,
                    itemBuilder: (context, index) {
                      final location = locations[index];

                      final bool isSelected =
                          selectedLocation?['name'] ==
                              location['name'];

                      return Card(
                        color: isSelected
                            ? const Color(0xFFE2EFEB)
                            : Colors.white,
                        margin: const EdgeInsets.only(
                          bottom: 10,
                        ),
                        child: ListTile(
                          leading: const CircleAvatar(
                            backgroundColor:
                                Color(0xFF288080),
                            child: Icon(
                              Icons.location_on,
                              color: Colors.white,
                            ),
                          ),

                          title: Text(
                            location['name'],
                            style: const TextStyle(
                              fontWeight: FontWeight.bold,
                            ),
                          ),

                          subtitle: Text(
                            '${location['category']} • '
                            '${location['address']}',
                          ),

                          trailing: const Icon(
                            Icons.arrow_forward_ios,
                            size: 16,
                          ),

                          onTap: () {
                            selectLocation(location);
                          },
                        ),
                      );
                    },
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
