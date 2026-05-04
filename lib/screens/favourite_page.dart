import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';

import '../services/pinned_store.dart';

class FavouritePage extends StatefulWidget {
  const FavouritePage({super.key});

  @override
  State<FavouritePage> createState() => _FavouritePageState();
}

class _FavouritePageState extends State<FavouritePage> {
  List<String> pinned = [];

  @override
  void initState() {
    super.initState();
    loadPinned();
  }

  Future<void> loadPinned() async {
    pinned = await PinnedStore.getPinned();
    setState(() {});
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text("Favourite Apps")),
      body: pinned.isEmpty
          ? const Center(child: Text("No pinned apps"))
          : ListView(
        children: pinned.map((app) {
          return ListTile(
            leading: const Icon(Icons.star, color: Colors.amber),
            title: Text(app),
          );
        }).toList(),
      ),
    );
  }
}