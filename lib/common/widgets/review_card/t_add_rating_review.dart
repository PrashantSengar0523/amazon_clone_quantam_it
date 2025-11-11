// import 'package:your_gate/utils/popups/dialogs.dart';
// import 'package:flutter/material.dart';
// import 'package:flutter_rating_bar/flutter_rating_bar.dart';
// import 'package:iconsax/iconsax.dart';

// class AddRatingReviewDialog extends StatefulWidget {
//   final void Function(double rating, String review)? onSubmit;

//   const AddRatingReviewDialog({super.key, this.onSubmit});

//   @override
//   State<AddRatingReviewDialog> createState() => _AddRatingReviewDialogState();
// }

// class _AddRatingReviewDialogState extends State<AddRatingReviewDialog> {
//   double _rating = 0;
//   final TextEditingController _reviewController = TextEditingController();

//   @override
//   Widget build(BuildContext context) {
//     final textStyle = Theme.of(context).textTheme;

//     return TDialogs.defaultDialog(context: context,
//       child: Column(
//         mainAxisSize: MainAxisSize.min,
//         children: [
//           /// Header Row
//           Row(
//             mainAxisAlignment: MainAxisAlignment.spaceBetween,
//             children: [
//               Text(
//                 "Rate our Product",
//                 style: textStyle.titleMedium,
//               ),
//               IconButton(
//                 icon: const Icon(Icons.close_rounded),
//                 onPressed: () => Navigator.pop(context),
//               ),
//             ],
//           ),
      
//           const SizedBox(height: 16),
      
//           /// Star Rating
//           RatingBar.builder(
//             initialRating: 0,
//             minRating: 1,
//             direction: Axis.horizontal,
//             allowHalfRating: true,
//             itemSize: 36,
//             itemPadding: const EdgeInsets.symmetric(horizontal: 4),
//             itemBuilder: (context, _) => const Icon(
//               Iconsax.star,
//               color: Colors.amber,
//             ),
//             onRatingUpdate: (rating) {
//               setState(() => _rating = rating);
//             },
//           ),
      
//           const SizedBox(height: 20),
      
//           /// Optional Review
//           TextField(
//             controller: _reviewController,
//             maxLines: 3,
//             decoration: const InputDecoration(
//               hintText: "Leave a review (optional)",
//               border: OutlineInputBorder(),
//             ),
//           ),
      
//           const SizedBox(height: 20),
      
//           /// Submit Button
//           ElevatedButton(
//             onPressed: () {
//               if (widget.onSubmit != null) {
//                 widget.onSubmit!(_rating, _reviewController.text.trim());
//               }
//               Navigator.pop(context);
//             },
//             child: const Text("Submit"),
//           )
//         ],
//       ),
//     );
//   }

  
// }
