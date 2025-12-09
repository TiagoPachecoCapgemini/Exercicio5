// import 'package:flutter/material.dart';
// import 'package:cached_network_image/cached_network_image.dart';
// import '../model/model.dart';

// class FilmCard extends StatelessWidget {
//   final Filme filme;

//   const FilmCard({Key? key, required this.filme}) : super(key: key);

//   @override
//   Widget build(BuildContext context) {
//     return Container(
//       decoration: BoxDecoration(
//         color: Colors.white,
//         borderRadius: BorderRadius.circular(8),
//       ),
//       child: Column(
//         crossAxisAlignment: CrossAxisAlignment.stretch,
//         children: [
//           ClipRRect(
//             borderRadius: BorderRadius.vertical(top: Radius.circular(8)),
//             child: CachedNetworkImage(
//               imageUrl: filme.image,
//               fit: BoxFit.cover,
//               placeholder: (context, url) =>
//                   Center(child: CircularProgressIndicator()),
//               errorWidget: (context, url, error) => Icon(Icons.error),
//             ),
//           ),
//           ListTile(
//             title: Text(
//               filme.title,
//               style: TextStyle(fontWeight: FontWeight.bold),
//             ),
//             trailing: IconButton(
//               icon: Icon(Icons.favorite_border),
//               onPressed: () {
//                 // TODO: implementar favoritos com SharedPreferences
//               },
//             ),
//           ),
//         ],
//       ),
//     );
//   }
// }