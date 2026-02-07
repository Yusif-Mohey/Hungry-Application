import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';

class SearchFiled extends StatelessWidget {
  const SearchFiled({
    super.key,
    this.onChanged,
    required this.searchController,
  });
  final void Function(String)? onChanged;
  final TextEditingController searchController;
  @override
  Widget build(BuildContext context) {
    return Material(
      elevation: 2,
      borderRadius: BorderRadius.circular(8),
      shadowColor: Colors.grey,
      child: TextField(
        controller: searchController,
        onChanged: onChanged,
        decoration: InputDecoration(
          fillColor: Colors.white,
          filled: true,
          hint: Text('Search...'),
          hintStyle: TextStyle(color: Colors.grey),
          focusedBorder: OutlineInputBorder(
            borderRadius: BorderRadius.circular(15),
            borderSide: BorderSide(color: Colors.white),
          ),
          enabledBorder: OutlineInputBorder(
            borderRadius: BorderRadius.circular(15),
            borderSide: BorderSide(color: Colors.white),
          ),
          prefixIcon: Icon(CupertinoIcons.search),
        ),
      ),
    );
  }
}
