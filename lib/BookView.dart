import 'package:flutter/material.dart';

class Bookviews extends StatefulWidget {
  const Bookviews({super.key});

  @override
  State<Bookviews> createState() => _BookviewsState();
}

class _BookviewsState extends State<Bookviews> {
  DateTime? selectedDate;

  @override
  Widget build(BuildContext context) {
    return SafeArea(
      child: Scaffold(
        appBar: AppBar(
          elevation: 0,
          iconTheme: const IconThemeData(color: Colors.white),
          title: const Text(
            "Book Details",
            style: TextStyle(
              color: Colors.white,
              fontSize: 21,
              fontWeight: FontWeight.bold,
            ),
          ),
          centerTitle: true,
          flexibleSpace: Container(
            decoration: const BoxDecoration(
              gradient: LinearGradient(
                colors: [
                  Colors.black,     // top
                  Colors.grey,      // bottom
                ],
                begin: Alignment.topLeft,
                end: Alignment.bottomRight,
              ),
            ),
          ),
          backgroundColor: Colors.transparent, // shows gradient
        ),


        body: Container(
          decoration: const BoxDecoration(
            gradient: LinearGradient(
              colors: [Colors.black, Colors.grey],
              begin: Alignment.topLeft,
              end: Alignment.bottomRight,
            ),
          ),
          child: SingleChildScrollView(
            padding: const EdgeInsets.all(16),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                // Book Cover
                Stack(
                  children: [
                    ClipRRect(
                    borderRadius: BorderRadius.circular(16),
                    child: Image.asset(

                      "assets/bookAppBackground.jpg",
                      width: double.infinity,
                      height: 250,
                      fit: BoxFit.cover,
                    ),

                  ),
                    Positioned(
                      top: 12, // distance from top
                      right: 12, // distance from right
                      child: Container(
                        decoration: BoxDecoration(
                          color: Colors.black54, // transparent background
                          shape: BoxShape.circle,
                        ),
                        child: IconButton(
                          icon: Icon(Icons.favorite, color: Colors.red),
                          onPressed: () {
                            Navigator.pop(context); // go back
                          },
                        ),
                      ),
                    ),

                  ],
                ),
                const SizedBox(height: 20),

                // Title & Pages
                Text(
                  "Book Name",
                  style: const TextStyle(
                      color: Colors.white,
                      fontWeight: FontWeight.bold,
                      fontSize: 26),
                ),
                const SizedBox(height: 6),
                Text(
                  "Pages: 250",
                  style: const TextStyle(color: Colors.white70, fontSize: 18),
                ),
                const SizedBox(height: 20),

                // Progress
                Text(
                  "Reading Progress",
                  style: const TextStyle(
                      color: Colors.white,
                      fontWeight: FontWeight.bold,
                      fontSize: 20),
                ),
                const SizedBox(height: 10),
                LinearProgressIndicator(
                  value: 0.5,
                  backgroundColor: Colors.white24,
                  color: Colors.orangeAccent,
                  minHeight: 8,
                ),
                const SizedBox(height: 25),

                // Goal & Dates in Card
                Card(
                  color: Colors.white12,
                  shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(12)),
                  child: Padding(
                    padding: const EdgeInsets.all(14),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text("Starting Date: 12 May 2021",
                            style: const TextStyle(
                                color: Colors.white, fontSize: 16)),
                        const SizedBox(height: 8),
                        Text("Goal: Read 20 pages/day",
                            style: const TextStyle(
                                color: Colors.white70, fontSize: 16)),
                        const SizedBox(height: 8),
                        Text("Target Completion: 06 Jun 2021",
                            style: const TextStyle(
                                color: Colors.white, fontSize: 16)),
                      ],
                    ),
                  ),
                ),
                const SizedBox(height: 20),

                // Date Picker
                Card(
                  color: Colors.white12,
                  shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(12)),
                  child: ListTile(
                    leading:
                    const Icon(Icons.calendar_today, color: Colors.white),
                    title: Text(
                      selectedDate == null
                          ? "Select Date"
                          : "Selected: ${selectedDate!.toLocal()}".split(' ')[0],
                      style: const TextStyle(color: Colors.white),
                    ),
                    onTap: () async {
                      DateTime? pickedDate = await showDatePicker(
                        context: context,
                        initialDate: DateTime.now(),
                        firstDate: DateTime(2000),
                        lastDate: DateTime(2100),
                      );

                      if (pickedDate != null) {
                        setState(() {
                          selectedDate = pickedDate;
                        });
                      }
                    },
                  ),
                ),
                const SizedBox(height: 25),

                // Notes
                Text(
                  "Progress Notes",
                  style: const TextStyle(
                      fontWeight: FontWeight.bold,
                      color: Colors.white,
                      fontSize: 21),
                ),
                const SizedBox(height: 12),
                Container(
                  padding: const EdgeInsets.all(12),
                  decoration: BoxDecoration(
                    color: Colors.white.withOpacity(0.1),
                    borderRadius: BorderRadius.circular(12),
                  ),
                  child: TextField(
                    minLines: 4,
                    maxLines: 8,
                    cursorColor: Colors.orangeAccent,
                    style: const TextStyle(color: Colors.white),
                    decoration: const InputDecoration(
                      border: InputBorder.none,
                      hintText: "Write your progress here...",
                      hintStyle: TextStyle(color: Colors.white54),
                    ),
                  ),
                ),
                const SizedBox(height: 25),

                // Complete Button
                SizedBox(
                  width: double.infinity,
                  child: ElevatedButton.icon(
                    onPressed: () {},
                    icon: const Icon(Icons.check, color: Colors.white),
                    label: const Text("Mark as Completed",
                        style: TextStyle(
                            fontSize: 18, fontWeight: FontWeight.bold)),
                    style: ElevatedButton.styleFrom(
                      backgroundColor: Colors.green,
                      padding: const EdgeInsets.symmetric(vertical: 14),
                      shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(12)),
                    ),
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
