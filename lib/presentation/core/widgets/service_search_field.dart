import 'package:flutter/material.dart';
import 'package:yove/presentation/core/styles/styles.dart';

class ServiceSearchField extends StatefulWidget {
  final TextEditingController controller;
  final Future<List<String>> Function(String) getServicesNames;

  const ServiceSearchField({
    super.key,
    required this.controller,
    required this.getServicesNames,
  });

  @override
  State<ServiceSearchField> createState() => _ServiceSearchFieldState();
}

class _ServiceSearchFieldState extends State<ServiceSearchField> {
  final LayerLink _layerLink = LayerLink();
  OverlayEntry? _overlayEntry;
  List<String> suggestions = [];
  bool isLoading = false;

  void _onTextChanged(String text) async {
    _removeOverlay();

    if (text.length < 3) {
      setState(() => suggestions = []);
      return;
    }

    setState(() => isLoading = true);

    try {
      final results = await widget.getServicesNames(text);

      print(results);
      setState(() => suggestions = results);
      if (suggestions.isNotEmpty) _showOverlay();

      print(suggestions);
    } catch (e) {
      print(e);
      setState(() => suggestions = []);
    } finally {
      setState(() => isLoading = false);
    }
  }

  void _showOverlay() {
    final overlay = Overlay.of(context);
    final renderBox = context.findRenderObject() as RenderBox;
    final size = renderBox.size;

    _overlayEntry = OverlayEntry(
      builder: (context) => Positioned(
        width: size.width,
        child: CompositedTransformFollower(
          link: _layerLink,
          showWhenUnlinked: false,
          offset: Offset(0, size.height + 5),
          child: Material(
            elevation: 4.0,
            borderRadius: BorderRadius.circular(4),
            child: ListView.builder(
              padding: EdgeInsets.zero,
              shrinkWrap: true,
              itemCount: suggestions.length,
              itemBuilder: (context, index) {
                return ListTile(
                  title: Text(suggestions[index]),
                  onTap: () {
                    widget.controller.text = suggestions[index];
                    setState(() => suggestions = []);
                    print("HERE");
                    _removeOverlay();
                  },
                );
              },
            ),
          ),
        ),
      ),
    );

    overlay.insert(_overlayEntry!);
  }

  void _removeOverlay() {
    _overlayEntry?.remove();
    _overlayEntry = null;
  }

  @override
  void dispose() {
    _removeOverlay();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return CompositedTransformTarget(
      link: _layerLink,
      child: TextFormField(
        controller: widget.controller,
        onChanged: _onTextChanged,
        decoration: InputDecoration(
            hoverColor: Colors.white,
            focusColor: Colors.white,
            focusedBorder: OutlineInputBorder(
                borderRadius: BorderRadius.all(Radius.circular(18)),
                borderSide: BorderSide(color: Colors.transparent, width: 1)),
            enabledBorder: OutlineInputBorder(
                borderRadius: BorderRadius.all(Radius.circular(18)),
                borderSide: BorderSide(color: Colors.transparent, width: 1)),
            fillColor: Colors.white,
            border: const OutlineInputBorder(
                borderSide: BorderSide(color: Colors.transparent, width: 1)),
            hintText: "Cherchez un service",
            hintStyle: ksubText.copyWith(color: Colors.grey)),
      ),
    );
  }
}
