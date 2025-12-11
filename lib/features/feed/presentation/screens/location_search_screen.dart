import 'dart:async'; // Import for Timer
import 'package:flutter/material.dart';
import 'package:geocoding/geocoding.dart';
import 'package:go_router/go_router.dart';

class LocationSearchScreen extends StatefulWidget {
  const LocationSearchScreen({super.key});

  @override
  State<LocationSearchScreen> createState() => _LocationSearchScreenState();
}

class _LocationSearchScreenState extends State<LocationSearchScreen> {
  final TextEditingController _searchController = TextEditingController();
  List<Location> _searchResults = [];
  bool _isLoading = false;
  Timer? _debounce; // Add Timer for debouncing

  @override
  void dispose() {
    _searchController.dispose();
    _debounce?.cancel(); // Cancel timer in dispose
    super.dispose();
  }

  Future<void> _searchLocation(String query) async {
    if (query.isEmpty) {
      setState(() {
        _searchResults = [];
      });
      return;
    }

    setState(() {
      _isLoading = true;
    });

    try {
      final locations = await locationFromAddress(query);
      setState(() {
        _searchResults = locations;
      });
    } catch (e) {
      if (mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(content: Text('Error searching location: $e')),
        );
      }
    } finally {
      if (mounted) {
        setState(() {
          _isLoading = false;
        });
      }
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Search Location'),
      ),
      body: Column(
        children: [
          Padding(
            padding: const EdgeInsets.all(8.0),
            child: TextField(
              controller: _searchController,
              decoration: InputDecoration(
                hintText: 'Search for a location...',
                prefixIcon: const Icon(Icons.search),
                border: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(10),
                  borderSide: BorderSide.none,
                ),
                filled: true,
                fillColor: Colors.grey[200],
              ),
              onChanged: (value) {
                if (_debounce?.isActive ?? false) _debounce!.cancel();
                _debounce = Timer(const Duration(seconds: 2), () {
                  _searchLocation(value);
                });
              },
            ),
          ),
          _isLoading
              ? const LinearProgressIndicator()
              : Expanded(
                  child: ListView.builder(
                    itemCount: _searchResults.length,
                    itemBuilder: (context, index) {
                      final location = _searchResults[index];
                      return ListTile(
                        title: Text(
                          location.latitude.toStringAsFixed(4) +
                              ', ' +
                              location.longitude.toStringAsFixed(4),
                        ),
                        subtitle: FutureBuilder<List<Placemark>>(
                          future: placemarkFromCoordinates(
                              location.latitude, location.longitude),
                          builder: (context, snapshot) {
                            if (snapshot.connectionState ==
                                ConnectionState.waiting) {
                              return const Text('Loading address...');
                            }
                            if (snapshot.hasError || !snapshot.hasData || snapshot.data!.isEmpty) {
                              return const Text('Address not found');
                            }
                            final placemark = snapshot.data!.first;
                            String address = '';
                            if (placemark.name != null && placemark.name!.isNotEmpty) {
                              address += placemark.name!;
                            }
                            if (placemark.locality != null && placemark.locality!.isNotEmpty) {
                              address += address.isEmpty ? placemark.locality! : ', ${placemark.locality!}';
                            }
                            if (placemark.country != null && placemark.country!.isNotEmpty) {
                              address += address.isEmpty ? placemark.country! : ', ${placemark.country!}';
                            }
                            return Text(address);
                          },
                        ),
                        onTap: () async {
                           final placemarks = await placemarkFromCoordinates(
                              location.latitude, location.longitude);
                           if (placemarks.isNotEmpty) {
                             final String formattedAddress = placemarks.first.street ?? "Unknown Street"; // Contoh Address
                             final String coordinate = '${location.latitude.toStringAsFixed(4)} | ${location.longitude.toStringAsFixed(4)}';

                             // 2. Gabungkan keduanya ke dalam Map<String, dynamic>
                             final Map<String, dynamic> resultData = {
                               'address': formattedAddress,
                               'coordinate': coordinate,
                             };

                             if (mounted) {
                               // 3. Pop dengan Map sebagai nilai tunggal
                               context.pop(resultData); // Mengembalikan satu objek Map
                             }
                           }
                        },
                      );
                    },
                  ),
                ),
        ],
      ),
    );
  }
}
