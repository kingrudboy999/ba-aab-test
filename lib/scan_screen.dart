import 'package:geolocator/geolocator.dart';
import 'package:image_picker/image_picker.dart';
import 'package:material_ui/material_ui.dart';
import 'package:mobile_scanner/mobile_scanner.dart';

/// Scans the QR code on a ticket, notes where the door is, and can attach a photo from the gallery.
class ScanScreen extends StatefulWidget {
  const ScanScreen({super.key});

  @override
  State<ScanScreen> createState() => _ScanScreenState();
}

class _ScanScreenState extends State<ScanScreen> {
  String? _code;
  String? _where;
  String? _photo;

  Future<void> _locate() async {
    var p = await Geolocator.checkPermission();
    if (p == LocationPermission.denied) p = await Geolocator.requestPermission();
    if (p == LocationPermission.denied || p == LocationPermission.deniedForever) {
      setState(() => _where = 'Location permission denied');
      return;
    }
    final pos = await Geolocator.getCurrentPosition(locationSettings: const LocationSettings(accuracy: LocationAccuracy.high));
    setState(() => _where = '${pos.latitude.toStringAsFixed(5)}, ${pos.longitude.toStringAsFixed(5)}');
  }

  Future<void> _pick() async {
    final img = await ImagePicker().pickImage(source: ImageSource.gallery);
    if (img != null) setState(() => _photo = img.name);
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Scan a ticket')),
      body: Column(
        children: [
          Expanded(
            child: MobileScanner(
              onDetect: (capture) {
                final v = capture.barcodes.isEmpty ? null : capture.barcodes.first.rawValue;
                if (v != null && v != _code) setState(() => _code = v);
              },
            ),
          ),
          ListTile(title: Text(_code ?? 'Point the camera at a ticket')),
          ListTile(title: Text(_where ?? 'Location not taken'), trailing: IconButton(icon: const Icon(Icons.my_location), onPressed: _locate)),
          ListTile(title: Text(_photo ?? 'No photo'), trailing: IconButton(icon: const Icon(Icons.photo), onPressed: _pick)),
        ],
      ),
    );
  }
}
