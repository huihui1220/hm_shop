import 'package:flutter/material.dart';
import 'package:hm_shop/components/home/hmCategory.dart';
import 'package:hm_shop/components/home/hmHot.dart';
import 'package:hm_shop/components/home/hmMoreList.dart';
import 'package:hm_shop/components/home/hmSlider.dart';
import 'package:hm_shop/components/home/hmSuggestion.dart';

class HomeView extends StatefulWidget {
  HomeView({Key? key}) : super(key: key);

  @override
  _HomeViewState createState() => _HomeViewState();
}

class _HomeViewState extends State<HomeView> {
  List<Widget> _getScrollChildern() {
    return [
      SliverToBoxAdapter(child: HmSlider()), //轮播图
      SliverToBoxAdapter(child: SizedBox(height: 10)), //间距
      // sliverGrid sliverList 只能纵向排列，所以分类只能用listView
      SliverToBoxAdapter(child: HmCategory()), //分类
      SliverToBoxAdapter(child: SizedBox(height: 10)), //间距
      SliverToBoxAdapter(child: HmSuggestion()), //推荐
      SliverToBoxAdapter(child: SizedBox(height: 10)), //间距
      SliverToBoxAdapter(
        child: Padding(
          padding: EdgeInsets.symmetric(horizontal: 10),
          child: Flex(
            direction: Axis.horizontal,
            children: [
              Expanded(child: HmHot()),
              SizedBox(width: 10),
              Expanded(child: HmHot()),
            ],
          ),
        ),
      ), //爆款
      // SliverToBoxAdapter(child: HmMoreList()), //无限滚动
      SliverToBoxAdapter(child: SizedBox(height: 10)), //间距

      HmMoreList(),
    ];
  }

  @override
  Widget build(BuildContext context) {
    return CustomScrollView(slivers: _getScrollChildern());
  }
}
