import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_map/flutter_map.dart';
import 'package:go_router/go_router.dart';
import 'package:latlong2/latlong.dart';

import '../../../../core/presentation/routes/app_routes.dart';
import '../../domain/entities/collection_center.dart';
import '../bloc/collection_center_bloc.dart';

class CollectionCentersPage extends StatefulWidget {
  const CollectionCentersPage({super.key});

  @override
  State<CollectionCentersPage> createState() => _CollectionCentersPageState();
}

class _CollectionCentersPageState extends State<CollectionCentersPage> {
  final MapController _mapController = MapController();
  final TextEditingController _searchController = TextEditingController();

  // Primary color
  final Color primaryColor = const Color(0xFFfa360f);

  @override
  void initState() {
    super.initState();
    context.read<CollectionCenterBloc>().add(LoadAllCollectionCentersEvent());
  }

  @override
  void dispose() {
    _searchController.dispose();
    super.dispose();
  }

  void _searchCenters(String query) {
    context.read<CollectionCenterBloc>().add(
          SearchCollectionCentersEvent(
            query: query,
          ),
        );
  }

  void _moveToCenter(CollectionCenter center) {
    _mapController.move(LatLng(center.latitude, center.longitude), 15.0);

    // Show details after a short delay to allow map animation
    Future.delayed(const Duration(milliseconds: 300), () {
      _showCenterDetails(center);
    });
  }

  void _showCenterDetails(CollectionCenter center) {
    showModalBottomSheet(
      context: context,
      isScrollControlled: true,
      backgroundColor: Colors.transparent,
      builder: (context) => _buildCenterDetailsSheet(center),
    );
  }

  Widget _buildCenterDetailsSheet(CollectionCenter center) {
    return Container(
      decoration: const BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.only(
          topLeft: Radius.circular(20),
          topRight: Radius.circular(20),
        ),
      ),
      padding: const EdgeInsets.all(20),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // Handle bar
          Center(
            child: Container(
              width: 40,
              height: 4,
              decoration: BoxDecoration(
                color: Colors.grey[300],
                borderRadius: BorderRadius.circular(2),
              ),
            ),
          ),
          const SizedBox(height: 20),

          // Center name and status
          Row(
            children: [
              Expanded(
                child: Text(
                  center.name,
                  style: const TextStyle(
                    fontSize: 20,
                    fontWeight: FontWeight.bold,
                    color: Color(0xFF1E293B),
                  ),
                ),
              ),
              Container(
                padding:
                    const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
                decoration: BoxDecoration(
                  color: center.isActive
                      ? const Color(0xFF059669).withOpacity(0.1)
                      : const Color(0xFFDC2626).withOpacity(0.1),
                  borderRadius: BorderRadius.circular(20),
                ),
                child: Text(
                  center.isActive ? 'Open' : 'Closed',
                  style: TextStyle(
                    color: center.isActive
                        ? const Color(0xFF059669)
                        : const Color(0xFFDC2626),
                    fontWeight: FontWeight.w600,
                    fontSize: 12,
                  ),
                ),
              ),
            ],
          ),

          const SizedBox(height: 16),

          const SizedBox(height: 20),

          // Details
          _buildDetailRow(
              Icons.location_on_outlined, 'Address', center.location),
          _buildDetailRow(Icons.phone_outlined, 'Phone', center.contact),
          _buildDetailRow(Icons.access_time_outlined, 'Hours',
              '${center.opensAt ?? ''} - ${center.closesAt ?? ''}'),

          const SizedBox(height: 24),

          // Action buttons
          Row(
            children: [
              const SizedBox(width: 12),
              Expanded(
                child: ElevatedButton.icon(
                  onPressed: center.isActive
                      ? () {
                          context.push(Routes.appointmentCreate, extra: center);
                        }
                      : null,
                  icon: const Icon(Icons.calendar_today_outlined, size: 18),
                  label: const Text('Schedule Appointment'),
                  style: ElevatedButton.styleFrom(
                    backgroundColor: primaryColor,
                    foregroundColor: Colors.white,
                    padding: const EdgeInsets.symmetric(vertical: 12),
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(8),
                    ),
                  ),
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }

  Widget _buildDetailRow(IconData icon, String label, String value) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 16),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Container(
            padding: const EdgeInsets.all(8),
            decoration: BoxDecoration(
              color: primaryColor.withOpacity(0.1),
              borderRadius: BorderRadius.circular(6),
            ),
            child: Icon(icon, size: 16, color: primaryColor),
          ),
          const SizedBox(width: 12),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  label,
                  style: TextStyle(
                    fontSize: 12,
                    color: Colors.grey[600],
                    fontWeight: FontWeight.w500,
                  ),
                ),
                const SizedBox(height: 2),
                Text(
                  value,
                  style: const TextStyle(
                    fontSize: 14,
                    color: Color(0xFF1E293B),
                    fontWeight: FontWeight.w500,
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildSearchResults() {
    return Container(
      margin: const EdgeInsets.symmetric(horizontal: 20),
      constraints: const BoxConstraints(maxHeight: 300),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(12),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.1),
            spreadRadius: 0,
            blurRadius: 8,
            offset: const Offset(0, 2),
          ),
        ],
      ),
      child: BlocBuilder<CollectionCenterBloc, CollectionCenterState>(
        builder: (context, state) {
          if (state is CollectionCentersSearchState) {
            if (state.filteredCenters.isEmpty) {
              return SizedBox.shrink();
            }

            return ListView.separated(
              shrinkWrap: true,
              itemCount: state.filteredCenters.length,
              separatorBuilder: (context, index) => Divider(
                height: 1,
                color: Colors.grey.withOpacity(0.2),
              ),
              itemBuilder: (context, index) {
                final center = state.filteredCenters[index];
                return ListTile(
                  contentPadding:
                      const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
                  leading: Container(
                    padding: const EdgeInsets.all(8),
                    decoration: BoxDecoration(
                      color: primaryColor.withOpacity(0.1),
                      borderRadius: BorderRadius.circular(8),
                    ),
                    child: Icon(
                      Icons.location_on_outlined,
                      color: primaryColor,
                      size: 20,
                    ),
                  ),
                  title: Text(
                    center.name,
                    style: const TextStyle(
                      fontWeight: FontWeight.w600,
                      fontSize: 16,
                    ),
                  ),
                  subtitle: Text(
                    center.location,
                    style: TextStyle(
                      color: Colors.grey[600],
                      fontSize: 14,
                    ),
                  ),
                  trailing: Container(
                    padding:
                        const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
                    decoration: BoxDecoration(
                      color: center.isActive
                          ? const Color(0xFF059669).withOpacity(0.1)
                          : const Color(0xFFDC2626).withOpacity(0.1),
                      borderRadius: BorderRadius.circular(12),
                    ),
                    child: Text(
                      center.isActive ? 'Open' : 'Closed',
                      style: TextStyle(
                        color: center.isActive
                            ? const Color(0xFF059669)
                            : const Color(0xFFDC2626),
                        fontWeight: FontWeight.w600,
                        fontSize: 11,
                      ),
                    ),
                  ),
                  onTap: () => _moveToCenter(center),
                );
              },
            );
          }

          return SizedBox.shrink();
        },
      ),
    );
  }

  Widget _buildMarkers() {
    return BlocBuilder<CollectionCenterBloc, CollectionCenterState>(
      builder: (context, state) {
        List<CollectionCenter> centers = [];

        if (state is AllCollectionCentersLoadedState) {
          centers = state.collectionCenters;
        } else if (state is CollectionCentersSearchState) {
          centers = state.filteredCenters;
        }

        final markers = centers.map((center) {
          return Marker(
            point: LatLng(center.latitude, center.longitude),
            width: 40,
            height: 40,
            child: GestureDetector(
              onTap: () => _showCenterDetails(center),
              child: Container(
                decoration: BoxDecoration(
                  color: center.isActive ? primaryColor : Colors.orange,
                  shape: BoxShape.circle,
                  border: Border.all(color: Colors.white, width: 2),
                  boxShadow: [
                    BoxShadow(
                      color: Colors.black.withOpacity(0.2),
                      blurRadius: 6,
                      offset: const Offset(0, 3),
                    ),
                  ],
                ),
                child: Icon(
                  center.isActive ? Icons.local_hospital : Icons.schedule,
                  color: Colors.white,
                  size: 20,
                ),
              ),
            ),
          );
        });

        return MarkerLayer(markers: markers.toList());
      },
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text(
          'Collection Centers',
          style: TextStyle(
            fontWeight: FontWeight.w600,
            color: Colors.white,
            fontSize: 20,
          ),
        ),
        backgroundColor: primaryColor,
        elevation: 0,
      ),
      body: Stack(
        children: [
          // Map
          FlutterMap(
            mapController: _mapController,
            options: MapOptions(
              initialCenter: const LatLng(9, 37.4194),
              initialZoom: 12.0,
              minZoom: 3.0,
              maxZoom: 18.0,
              interactionOptions: const InteractionOptions(
                // enableScrollWheel: true,
                enableMultiFingerGestureRace: true,
              ),
            ),
            children: [
              // Map Tiles
              TileLayer(
                urlTemplate: 'https://tile.openstreetmap.org/{z}/{x}/{y}.png',
                userAgentPackageName: 'com.example.blood_donation_app',
              ),

              // Markers
              _buildMarkers(),
            ],
          ),

          // Search bar
          Positioned(
            top: 20,
            left: 20,
            right: 20,
            child: Column(
              children: [
                Container(
                  decoration: BoxDecoration(
                    color: Colors.white,
                    borderRadius: BorderRadius.circular(12),
                    boxShadow: [
                      BoxShadow(
                        color: Colors.black.withOpacity(0.1),
                        spreadRadius: 0,
                        blurRadius: 8,
                        offset: const Offset(0, 2),
                      ),
                    ],
                  ),
                  child:
                      BlocBuilder<CollectionCenterBloc, CollectionCenterState>(
                    builder: (context, state) {
                      if (state is AllCollectionCentersLoadedState) {
                        _searchCenters(_searchController.text);
                      } else if (state is CollectionCenterErrorState) {
                        return Text(
                          'Error: ${state.message}',
                          style: const TextStyle(color: Colors.red),
                        );
                      }

                      return TextField(
                        controller: _searchController,
                        onChanged: (value) {
                          _searchCenters(value);
                        },
                        decoration: InputDecoration(
                          hintText: 'Search collection centers...',
                          prefixIcon: const Icon(
                            Icons.search_outlined,
                            color: Color(0xFF64748B),
                          ),
                          suffixIcon: _searchController.text.isNotEmpty
                              ? IconButton(
                                  onPressed: () {
                                    _searchController.clear();
                                    _searchCenters('');
                                  },
                                  icon: const Icon(
                                    Icons.clear,
                                    color: Color(0xFF64748B),
                                  ),
                                )
                              : null,
                          border: OutlineInputBorder(
                            borderRadius: BorderRadius.circular(12),
                            borderSide: BorderSide.none,
                          ),
                          filled: true,
                          fillColor: Colors.white,
                          contentPadding: const EdgeInsets.symmetric(
                            horizontal: 16,
                            vertical: 16,
                          ),
                          hintStyle: TextStyle(color: Colors.grey[500]),
                        ),
                      );
                    },
                  ),
                ),
                const SizedBox(height: 12),
                _buildSearchResults(),
              ],
            ),
          ),

          // Zoom controls
          Positioned(
            bottom: 30,
            right: 20,
            child: Column(
              children: [
                FloatingActionButton.small(
                  onPressed: () {
                    final currentZoom = _mapController.camera.zoom;
                    _mapController.move(
                      _mapController.camera.center,
                      currentZoom + 1,
                    );
                  },
                  backgroundColor: Colors.white,
                  foregroundColor: primaryColor,
                  heroTag: "zoom_in",
                  child: const Icon(Icons.add),
                ),
                const SizedBox(height: 8),
                FloatingActionButton.small(
                  onPressed: () {
                    final currentZoom = _mapController.camera.zoom;
                    _mapController.move(
                      _mapController.camera.center,
                      currentZoom - 1,
                    );
                  },
                  backgroundColor: Colors.white,
                  foregroundColor: primaryColor,
                  heroTag: "zoom_out",
                  child: const Icon(Icons.remove),
                ),
                const SizedBox(height: 16),
                FloatingActionButton(
                  onPressed: () {
                    // Reset view to show all centers
                    _mapController.move(
                      const LatLng(37.7749, -122.4194),
                      12.0,
                    );
                  },
                  backgroundColor: Colors.white,
                  foregroundColor: primaryColor,
                  child: const Icon(Icons.my_location_outlined),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
