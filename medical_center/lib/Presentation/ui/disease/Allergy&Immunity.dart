import 'package:flutter/material.dart';

class AllergyDoctorsScreen extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text("Allergy & Immunity")),
      body: ListView(
        padding: const EdgeInsets.all(16),
        children: [
          _buildDoctorCard(
            "Dr. Khaled Ali",
            "Consultant in Allergy and Immunology, graduate of Cairo University, specializing in the treatment of asthma, seasonal allergies, and autoimmune disorders.",
            "Saturday to Thursday: 11:00 AM - 3:00 PM",
            "Friday: Closed",
            "https://via.placeholder.com/150",
          ),
          _buildDoctorCard(
            "Dr. Ahmed Mostafa",
            "Specialist in Allergy and Immunology, trained at Harvard University, with expertise in food allergies and autoimmune diseases.",
            "Saturday to Thursday: 4:00 PM - 8:00 PM",
            "Friday: Closed",
            "https://via.placeholder.com/150",
          ),
        ],
      ),
    );
  }

  Widget _buildDoctorCard(String name, String details, String timing, String closed, String imageUrl) {
    return Card(
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
      child: Padding(
        padding: const EdgeInsets.all(12),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              children: [
                CircleAvatar(
                  radius: 40,
                  backgroundImage: NetworkImage(imageUrl),
                ),
                const SizedBox(width: 10),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(name, style: const TextStyle(fontSize: 16, fontWeight: FontWeight.bold, color: Colors.teal)),
                      const SizedBox(height: 5),
                      Text(details, style: const TextStyle(fontSize: 14)),
                    ],
                  ),
                ),
              ],
            ),
            const SizedBox(height: 10),
            Text(timing, style: const TextStyle(color: Colors.teal, fontSize: 14, fontWeight: FontWeight.bold)),
            Text(closed, style: const TextStyle(color: Colors.red, fontSize: 14)),
            const SizedBox(height: 10),
            Align(
              alignment: Alignment.centerRight,
              child: ElevatedButton(
                style: ElevatedButton.styleFrom(backgroundColor: Colors.green),
                onPressed: () {},
                child: const Text("Booking", style: TextStyle(color: Colors.white)),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
