import 'package:flutter/material.dart';
import 'package:mobile/api/api.dart';

class AddMovieScreen extends StatefulWidget {
  AddMovieScreen({super.key});

  @override
  State<AddMovieScreen> createState() => _AddMovieScreenState();
}

class _AddMovieScreenState extends State<AddMovieScreen> {
  final Api api = Api();

  final nameController = TextEditingController();
  final descriptionController = TextEditingController();
  final yearController = TextEditingController();
  final imageUrlController = TextEditingController();

  String selectedContentType = 'movie';
  bool watched = false;
  bool isLoading = false;

  @override
  void dispose() {
    nameController.dispose();
    descriptionController.dispose();
    yearController.dispose();
    imageUrlController.dispose();
    super.dispose();
  }

  Future<void> submitMovie() async {
    if (nameController.text.trim().isEmpty ||
        yearController.text.trim().isEmpty) {
      ScaffoldMessenger.of(
        context,
      ).showSnackBar(SnackBar(content: Text('Name and year are required')));
      return;
    }

    final year = int.tryParse(yearController.text.trim());

    if (year == null) {
      ScaffoldMessenger.of(
        context,
      ).showSnackBar(SnackBar(content: Text('Enter a valid year')));
      return;
    }

    setState(() {
      isLoading = true;
    });

    try {
      await api.addMovie({
        'name': nameController.text.trim(),
        'discription': descriptionController.text.trim(),
        'content_type': selectedContentType,
        'year': year,
        'image_url': imageUrlController.text.trim(),
        'watched': watched,
      });

      if (!mounted) return;

      ScaffoldMessenger.of(
        context,
      ).showSnackBar(SnackBar(content: Text('Movie added successfully')));

      Navigator.pop(context, true);
    } catch (e) {
      if (!mounted) return;

      ScaffoldMessenger.of(
        context,
      ).showSnackBar(SnackBar(content: Text('Error: $e')));
    } finally {
      if (mounted) {
        setState(() {
          isLoading = false;
        });
      }
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text('Add Movie')),

      body: SingleChildScrollView(
        padding: EdgeInsets.all(16),

        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            TextField(
              controller: nameController,
              decoration: InputDecoration(
                labelText: 'Movie Name',
                border: OutlineInputBorder(),
              ),
            ),

            SizedBox(height: 16),

            TextField(
              controller: yearController,
              keyboardType: TextInputType.number,
              decoration: InputDecoration(
                labelText: 'Year',
                border: OutlineInputBorder(),
              ),
            ),

            SizedBox(height: 16),

            TextField(
              controller: descriptionController,
              maxLines: 3,
              decoration: InputDecoration(
                labelText: 'Description (Optional)',
                border: OutlineInputBorder(),
              ),
            ),

            SizedBox(height: 16),

            TextField(
              controller: imageUrlController,
              decoration: InputDecoration(
                labelText: 'Image URL (Optional)',
                border: OutlineInputBorder(),
              ),
            ),

            SizedBox(height: 16),

            Text('Content Type', style: TextStyle(fontWeight: FontWeight.bold)),

            DropdownButtonFormField<String>(
              initialValue: selectedContentType,
              decoration: InputDecoration(border: OutlineInputBorder()),
              items: [
                DropdownMenuItem(value: 'movie', child: Text('Movie')),
                DropdownMenuItem(value: 'series', child: Text('Series')),
              ],
              onChanged: (value) {
                if (value != null) {
                  setState(() {
                    selectedContentType = value;
                  });
                }
              },
            ),

            SizedBox(height: 12),

            CheckboxListTile(
              contentPadding: EdgeInsets.zero,
              title: Text('Already Watched'),
              value: watched,
              onChanged: (value) {
                setState(() {
                  watched = value ?? false;
                });
              },
            ),

            SizedBox(height: 20),

            SizedBox(
              width: double.infinity,
              child: ElevatedButton(
                onPressed: isLoading ? null : submitMovie,
                child: isLoading
                    ? CircularProgressIndicator()
                    : Text('Add Movie'),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
