import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

class DetailPage extends StatelessWidget {
  final String imagePath;
  final String nameShop;
  final String rating;
  final String jamBuka;
  final String address;
  final String description;
  final int reviewCount;

  const DetailPage({
    Key? key,
    required this.imagePath,
    required this.nameShop,
    required this.rating,
    required this.jamBuka,
    this.address = '',
    this.description = '',
    this.reviewCount = 0,
  }) : super(key: key);

  // Helper untuk menampilkan bintang (ikon)
  Widget _buildStars(double value) {
    int full = value.floor();
    bool half = (value - full) >= 0.5;
    return Row(
      mainAxisSize: MainAxisSize.min,
      children: List.generate(5, (i) {
        if (i < full) {
          return const Icon(Icons.star, color: Colors.amber, size: 18);
        } else if (i == full && half) {
          return const Icon(Icons.star_half, color: Colors.amber, size: 18);
        } else {
          return const Icon(Icons.star_border, color: Colors.grey, size: 18);
        }
      }),
    );
  }

  @override
  Widget build(BuildContext context) {
    final double ratingValue = double.tryParse(rating) ?? 0.0;

    return Scaffold(
      backgroundColor: Colors.white,
      body: SafeArea(
        child: Column(
          children: [
            // HEADER IMAGE + ACTIONS
            Stack(
              children: [
                SizedBox(
                  width: double.infinity,
                  height: 230,
                  child: Image.asset(
                    imagePath,
                    fit: BoxFit.cover,
                  ),
                ),

                // overlay rounded white container below image
                Positioned(
                  top: 200,
                  left: 0,
                  right: 0,
                  child: Container(
                    height: 20,
                    decoration: const BoxDecoration(
                      color: Colors.white,
                      borderRadius:
                          BorderRadius.vertical(top: Radius.circular(18)),
                    ),
                  ),
                ),

                // Back & Share buttons
                Positioned(
                  top: 12,
                  left: 12,
                  child: CircleAvatar(
                    backgroundColor: Colors.white.withOpacity(0.9),
                    child: IconButton(
                      padding: EdgeInsets.zero,
                      icon: const Icon(Icons.arrow_back, color: Colors.black),
                      onPressed: () => Navigator.pop(context),
                    ),
                  ),
                ),
                Positioned(
                  top: 12,
                  right: 12,
                  child: CircleAvatar(
                    backgroundColor: Colors.white.withOpacity(0.9),
                    child: IconButton(
                      padding: EdgeInsets.zero,
                      icon: const Icon(Icons.share, color: Colors.black),
                      onPressed: () {
                        // TODO: implement share
                      },
                    ),
                  ),
                ),
              ],
            ),

            // CONTENT (scrollable)
            Expanded(
              child: SingleChildScrollView(
                padding: const EdgeInsets.fromLTRB(16, 8, 16, 24),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    // Title
                    Text(
                      nameShop,
                      style: GoogleFonts.montserrat(
                          fontSize: 20, fontWeight: FontWeight.w700),
                    ),
                    const SizedBox(height: 12),

                    // Rating + Jam buka
                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        Row(
                          children: [
                            _buildStars(ratingValue),
                            const SizedBox(width: 8),
                            Text(
                              rating,
                              style: GoogleFonts.montserrat(
                                  fontSize: 13, fontWeight: FontWeight.w600),
                            ),
                            const SizedBox(width: 6),
                            Text(
                              "($reviewCount review)",
                              style: GoogleFonts.montserrat(
                                  fontSize: 12, color: Colors.grey[600]),
                            ),
                          ],
                        ),

                        Row(
                          children: [
                            const Icon(Icons.access_time, size: 18),
                            const SizedBox(width: 6),
                            Text(
                              jamBuka,
                              style: GoogleFonts.montserrat(
                                  fontSize: 13, color: Colors.grey[700]),
                            ),
                          ],
                        ),
                      ],
                    ),
                    const SizedBox(height: 16),

                    // Promo Box
                    Container(
                      width: double.infinity,
                      padding: const EdgeInsets.symmetric(
                          horizontal: 12, vertical: 12),
                      decoration: BoxDecoration(
                        color: const Color(0xFFFFF2CC), // soft yellow
                        borderRadius: BorderRadius.circular(12),
                        boxShadow: [
                          BoxShadow(
                              color: Colors.black.withOpacity(0.02),
                              blurRadius: 6,
                              offset: const Offset(0, 2))
                        ],
                      ),
                      child: Row(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          // Left text
                          Expanded(
                            child: Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                Text(
                                  "Ada promo untuk kamu!",
                                  style: GoogleFonts.montserrat(
                                      fontWeight: FontWeight.w700),
                                ),
                                const SizedBox(height: 6),
                                Text(
                                  "Dapatkan diskon 100 ribu",
                                  style: GoogleFonts.montserrat(
                                      fontSize: 13, color: Colors.grey[800]),
                                ),
                              ],
                            ),
                          ),

                          // Button tukar
                          SizedBox(
                            height: 36,
                            child: ElevatedButton(
                              style: ElevatedButton.styleFrom(
                                elevation: 0,
                                backgroundColor: Colors.white,
                                shape: RoundedRectangleBorder(
                                  borderRadius: BorderRadius.circular(18),
                                ),
                                padding:
                                    const EdgeInsets.symmetric(horizontal: 16),
                              ),
                              onPressed: () {
                                // TODO: implement redeem action
                                ScaffoldMessenger.of(context).showSnackBar(
                                  const SnackBar(content: Text('Promo ditukar')),
                                );
                              },
                              child: Text(
                                "Tukar",
                                style: GoogleFonts.montserrat(
                                    color: Colors.black, fontSize: 13),
                              ),
                            ),
                          ),
                        ],
                      ),
                    ),

                    const SizedBox(height: 18),

                    // Alamat
                    Text(
                      "Alamat",
                      style: GoogleFonts.montserrat(
                          fontSize: 14, fontWeight: FontWeight.w700),
                    ),
                    const SizedBox(height: 8),
                    Text(
                      address.isNotEmpty
                          ? address
                          : "Jl. Kenangan Bunga No 3 RT XX RW YY\nBekasi Jawa Barat",
                      style: GoogleFonts.montserrat(
                          fontSize: 13, color: Colors.grey[700]),
                    ),

                    const SizedBox(height: 18),

                    // Deskripsi
                    Text(
                      "Deskripsi",
                      style: GoogleFonts.montserrat(
                          fontSize: 14, fontWeight: FontWeight.w700),
                    ),
                    const SizedBox(height: 8),
                    Text(
                      description.isNotEmpty
                          ? description
                          : "Lorem ipsum dolor sit amet consectetur adipiscing elit, dis consequat neque dignissim vestibulum per, venenatis pellentesque fusce phasellus cubilia auctor. Ultricies leo faucibus arcu ultrices consequat habitasse facilisi imperdiet viverra, parturient felis nulla molestie enim morbi non praesent sapien.",
                      style: GoogleFonts.montserrat(
                          fontSize: 13, color: Colors.grey[800], height: 1.5),
                    ),

                    const SizedBox(height: 22),

                    // Ulasan header
                    Text(
                      "Ulasan",
                      style: GoogleFonts.montserrat(
                          fontSize: 16, fontWeight: FontWeight.w700),
                    ),

                    const SizedBox(height: 12),

                    // Example review card (repeatable)
                    _buildReviewItem(
                      reviewerName: "Aji Pradana",
                      reviewerImage: null,
                      rating: 5,
                      title:
                          "Lorem ipsum dolor sit amet consectetur adipiscing elit",
                      context: context,
                    ),

                    const SizedBox(height: 12),

                    // Another example review
                    _buildReviewItem(
                      reviewerName: "Sinta W",
                      reviewerImage: null,
                      rating: 4,
                      title: "Tempatnya nyaman, kopinya enak",
                      context: context,
                    ),

                    const SizedBox(height: 24),

                    // Optional CTA button (pesan / reservasi)
                    SizedBox(
                      width: double.infinity,
                      child: ElevatedButton(
                        style: ElevatedButton.styleFrom(
                          backgroundColor: Colors.brown,
                          padding: const EdgeInsets.symmetric(vertical: 14),
                          shape: RoundedRectangleBorder(
                              borderRadius: BorderRadius.circular(10)),
                        ),
                        onPressed: () {
                          // TODO: implement order/reservation
                        },
                        child: Text(
                          "Pesan Meja",
                          style: GoogleFonts.montserrat(fontSize: 16),
                        ),
                      ),
                    ),
                    const SizedBox(height: 12),
                  ],
                ),
              ),
            )
          ],
        ),
      ),
    );
  }

  Widget _buildReviewItem({
    required BuildContext context,
    required String reviewerName,
    String? reviewerImage,
    required int rating,
    required String title,
  }) {
    return Row(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        // avatar
        CircleAvatar(
          radius: 22,
          backgroundImage: reviewerImage != null
              ? AssetImage(reviewerImage)
              : const AssetImage('assets/profile1.png'),
        ),
        const SizedBox(width: 12),

        // content
        Expanded(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                reviewerName,
                style: GoogleFonts.montserrat(
                    fontWeight: FontWeight.w700, fontSize: 14),
              ),
              const SizedBox(height: 6),
              Row(
                children: [
                  Row(
                    children: List.generate(
                      5,
                      (i) => Icon(
                        i < rating ? Icons.star : Icons.star_border,
                        color: Colors.amber,
                        size: 16,
                      ),
                    ),
                  ),
                ],
              ),
              const SizedBox(height: 8),
              Text(
                title,
                style: GoogleFonts.montserrat(
                    fontWeight: FontWeight.w600, fontSize: 13),
              ),
            ],
          ),
        )
      ],
    );
  }
}
