import 'package:flutter/material.dart';

class ImageDart extends StatelessWidget {
  const ImageDart({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text("Deepika Mam App"), centerTitle: true),
      body: ListView.separated(
        itemCount: 50,
        separatorBuilder: (context,index) => SizedBox(height: 20,),
        itemBuilder: (context, index) {
          return const ProductCard();
        },
      ),
    );
  }
}

class ProductCard extends StatelessWidget {
  const ProductCard({super.key});

  @override
  Widget build(BuildContext context) {
    return const RepaintBoundary(
      child: Padding(
        padding: EdgeInsets.symmetric(horizontal: 20),
        child: Row(
          children: [
            // 🖼 Image part - isko const nahi kar sakte kyunki dynamic hai
            _ProductImage(),
            SizedBox(width: 16),
            // 📝 Right side details - pure ko const banao
            _ProductDetails(),
          ],
        ),
      ),
    );
  }
}

// 🔥 Image ko alag widget banao
class _ProductImage extends StatelessWidget {
  const _ProductImage();

  @override
  Widget build(BuildContext context) {
    return ClipRRect(
      borderRadius: BorderRadius.circular(20),
      child: Image.asset(
        "aesstes/girl.png",
        height: 210,
        width: 150,
        fit: BoxFit.cover,
        filterQuality: FilterQuality.medium,
        cacheWidth: 300, // 👈 ADD THIS - bitmap size kam karega
        cacheHeight: 420,
      ),
    );
  }
}

// 🔥 Pure details section ko const banao
class _ProductDetails extends StatelessWidget {
  const _ProductDetails();

  @override
  Widget build(BuildContext context) {
    return const Expanded(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          _TitleText(),
          SizedBox(height: 8),
          _DescriptionText(),
          SizedBox(height: 20),
          _PriceRow(),
          _DiscountPriceRow(),
        ],
      ),
    );
  }
}

// 🔥 Har text ko alag const widget banao
class _TitleText extends StatelessWidget {
  const _TitleText();

  @override
  Widget build(BuildContext context) {
    return const Text(
      "Cotton Shirt",
      style: TextStyle(fontSize: 23, fontWeight: FontWeight.bold),
    );
  }
}

class _DescriptionText extends StatelessWidget {
  const _DescriptionText();

  @override
  Widget build(BuildContext context) {
    return const Text(
      "This is 100% cotton shirt which is made by Bangladesh.",
      style: TextStyle(fontSize: 16, fontWeight: FontWeight.w600),
    );
  }
}

// 🔥 Price row ko optimize karo
class _PriceRow extends StatelessWidget {
  const _PriceRow();

  @override
  Widget build(BuildContext context) {
    return const Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        Text(
          "\$160",
          style: TextStyle(
            fontSize: 23,
            fontWeight: FontWeight.bold,
            color: Colors.grey,
            decoration: TextDecoration.lineThrough,
            decorationThickness: 2,
          ),
        ),
        Text(
          "Colour",
          style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
        ),
      ],
    );
  }
}

// 🔥 Discount price with color boxes
class _DiscountPriceRow extends StatelessWidget {
  const _DiscountPriceRow();

  @override
  Widget build(BuildContext context) {
    return const Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        Text(
          "\$112",
          style: TextStyle(
            fontSize: 23,
            fontWeight: FontWeight.bold,
            color: Colors.orange,
          ),
        ),
        _ColorBoxes(),
      ],
    );
  }
}

// 🔥 Color boxes ko pre-compose karo
class _ColorBoxes extends StatelessWidget {
  const _ColorBoxes();

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      width: 100,
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceEvenly,
        children: [
          ColoredBox(
            color: Colors.orange,
            child: SizedBox(height: 30, width: 30),
          ),
          ColoredBox(
            color: Colors.blue,
            child: SizedBox(height: 30, width: 30),
          ),
          ColoredBox(
            color: Colors.green,
            child: SizedBox(height: 30, width: 30),
          ),
        ],
      ),
    );
  }
}

