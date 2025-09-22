import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:ticket_app/pembayaran.dart';

class HomePage extends StatefulWidget {
  const HomePage({Key? key}) : super(key: key);

  @override
  State<HomePage> createState() => _HomePageState();
}

class _HomePageState extends State<HomePage> {
  int _selectedIndex = -1;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.grey[200],
      appBar: AppBar(
        backgroundColor: Colors.white,
        title: Text(
          "Ticketing App",
          style: GoogleFonts.poppins(fontWeight: FontWeight.bold),
        ),
        centerTitle: true,
        automaticallyImplyLeading: false,
      ),
      body: ListView(
        padding: const EdgeInsets.symmetric(vertical: 20),
        children: [
          _buildTicketCard(
            index: 0,
            title: "Ticket Untuk Dewasa",
            subtitle: "VIP",
            price: "Rp. 450.000",
          ),
          const SizedBox(height: 20),
          _buildTicketCard(
            index: 1,
            title: "Ticket Untuk Anak",
            subtitle: "Reguler",
            price: "Rp. 150.000",
          ),
          const SizedBox(height: 20),
          _buildTicketCard(
            index: 2,
            title: "Ticket Untuk Dewasa",
            subtitle: "Reguler",
            price: "Rp. 300.000",
          ),
          const SizedBox(height: 20),
          _buildTicketCard(
            index: 3,
            title: "Ticket Untuk Anak",
            subtitle: "VIP",
            price: "Rp. 250.000",
          ),
        ],
      ),
    );
  }

  Widget _buildTicketCard({
    required int index,
    required String title,
    required String subtitle,
    required String price,
  }) {
    final bool isSelected = _selectedIndex == index;
    return GestureDetector(
      onTap: () {
        setState(() {
          _selectedIndex = index;
        });
      },
      child: Container(
        height: 115,
        width: double.infinity,
        margin: const EdgeInsets.symmetric(horizontal: 20),
        padding: const EdgeInsets.all(10),
        decoration: BoxDecoration(
          color: isSelected ? Colors.blue[50] : Colors.white,
          borderRadius: BorderRadius.circular(20),
          border: Border.all(
            color: isSelected ? Colors.blue : Colors.transparent,
            width: 2,
          ),
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(title,
                style: GoogleFonts.poppins(
                    fontSize: 16, fontWeight: FontWeight.bold)),
            const SizedBox(height: 5),
            Text(subtitle,
                style: GoogleFonts.poppins(
                    fontSize: 14, fontWeight: FontWeight.normal)),
            const Spacer(),
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Text(price,
                    style: GoogleFonts.poppins(
                        color: Colors.blue,
                        fontSize: 16,
                        fontWeight: FontWeight.bold)),
                GestureDetector(
                  onTap: () {
                    Navigator.push(
                      context,
                      MaterialPageRoute(
                        builder: (context) => Pembayaran(
                          title: title,
                          subtitle: subtitle,
                          price: price,
                        ),
                      ),
                    );
                  },
                  child: Container(
                    height: 40,
                    width: 100,
                    decoration: BoxDecoration(
                      borderRadius: BorderRadius.circular(20),
                      color: Colors.blue,
                    ),
                    child: Row(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        const Icon(Icons.shopping_cart,
                            color: Colors.white, size: 20),
                        const SizedBox(width: 5),
                        Text("Beli",
                            style: GoogleFonts.poppins(
                                color: Colors.white, fontSize: 16)),
                      ],
                    ),
                  ),
                ),
              ],
            )
          ],
        ),
      ),
    );
  }
}
