import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:flutter/services.dart';
import 'package:ticket_app/bukti.dart';

class Pembayaran extends StatefulWidget {
  final String title;
  final String subtitle;
  final String price;

  const Pembayaran({
    super.key,
    required this.title,
    required this.subtitle,
    required this.price,
  });

  @override
  State<Pembayaran> createState() => _PembayaranState();
}

class _PembayaranState extends State<Pembayaran> {
  // POP UP TUNAI
  void _showCustomDialog(BuildContext context) {
    showDialog(
      context: context,
      builder: (context) => Dialog(
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(20)),
        backgroundColor: Colors.white,
        child: SingleChildScrollView(
          padding: const EdgeInsets.all(20),
          child: Column(mainAxisSize: MainAxisSize.min, children: [
            Row(mainAxisAlignment: MainAxisAlignment.spaceBetween, children: [
              Text("Pembayaran Tunai",
                  style: GoogleFonts.poppins(
                      fontWeight: FontWeight.bold,
                      fontSize: 16,
                      color: Colors.blue[800])),
              GestureDetector(
                  onTap: () => Navigator.pop(context),
                  child: const Icon(Icons.close, color: Colors.grey)),
            ]),
            const SizedBox(height: 16),
            Image.asset('assets/images/cash_payment.png',
                width: 100, height: 100),
            const SizedBox(height: 12),
            Text("Pembayaran Tunai",
                style: GoogleFonts.poppins(
                    fontSize: 16, fontWeight: FontWeight.w600)),
            const SizedBox(height: 8),
            Text(
              "Jika pembayaran telah diterima, klik tombol konfirmasi pembayaran untuk menyelesaikan transaksi",
              textAlign: TextAlign.center,
              style: GoogleFonts.poppins(fontSize: 13, color: Colors.grey[600]),
            ),
            const SizedBox(height: 20),
            SizedBox(
              width: double.infinity,
              child: ElevatedButton(
                style: ElevatedButton.styleFrom(
                  backgroundColor: Colors.blue,
                  padding: const EdgeInsets.symmetric(vertical: 12),
                  shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(12)),
                ),
                onPressed: () {
                  Navigator.push(
                      context, MaterialPageRoute(builder: (_) => const Bukti()));
                },
                child: Text("Konfirmasi Pembayaran",
                    style: GoogleFonts.poppins(
                        fontSize: 14,
                        fontWeight: FontWeight.w600,
                        color: Colors.white)),
              ),
            ),
          ]),
        ),
      ),
    );
  }

  // POP UP DEBIT
  void _showCustomDebit(BuildContext context) {
    const String nomorKartu = "8810 7766 1234 9876";
    showDialog(
      context: context,
      builder: (context) => Dialog(
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(20)),
        backgroundColor: Colors.white,
        child: SingleChildScrollView(
          padding: const EdgeInsets.all(20),
          child: Column(mainAxisSize: MainAxisSize.min, children: [
            Row(mainAxisAlignment: MainAxisAlignment.spaceBetween, children: [
              Text("Pembayaran Kartu Kredit",
                  style: GoogleFonts.poppins(
                      fontWeight: FontWeight.bold,
                      fontSize: 16,
                      color: Colors.blue[800])),
              GestureDetector(
                  onTap: () => Navigator.pop(context),
                  child: const Icon(Icons.close, color: Colors.grey)),
            ]),
            const SizedBox(height: 16),
            Image.asset('assets/images/debit_payment.png',
                width: 100, height: 100),
            const SizedBox(height: 12),
            Container(
              padding:
                  const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
              decoration: BoxDecoration(
                  border: Border.all(color: Colors.grey.shade300),
                  borderRadius: BorderRadius.circular(8)),
              child: Row(mainAxisSize: MainAxisSize.min, children: [
                Text(nomorKartu,
                    style: GoogleFonts.poppins(
                        fontSize: 14, fontWeight: FontWeight.w500)),
                const SizedBox(width: 8),
                ElevatedButton.icon(
                  style: ElevatedButton.styleFrom(
                    backgroundColor: Colors.blue.shade50,
                    foregroundColor: Colors.blue,
                    padding:
                        const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
                    minimumSize: Size.zero,
                    tapTargetSize: MaterialTapTargetSize.shrinkWrap,
                  ),
                  icon:
                      Image.asset('assets/images/salin.png', width: 16, height: 16),
                  label: const Text("Salin", style: TextStyle(fontSize: 12)),
                  onPressed: () {
                    Clipboard.setData(const ClipboardData(text: nomorKartu));
                    ScaffoldMessenger.of(context).showSnackBar(
                        const SnackBar(content: Text("Nomor kartu disalin")));
                  },
                ),
              ]),
            ),
            const SizedBox(height: 20),
            Text("Transfer Pembayaran",
                style: GoogleFonts.poppins(
                    fontSize: 16, fontWeight: FontWeight.w600)),
            const SizedBox(height: 8),
            Text(
              "Pastikan nominal dan tujuan pembayaran sudah benar sebelum melanjutkan.",
              textAlign: TextAlign.center,
              style: GoogleFonts.poppins(fontSize: 13, color: Colors.grey[600]),
            ),
            const SizedBox(height: 20),
            SizedBox(
              width: double.infinity,
              child: ElevatedButton(
                style: ElevatedButton.styleFrom(
                  backgroundColor: Colors.blue,
                  padding: const EdgeInsets.symmetric(vertical: 12),
                  shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(12)),
                ),
                onPressed: () {
                  Navigator.push(
                      context, MaterialPageRoute(builder: (_) => const Bukti()));
                },
                child: Text("Konfirmasi Pembayaran",
                    style: GoogleFonts.poppins(
                        fontSize: 14,
                        fontWeight: FontWeight.w600,
                        color: Colors.white)),
              ),
            ),
          ]),
        ),
      ),
    );
  }

  // POP UP QRIS
  void _showCustomQris(BuildContext context) {
    showDialog(
      context: context,
      builder: (context) => Dialog(
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(20)),
        backgroundColor: Colors.white,
        child: SingleChildScrollView(
          padding: const EdgeInsets.all(20),
          child: Column(mainAxisSize: MainAxisSize.min, children: [
            Row(mainAxisAlignment: MainAxisAlignment.spaceBetween, children: [
              Text("Pembayaran QRIS",
                  style: GoogleFonts.poppins(
                      fontWeight: FontWeight.bold,
                      fontSize: 16,
                      color: Colors.blue[800])),
              GestureDetector(
                  onTap: () => Navigator.pop(context),
                  child: const Icon(Icons.close, color: Colors.grey)),
            ]),
            const SizedBox(height: 16),
            Image.asset('assets/images/qris_payment.png',
                width: 100, height: 100),
            const SizedBox(height: 12),
            Text("Scan QR Untuk Membayar",
                style: GoogleFonts.poppins(
                    fontSize: 16, fontWeight: FontWeight.w600)),
            const SizedBox(height: 8),
            Text(
              "Gunakan aplikasi e-wallet atau mobile banking untuk scan QR di atas.",
              textAlign: TextAlign.center,
              style: GoogleFonts.poppins(fontSize: 13, color: Colors.grey[600]),
            ),
            const SizedBox(height: 20),
            SizedBox(
              width: double.infinity,
              child: ElevatedButton(
                style: ElevatedButton.styleFrom(
                  backgroundColor: Colors.blue,
                  padding: const EdgeInsets.symmetric(vertical: 12),
                  shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(12)),
                ),
                onPressed: () {
                  Navigator.push(
                      context, MaterialPageRoute(builder: (_) => const Bukti()));
                },
                child: Text("Konfirmasi Pembayaran",
                    style: GoogleFonts.poppins(
                        fontSize: 14,
                        fontWeight: FontWeight.w600,
                        color: Colors.white)),
              ),
            ),
          ]),
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      resizeToAvoidBottomInset: true,
      backgroundColor: const Color(0xFFF5F5F5),
      appBar: AppBar(
        backgroundColor: Colors.white,
        elevation: 0,
        centerTitle: true,
        title: Text("Pembayaran",
            style: GoogleFonts.poppins(
                fontWeight: FontWeight.bold, color: Colors.black87)),
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16),
        child: Column(crossAxisAlignment: CrossAxisAlignment.stretch, children: [
          Container(
            padding: const EdgeInsets.all(16),
            decoration: BoxDecoration(
              color: Colors.white,
              borderRadius: BorderRadius.circular(16),
              boxShadow: [
                BoxShadow(
                    color: Colors.black.withOpacity(0.1),
                    blurRadius: 8,
                    offset: const Offset(0, 4))
              ],
            ),
            child: Row(crossAxisAlignment: CrossAxisAlignment.start, children: [
              Container(
                height: 50,
                width: 50,
                decoration: BoxDecoration(
                    color: Colors.blue[50],
                    borderRadius: BorderRadius.circular(12)),
                child: Padding(
                  padding: const EdgeInsets.all(8),
                  child: Image.asset('assets/images/vector.png',
                      fit: BoxFit.contain),
                ),
              ),
              const SizedBox(width: 12),
              Expanded(
                child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text("Total Tagihan",
                          style: GoogleFonts.poppins(
                              color: Colors.grey[600], fontSize: 14)),
                      Text(widget.price,
                          style: GoogleFonts.poppins(
                              fontWeight: FontWeight.bold,
                              fontSize: 22,
                              color: Colors.black87)),
                      const SizedBox(height: 8),
                      Row(
                          mainAxisAlignment: MainAxisAlignment.spaceBetween,
                          children: [
                            Text("Nama Pesanan",
                                style: GoogleFonts.poppins(
                                    fontSize: 14, color: Colors.grey[600])),
                            Flexible(
                                child: Text(
                                    "${widget.title} - ${widget.subtitle}",
                                    textAlign: TextAlign.end,
                                    style: GoogleFonts.poppins(
                                        fontSize: 14,
                                        fontWeight: FontWeight.w500))),
                          ]),
                      const SizedBox(height: 4),
                      Row(
                          mainAxisAlignment: MainAxisAlignment.spaceBetween,
                          children: [
                            Text("Tanggal",
                                style: GoogleFonts.poppins(
                                    fontSize: 14, color: Colors.grey[600])),
                            Text("22 Mei 2025",
                                style: GoogleFonts.poppins(
                                    fontSize: 14,
                                    fontWeight: FontWeight.w500)),
                          ]),
                    ]),
              )
            ]),
          ),
          const SizedBox(height: 20),
          Text("Pilih Metode Pembayaran",
              style: GoogleFonts.poppins(
                  fontSize: 14, fontWeight: FontWeight.w600)),
          const SizedBox(height: 12),
          GestureDetector(
              onTap: () => _showCustomDialog(context),
              child: _buildPaymentOption(
                  asset: 'assets/images/uang.png', title: "Tunai (Cash)")),
          const SizedBox(height: 12),
          GestureDetector(
              onTap: () => _showCustomDebit(context),
              child: _buildPaymentOption(
                  asset: 'assets/images/kartu.png', title: "Kartu Kredit")),
          const SizedBox(height: 12),
          GestureDetector(
              onTap: () => _showCustomQris(context),
              child: _buildPaymentOption(
                  asset: 'assets/images/qris.png', title: "QRIS / QR Pay")),
          const SizedBox(height: 24),
          Text("Punya pertanyaan?",
              style:
                  GoogleFonts.poppins(fontSize: 12, color: Colors.grey[600])),
          const SizedBox(height: 8),
          Container(
              padding: const EdgeInsets.all(12),
              decoration: BoxDecoration(
                  color: Colors.white,
                  borderRadius: BorderRadius.circular(12),
                  boxShadow: [
                    BoxShadow(
                        color: Colors.black.withOpacity(0.05),
                        blurRadius: 4,
                        offset: const Offset(0, 2))
                  ]),
              child: Row(children: [
                Padding(
                    padding: const EdgeInsets.all(4),
                    child: Image.asset('assets/images/bantuan.png',
                        width: 24, height: 24)),
                const SizedBox(width: 8),
                Expanded(
                    child: Text("Hubungi Admin untuk bantuan pembayaran.",
                        style: GoogleFonts.poppins(fontSize: 13))),
              ]))
        ]),
      ),
    );
  }

  Widget _buildPaymentOption({required String asset, required String title}) {
    return Container(
      padding: const EdgeInsets.symmetric(vertical: 12, horizontal: 12),
      decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.circular(12),
          boxShadow: [
            BoxShadow(
                color: Colors.black.withOpacity(0.05),
                blurRadius: 4,
                offset: const Offset(0, 2))
          ]),
      child: Row(children: [
        Image.asset(asset, width: 28, height: 28),
        const SizedBox(width: 12),
        Expanded(
            child: Text(title,
                style: GoogleFonts.poppins(
                    fontSize: 14, fontWeight: FontWeight.w500))),
        const Icon(Icons.chevron_right, color: Colors.grey),
      ]),
    );
  }
}
