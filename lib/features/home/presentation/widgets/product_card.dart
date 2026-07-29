import 'package:cached_network_image/cached_network_image.dart';
import 'package:flutter/material.dart';

import '../../../../core/database/database.dart';
import '../../domain/entities/product.dart';


class ProductCard extends StatelessWidget {

  final Product product;

  final VoidCallback onTap;

  const ProductCard({
    super.key,
    required this.product,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {

    return Card(

      margin: const EdgeInsets.all(10),

      child: InkWell(

        onTap: onTap,

        child: Padding(

          padding: const EdgeInsets.all(12),

          child: Row(

            children: [

              CachedNetworkImage(

                imageUrl: product.thumbnail,

                width: 90,

                height: 90,

                fit: BoxFit.cover,

              ),

              const SizedBox(width: 16),

              Expanded(

                child: Column(

                  crossAxisAlignment: CrossAxisAlignment.start,

                  children: [

                    Text(

                      product.title,

                      maxLines: 2,

                      overflow: TextOverflow.ellipsis,

                      style: const TextStyle(
                        fontWeight: FontWeight.bold,
                        fontSize: 16,
                      ),

                    ),

                    const SizedBox(height: 8),

                    Text(

                      "₹${product.price}",

                      style: const TextStyle(
                        color: Colors.green,
                        fontSize: 18,
                        fontWeight: FontWeight.bold,
                      ),

                    ),

                  ],

                ),

              )

            ],

          ),

        ),

      ),

    );

  }

}