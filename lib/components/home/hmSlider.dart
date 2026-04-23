import 'package:carousel_slider/carousel_slider.dart';
import 'package:flutter/material.dart';
import 'package:hm_shop/viewmodels/home.dart';

class HmSlider extends StatefulWidget {
  final List<BannerItem> bannerList;
  HmSlider({Key? key, required this.bannerList}) : super(key: key);

  @override
  _HmSliderState createState() => _HmSliderState();
}

class _HmSliderState extends State<HmSlider> {
  Widget _getSlider() {
    // 在flutter中获取屏幕宽度的方法
    // 1. 获取屏幕宽度
    final double screenWidth = MediaQuery.of(context).size.width; //屏幕宽度
    // 2. 获取屏幕高度
    // 3. 获取屏幕密度
    // 4. 获取屏幕像素
    // 返回轮播图插件 CarouselSlider是轮播图插件
    return CarouselSlider(
      items: List.generate(widget.bannerList.length, (index) {
        return Image.network(
          widget.bannerList[index].imgUrl,
          fit: BoxFit.cover,
          width: screenWidth,
        );
      }),
      options: CarouselOptions(
        viewportFraction: 1.0,
        autoPlay: true, //开启自动播放
        autoPlayInterval: Duration(seconds: 3), //自动播放间隔时间
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Stack(children: [_getSlider()]);
  }
}
