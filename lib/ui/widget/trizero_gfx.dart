import 'package:flutter/material.dart';
import 'package:carousel_slider/carousel_slider.dart';

class TrizeroGFX extends StatefulWidget {
  const TrizeroGFX({super.key});

  @override
  State<TrizeroGFX> createState() => _TrizeroGFXState();
}

class _TrizeroGFXState extends State<TrizeroGFX> {

  final List<String> images = [
    'https://scontent.cdninstagram.com/v/t51.82787-15/559748696_17922349380151895_1585453708583938495_n.webp?stp=dst-webp_p640x640_sh0.08&_nc_cat=105&ig_cache_key=MzczNjcwMjQxMDMxMzM1OTkzOQ%3D%3D.3-ccb1-7&ccb=1-7&_nc_sid=58cdad&efg=eyJ2ZW5jb2RlX3RhZyI6InhwaWRzLjEwODB4MTM1MC5zZHIuQzMifQ%3D%3D&_nc_ohc=EH56AcTm61YQ7kNvwGDMGfy&_nc_oc=AdmjeeVfI5ZLZ2UwW_f3TRQoLFzMo13HNjUgG2vbxoyRN5nU9Pd1SyI8aylZE2Sy1qbul8MFC1G-VUMuAf3FoA3J&_nc_ad=z-m&_nc_cid=0&_nc_zt=23&_nc_ht=scontent.cdninstagram.com&_nc_gid=bBIyUGGDNLToeP7umNbjZg&oh=00_Afi4VMd1-g_Twa3ypQvdTcW5WXvg9FIAujp6j2-b0Ub7Yw&oe=691F6422',
    'https://scontent.cdninstagram.com/v/t51.75761-15/488685188_17901481998151895_5151443404654487927_n.webp?_nc_cat=103&ig_cache_key=MzYwMzEyMjc4MzU1Mjk5ODYxOA%3D%3D.3-ccb1-7&ccb=1-7&_nc_sid=58cdad&efg=eyJ2ZW5jb2RlX3RhZyI6InhwaWRzLjEwODB4MTM1MC5zZHIuQzMifQ%3D%3D&_nc_ohc=ykiIeQkLSX8Q7kNvwFyfWFE&_nc_oc=AdmGaoJF0CRnj361lZgedddQEmxUuWa9NykA5mPjrxMLK4JvtcxnOX0obFjDlTPNnVS76DnTcytBqpinEKA8-CIe&_nc_ad=z-m&_nc_cid=0&_nc_zt=23&_nc_ht=scontent.cdninstagram.com&_nc_gid=zNjyyQ7yRbxs1-1Buz8evQ&oh=00_AfiUD-vm76V2sF01PCDau1dWg36YoJXhIACq5_TUlXJO3A&oe=691F8198',
    'https://scontent.cdninstagram.com/v/t51.82787-15/580494240_18408458128191610_2372938087218743774_n.webp?stp=dst-webp_p640x640_sh0.08&_nc_cat=110&ig_cache_key=Mzc2MzU0NDUyMTEwMDYyNjk1MA%3D%3D.3-ccb1-7&ccb=1-7&_nc_sid=58cdad&efg=eyJ2ZW5jb2RlX3RhZyI6InhwaWRzLjE0NDB4MTgwMC5zZHIuQzMifQ%3D%3D&_nc_ohc=OtyauEchlMoQ7kNvwGoqBrc&_nc_oc=AdmI9MGkM0CCPvnyKPTWKZvONSm9T4w8ljLaG4uKklWNzjZtWMs5JRstA-0qyjM6-IBeYiLVPA0UW0zNXmDjubOL&_nc_ad=z-m&_nc_cid=0&_nc_zt=23&_nc_ht=scontent.cdninstagram.com&_nc_gid=zNjyyQ7yRbxs1-1Buz8evQ&oh=00_Afh6aDzDL-mLllNKKDyAxpgVIax5hoXXIwHtRvYMdteCzg&oe=691F6642',
  ];

  ImageProvider getImageProvider(String imagePath) {
    return NetworkImage(imagePath);
  }


  @override
  Widget build(BuildContext context) {

    return Column(
      children: [        

        CarouselSlider(
          items: images.map((item) => Container(
            margin: const EdgeInsets.all(2),
            decoration: BoxDecoration(
              borderRadius: BorderRadius.circular(10),
              image: DecorationImage(
                image: getImageProvider(item),
                fit: BoxFit.cover,
              ),
            ),
          )).toList(),
          options: CarouselOptions(
            height: 380,
          ),
        ),

      ]

    );
  }
}