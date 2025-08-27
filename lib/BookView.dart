import 'package:book_reading_tracker/Model/MyBookModel.dart';
import 'package:book_reading_tracker/Services/db.dart';
import 'package:book_reading_tracker/home.dart';
import 'package:flutter/material.dart';

class Bookviews extends StatefulWidget {
  final booksModel book;

  const Bookviews({super.key, required this.book});

  @override
  State<Bookviews> createState() => _BookviewsState();
}

class _BookviewsState extends State<Bookviews> {
  DateTime? selectedDate;
  TextEditingController notesController = TextEditingController();
  TextEditingController progressController = TextEditingController();
  String? _status;

  @override
  void initState() {
    super.initState();
    notesController.text = widget.book.review ?? "";
    progressController.text = (widget.book.ReadPro ?? 0.0).toString();
    _status = widget.book.status;
  }

  @override
  void dispose() {
    notesController.dispose();
    progressController.dispose();
    super.dispose();
  }

  Future<void> _deleteBook() async {
    await BooksDataBase.instance.deleteBook(widget.book.id as int);
    if (mounted) {
      Navigator.pushReplacement(context, MaterialPageRoute(builder: (context) => Homepage()));
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text("Book deleted successfully")),
      );
    }
  }

  Future<void> _updateBook() async {
    double newProgress = double.tryParse(progressController.text) ?? widget.book.ReadPro ?? 0.0;
    String newStatus = _status ?? widget.book.status ?? 'wishlist';
    if (newProgress >= 1.0) {
      newStatus = 'completed';
    } else if (newProgress > 0.0 && newStatus == 'wishlist') {
      newStatus = 'ongoing';
    }

    final updatedBook = widget.book.copy(
      ReadPro: newProgress,
      review: notesController.text,
      status: newStatus,
      goal: selectedDate ?? widget.book.goal,
    );

    await BooksDataBase.instance.updateBook(updatedBook);
    ScaffoldMessenger.of(context).showSnackBar(
      const SnackBar(content: Text("Book updated successfully")),
    );
    Navigator.pop(context);
  }

  @override
  Widget build(BuildContext context) {
    return SafeArea(
      child: Scaffold(
        appBar: AppBar(
          actions: [
            IconButton(
              icon: const Icon(Icons.delete, color: Colors.redAccent),
              onPressed: () async {
                bool? confirm = await showDialog(
                  context: context,
                  builder: (context) => AlertDialog(
                    title: const Text("Delete Book"),
                    content: const Text("Are you sure you want to delete this book?"),
                    actions: [
                      TextButton(
                        onPressed: () => Navigator.pop(context, false),
                        child: const Text("Cancel"),
                      ),
                      TextButton(
                        onPressed: () => Navigator.pop(context, true),
                        child: const Text("Delete"),
                      ),
                    ],
                  ),
                );
                if (confirm == true) {
                  await _deleteBook();
                }
              },
            )
          ],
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
                colors: [Colors.black, Colors.grey],
                begin: Alignment.topLeft,
                end: Alignment.bottomRight,
              ),
            ),
          ),
          backgroundColor: Colors.transparent,
        ),
        body: _buildBody(),
      ),
    );
  }

  Widget _buildBody() {
    return Container(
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
            _buildBookCover(),
            const SizedBox(height: 20),
            Text(
              widget.book.bookname ?? "Untitled Book",
              style: const TextStyle(
                  color: Colors.white,
                  fontWeight: FontWeight.bold,
                  fontSize: 26),
            ),
            const SizedBox(height: 6),
            Text(
              "Pages: ${widget.book.page ?? 0}",
              style: const TextStyle(color: Colors.white70, fontSize: 18),
            ),
            const SizedBox(height: 20),
            _buildProgress(),
            const SizedBox(height: 25),
            _buildGoalCard(),
            const SizedBox(height: 20),
            _buildDatePicker(),
            const SizedBox(height: 25),
            _buildStatusPicker(),
            const SizedBox(height: 25),
            _buildNotes(),
            const SizedBox(height: 25),
            _buildActionButtons(),
          ],
        ),
      ),
    );
  }

  Widget _buildBookCover() {
    return Stack(
      children: [
        ClipRRect(
          borderRadius: BorderRadius.circular(16),
          child: widget.book.url != null && widget.book.url!.isNotEmpty
              ? Image.network(
            widget.book.url!,
            width: double.infinity,
            height: 250,
            fit: BoxFit.cover,
            errorBuilder: (context, error, stackTrace) {
              return _buildPlaceholderImage();
            },
          )
              : _buildPlaceholderImage(),
        ),
        Positioned(
          top: 12,
          right: 12,
          child: Container(
            decoration: const BoxDecoration(
              color: Colors.black54,
              shape: BoxShape.circle,
            ),
            child: IconButton(
              icon: Icon(
                widget.book.isWishlisted ? Icons.favorite : Icons.favorite_border,
                color: Colors.red,
              ),
              onPressed: () async {
                final newStatus = widget.book.isWishlisted ? 'ongoing' : 'wishlist';
                await BooksDataBase.instance.updateBook(
                  widget.book.copy(
                    isWishlisted: !widget.book.isWishlisted,
                    status: newStatus,
                  ),
                );
                setState(() {});
                Navigator.pushReplacement(
                  context,
                  MaterialPageRoute(builder: (context) => Bookviews(book: widget.book.copy(
                    isWishlisted: !widget.book.isWishlisted,
                    status: newStatus,
                  ))),
                );
              },
            ),
          ),
        ),
      ],
    );
  }

  Widget _buildProgress() {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        const Text("Reading Progress",
            style: TextStyle(
                color: Colors.white,
                fontWeight: FontWeight.bold,
                fontSize: 20)),
        const SizedBox(height: 10),
        TextField(
          controller: progressController,
          keyboardType: TextInputType.number,
          style: const TextStyle(color: Colors.white),
          decoration: InputDecoration(
            labelText: "Progress (0.0 - 1.0)",
            labelStyle: const TextStyle(color: Colors.white70),
            border: OutlineInputBorder(
              borderRadius: BorderRadius.circular(12),
            ),
            filled: true,
            fillColor: Colors.white.withOpacity(0.1),
          ),
        ),
        const SizedBox(height: 10),
        LinearProgressIndicator(
          value: widget.book.ReadPro ?? 0.0,
          backgroundColor: Colors.white24,
          color: Colors.orangeAccent,
          minHeight: 8,
        ),
        const SizedBox(height: 6),
        Text(
          "${((widget.book.ReadPro ?? 0.0) * 100).toStringAsFixed(1)}% complete",
          style: const TextStyle(color: Colors.white70, fontSize: 14),
        ),
      ],
    );
  }

  Widget _buildGoalCard() {
    return Card(
      color: Colors.white12,
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
      child: Padding(
        padding: const EdgeInsets.all(14),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              "Starting Date: ${widget.book.createdAt != null ? _formatDate(widget.book.createdAt!) : 'Not set'}",
              style: const TextStyle(color: Colors.white, fontSize: 16),
            ),
            const SizedBox(height: 8),
            Text(
              "Goal: ${widget.book.goal != null ? _formatDate(widget.book.goal!) : 'No goal set'}",
              style: const TextStyle(color: Colors.white70, fontSize: 16),
            ),
            const SizedBox(height: 8),
            Text(
              "Days remaining: ${_calculateDaysRemaining()}",
              style: const TextStyle(color: Colors.white, fontSize: 16),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildDatePicker() {
    return Card(
      color: Colors.white12,
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
      child: ListTile(
        leading: const Icon(Icons.calendar_today, color: Colors.white),
        title: Text(
          selectedDate == null
              ? "Select Goal Date"
              : "Selected: ${_formatDate(selectedDate!)}",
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
    );
  }

  Widget _buildStatusPicker() {
    return Card(
      color: Colors.white12,
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
      child: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
        child: DropdownButtonFormField<String>(
          value: _status,
          decoration: const InputDecoration(
            labelText: 'Book Status',
            labelStyle: TextStyle(color: Colors.white),
            icon: Icon(Icons.bookmark, color: Colors.white),
            border: InputBorder.none,
          ),
          style: const TextStyle(color: Colors.white),
          dropdownColor: Colors.grey[800],
          items: ['wishlist', 'ongoing', 'completed']
              .map((status) => DropdownMenuItem(
            value: status,
            child: Text(status[0].toUpperCase() + status.substring(1)),
          ))
              .toList(),
          onChanged: (value) {
            setState(() {
              _status = value!;
            });
          },
        ),
      ),
    );
  }

  Widget _buildNotes() {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        const Text("Notes & Review",
            style: TextStyle(
                fontWeight: FontWeight.bold,
                color: Colors.white,
                fontSize: 21)),
        const SizedBox(height: 12),
        Container(
          padding: const EdgeInsets.all(12),
          decoration: BoxDecoration(
            color: Colors.white.withOpacity(0.1),
            borderRadius: BorderRadius.circular(12),
          ),
          child: TextField(
            controller: notesController,
            minLines: 4,
            maxLines: 8,
            cursorColor: Colors.orangeAccent,
            style: const TextStyle(color: Colors.white),
            decoration: const InputDecoration(
              border: InputBorder.none,
              hintText: "Write your notes or review here...",
              hintStyle: TextStyle(color: Colors.white54),
            ),
          ),
        ),
      ],
    );
  }

  Widget _buildActionButtons() {
    return Row(
      children: [
        Expanded(
          child: ElevatedButton.icon(
            onPressed: _updateBook,
            icon: const Icon(Icons.update, color: Colors.white),
            label: const Text("Update Book", style: TextStyle(fontSize: 16)),
            style: ElevatedButton.styleFrom(
              backgroundColor: Colors.blue,
              padding: const EdgeInsets.symmetric(vertical: 14),
              shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(12)),
            ),
          ),
        ),
        const SizedBox(width: 10),
        Expanded(
          child: ElevatedButton.icon(
            onPressed: _markAsCompleted,
            icon: const Icon(Icons.check, color: Colors.white),
            label: const Text("Complete", style: TextStyle(fontSize: 16)),
            style: ElevatedButton.styleFrom(
              backgroundColor: Colors.green,
              padding: const EdgeInsets.symmetric(vertical: 14),
              shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(12)),
            ),
          ),
        ),
      ],
    );
  }

  Widget _buildPlaceholderImage() {
    return Container(
      width: double.infinity,
      height: 250,
      color: Colors.grey[800],
      child: const Icon(Icons.book, color: Colors.white54, size: 64),
    );
  }

  String _formatDate(DateTime date) {
    return "${date.day}/${date.month}/${date.year}";
  }

  String _calculateDaysRemaining() {
    if (widget.book.goal == null) return "No goal set";
    final now = DateTime.now();
    final difference = widget.book.goal!.difference(now);
    final days = difference.inDays;
    if (days < 0) return "Goal passed by ${days.abs()} days";
    if (days == 0) return "Today is the goal!";
    return "$days days";
  }

  void _markAsCompleted() {
    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        title: const Text("Mark as Completed"),
        content: const Text("This will mark the book as 100% complete."),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context),
            child: const Text("Cancel"),
          ),
          TextButton(
            onPressed: () async {
              await BooksDataBase.instance.updateBook(
                widget.book.copy(
                  ReadPro: 1.0,
                  status: 'completed',
                ),
              );
              Navigator.pop(context);
              ScaffoldMessenger.of(context).showSnackBar(
                const SnackBar(content: Text("Book marked as completed!")),
              );
              Navigator.pushReplacement(
                context,
                MaterialPageRoute(builder: (context) => Homepage()),
              );
            },
            child: const Text("Confirm"),
          ),
        ],
      ),
    );
  }
}