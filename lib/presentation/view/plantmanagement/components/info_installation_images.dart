 import 'package:flutter/material.dart';

class InstallationImages extends StatelessWidget {
  const InstallationImages({super.key});

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: Colors.grey[50],
        borderRadius: BorderRadius.circular(8),
        border: Border.all(color: Colors.grey[300]!),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const Text(
            'Installation Images & Notes',
            style: TextStyle(fontWeight: FontWeight.bold),
          ),
          const SizedBox(height: 8),
          const Text(
            'Upload images of the installed plant and add notes for future reference.',
            style: TextStyle(fontSize: 12, color: Colors.grey),
          ),
          const SizedBox(height: 16),
          Row(
            children: [
              _ImageTile(
                url:
                    'https://images.unsplash.com/photo-1509391366360-2e959784a276?w=150&h=150&fit=crop',
              ),
              const SizedBox(width: 8),
              _ImageTile(
                url:
                    'https://images.unsplash.com/photo-1497440001374-f26997328c1b?w=150&h=150&fit=crop',
              ),
              const SizedBox(width: 8),
              GestureDetector(
                child: Container(
                  width: 60,
                  height: 60,
                  decoration: BoxDecoration(
                    borderRadius: BorderRadius.circular(8),
                    border: Border.all(
                      color: Colors.orange,
                      style: BorderStyle.solid,
                      width: 2,
                    ),
                  ),
                  child: const Icon(Icons.add, color: Colors.orange, size: 30),
                ),
              ),
            ],
          ),
          const SizedBox(height: 8),
          const Text(
            'Supported: JPG, PNG • Max: 2MB each',
            style: TextStyle(fontSize: 10, color: Colors.red),
          ),
        ],
      ),
    );
  }
}

class _ImageTile extends StatelessWidget {
  final String url;
  const _ImageTile({required this.url});

  @override
  Widget build(BuildContext context) {
    return Container(
      width: 60,
      height: 60,
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(8),
        image: DecorationImage(image: NetworkImage(url), fit: BoxFit.cover),
      ),
    );
  }
}
