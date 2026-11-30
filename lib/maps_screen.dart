
import 'package:flutter/material.dart';
import 'package:flutter_map/flutter_map.dart';
import 'package:latlong2/latlong.dart';

class MapsScreen extends StatefulWidget {
  const MapsScreen({super.key});

  @override
  State<MapsScreen> createState() => _MapsScreenState();
}

class _MapsScreenState extends State<MapsScreen> {
  // BRANDING MONTEVELA
  static const Color primaryColor = Color(0xFF288080);
  static const Color secondaryColor = Color(0xFF505250);
  static const Color backgroundColor = Color(0xFFF0ECE1);
  static const Color textColor = Color(0xFF202020);

  // MAP CONTROLLER
  final MapController mapController = MapController();

  // SELECTED LOCATION
  Map<String, dynamic>? selectedLocation;

  // LOCATION DATA
  final List<Map<String, dynamic>> locations = [
    {
      'name': 'Montevela Glamping Kintamani',
      'category': 'Glamping',
      'address':
          'Jl. Pendakian Gn. Batur No.88, Kintamani, Bali',
      'position': LatLng(
        -8.25531455616453,
        115.39854663916803,
      ),
    },
    {
      'name': 'Montevela Villa Kuta Bali',
      'category': 'Villa',
      'address':
          'Jl. Pararaton No.4, Legian, Kuta, Bali',
      'position': LatLng(
        -8.705497760572477,
        115.18028739684529,
      ),
    },
    {
      'name': 'Ray Fish by Montevela',
      'category': 'Cruise',
      'address': 'Pelabuhan Sanur, Bali',
      'position': LatLng(
        -8.670854579552392,
        115.26080466800981,
      ),
    },
  ];

  // SELECT LOCATION
  void selectLocation(Map<String, dynamic> location) {
    final LatLng position = location['position'];

    setState(() {
      selectedLocation = location;
    });

    mapController.move(position, 14);
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: backgroundColor,

      // APP BAR
      appBar: AppBar(
        backgroundColor: backgroundColor,
        elevation: 0,

        leading: IconButton(
          icon: const Icon(
            Icons.arrow_back_ios_new,
            color: primaryColor,
            size: 20,
          ),
          onPressed: () {
            Navigator.pop(context);
          },
        ),

        title: const Text(
          'Explore Our Locations',
          style: TextStyle(
            color: primaryColor,
            fontSize: 20,
            fontWeight: FontWeight.bold,
          ),
        ),

        centerTitle: true,
      ),

      // BODY
      body: Column(
        children: [

          // MAP SECTION
          Expanded(
            flex: 3,

            child: FlutterMap(
              mapController: mapController,

              options: const MapOptions(
                initialCenter: LatLng(-8.55, 115.20),
                initialZoom: 9,
              ),

              children: [

                // OPEN STREET MAP
                TileLayer(
                  urlTemplate:
                      'https://tile.openstreetmap.org/{z}/{x}/{y}.png',
                  userAgentPackageName:
                      'com.example.montevela_bali',
                ),

                // LOCATION MARKERS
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
                              : primaryColor,
                          size: isSelected ? 52 : 45,
                        ),
                      ),
                    );
                  }).toList(),
                ),
              ],
            ),
          ),

          // LOCATION INFORMATION SECTION
          Expanded(
            flex: 2,

            child: Column(
              children: [

                // SELECTED LOCATION CARD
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

                        // CATEGORY
                        Text(
                          selectedLocation!['category'],
                          style: const TextStyle(
                            color: primaryColor,
                            fontWeight: FontWeight.bold,
                            fontSize: 12,
                          ),
                        ),

                        const SizedBox(height: 6),

                        // NAME
                        Text(
                          selectedLocation!['name'],
                          style: const TextStyle(
                            fontSize: 16,
                            fontWeight: FontWeight.bold,
                            color: textColor,
                          ),
                        ),

                        const SizedBox(height: 5),

                        // ADDRESS
                        Row(
                          crossAxisAlignment:
                              CrossAxisAlignment.start,

                          children: [
                            const Icon(
                              Icons.location_on_outlined,
                              color: primaryColor,
                              size: 17,
                            ),

                            const SizedBox(width: 5),

                            Expanded(
                              child: Text(
                                selectedLocation!['address'],
                                style: const TextStyle(
                                  color: secondaryColor,
                                  fontSize: 12,
                                ),
                              ),
                            ),
                          ],
                        ),
                      ],
                    ),
                  ),

                // LOCATION TITLE
                const Padding(
                  padding: EdgeInsets.fromLTRB(
                    16, 10, 16, 8,
                  ),

                  child: Align(
                    alignment: Alignment.centerLeft,

                    child: Text(
                      'Our Locations',
                      style: TextStyle(
                        fontSize: 17,
                        fontWeight: FontWeight.bold,
                        color: textColor,
                      ),
                    ),
                  ),
                ),

                // LOCATION LIST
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

                        elevation: 0,

                        margin: const EdgeInsets.only(
                          bottom: 10,
                        ),

                        shape: RoundedRectangleBorder(
                          borderRadius:
                              BorderRadius.circular(14),
                        ),

                        child: ListTile(
                          contentPadding:
                              const EdgeInsets.symmetric(
                            horizontal: 14,
                            vertical: 5,
                          ),

                          // LOCATION ICON
                          leading: const CircleAvatar(
                            backgroundColor: primaryColor,

                            child: Icon(
                              Icons.location_on,
                              color: Colors.white,
                            ),
                          ),

                          // LOCATION NAME
                          title: Text(
                            location['name'],
                            style: const TextStyle(
                              fontWeight: FontWeight.bold,
                              fontSize: 13,
                              color: textColor,
                            ),
                          ),

                          // LOCATION ADDRESS
                          subtitle: Text(
                            '${location['category']} • '
                            '${location['address']}',

                            style: const TextStyle(
                              fontSize: 11,
                              color: secondaryColor,
                            ),

                            maxLines: 2,
                            overflow: TextOverflow.ellipsis,
                          ),

                          trailing: const Icon(
                            Icons.arrow_forward_ios,
                            size: 15,
                            color: primaryColor,
                          ),

                          // SELECT LOCATION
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
