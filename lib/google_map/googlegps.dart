import 'package:flutter/material.dart';
import 'package:geocoding/geocoding.dart';
import 'package:google_maps_flutter/google_maps_flutter.dart';

//---->android/app/src/main/AndroidManifest.xml
//----> Enter Keys
class GoogleGps extends StatefulWidget {
  final double latitudeGoogle;
  final double longitudeGoogle;
  final String oldLocation;
  const GoogleGps({
    super.key,
    required this.latitudeGoogle,
    required this.longitudeGoogle,
    required this.oldLocation,
  });

  @override
  State<GoogleGps> createState() => _GoogleGpsState();
}

class _GoogleGpsState extends State<GoogleGps> {
  List<Marker> markers = [];
  double? latitudeNew;
  double? longitudeNew;
  String textLocation = "";
  @override
  void initState() {
    super.initState();
    markers.add(
      Marker(
        markerId: MarkerId("myWallet"),
        position: LatLng(widget.latitudeGoogle, widget.longitudeGoogle),
      ),
    );
    textLocation = widget.oldLocation;
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text(
          "Enter API_KEY GoogleMap",
          //textLocation
          style: TextStyle(fontSize: 12),
        ),
      ),
      body: SizedBox(
        height: MediaQuery.of(context).size.height,
        width: MediaQuery.of(context).size.width,
        child: GoogleMap(
          markers: markers.toSet(),
          myLocationEnabled: true,
          myLocationButtonEnabled: true,
          onTap: (argument) async {
            markers.add(
              Marker(
                markerId: const MarkerId("myWallet"),
                position: LatLng(argument.latitude, argument.longitude),
              ),
            );

            List placemarks = await Geocoding().placemarkFromCoordinates(
              argument.latitude,
              argument.longitude,
            );

            latitudeNew = argument.latitude;
            longitudeNew = argument.longitude;
            textLocation = placemarks[0].street;

            setState(() {});
          },
          mapType: MapType.normal,
          initialCameraPosition: CameraPosition(
            target: LatLng(widget.latitudeGoogle, widget.longitudeGoogle),
            zoom: 18,
          ),
        ),
      ),
      floatingActionButtonLocation: FloatingActionButtonLocation.centerFloat,

      floatingActionButton: latitudeNew == null || longitudeNew == null
          ? const SizedBox.shrink()
          : FloatingActionButton.extended(
              splashColor: const Color(0xffF44336),
              elevation: 10,
              backgroundColor: const Color(0xFF2196F3),
              onPressed: () {
                Navigator.pop(context, (
                  textLocation,
                  latitudeNew,
                  longitudeNew,
                ));
              },
              label: const Text(
                'Save New Location',
                style: TextStyle(
                  fontSize: 14,
                  color: Colors.white,
                  fontWeight: FontWeight.bold,
                ),
              ),
              icon: const Icon(Icons.location_city, color: Colors.white),
            ),
    );
  }
}
