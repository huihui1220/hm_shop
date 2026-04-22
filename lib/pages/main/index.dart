import 'package:flutter/material.dart';
import 'package:hm_shop/pages/cart/index.dart';
import 'package:hm_shop/pages/category/index.dart';
import 'package:hm_shop/pages/home/index.dart';
import 'package:hm_shop/pages/mine/index.dart';

class MainPage extends StatefulWidget {
  MainPage({Key? key}) : super(key: key);

  @override
  _MainPageState createState() => _MainPageState();
}

class _MainPageState extends State<MainPage> {
  // 定义数据  根据数据进行渲染4个导航
  // 一般应用程序的导航是固定的，所以可以提前定义好
  final List<Map<String, String>> _tabList = [
    {
      'icon': 'lib/assets/ic_public_home_normal.png',
      'active_icon': 'lib/assets/ic_public_home_active.png',
      'text': '首页',
    },
    {
      'icon': 'lib/assets/ic_public_pro_normal.png',
      'active_icon': 'lib/assets/ic_public_pro_active.png',
      'text': '分类',
    },
    {
      'icon': 'lib/assets/ic_public_cart_normal.png',
      'active_icon': 'lib/assets/ic_public_cart_active.png',
      'text': '购物车',
    },
    {
      'icon': 'lib/assets/ic_public_my_normal.png',
      'active_icon': 'lib/assets/ic_public_my_active.png',
      'text': '我的',
    },
  ];

  // 定义当前选中的导航
  int _currentIndex = 0;

  // 定义导航栏的点击事件
  void _onTabTapped(int index) {
    setState(() {
      _currentIndex = index;
    });
  }

  List<BottomNavigationBarItem> _getTabBarWidget() {
    // 先用map()方法生成导航栏
    // 这种方法在数据量较少时比较方便，如果数据量较多，建议使用List.generate()方法
    // return _tabList.map((item){
    //   return BottomNavigationBarItem(
    //     icon: Image.asset(item['icon']!, width: 24, height: 24),
    //     activeIcon: Image.asset(item['active_icon']!, width: 24, height: 24),
    //     label: item['text']!,
    //   );
    // }).toList();
    // 用List.generate()方法生成导航栏
    return List.generate(_tabList.length, (index) {
      return BottomNavigationBarItem(
        icon: Image.asset(_tabList[index]['icon']!, width: 30, height: 30),
        activeIcon: Image.asset(
          _tabList[index]['active_icon']!,
          width: 30,
          height: 30,
        ),
        label: _tabList[index]['text']!,
      );
    });
  }

  List<Widget> _getChildren() {
    return [
      Center(child: HomeView()),
      Center(child: CategoryView()),
      Center(child: CartView()),
      Center(child: MineView()),
    ];
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      // appBar: AppBar(title: Text('首页')),
      // SafeArea 避开安全区的组件  用于防止导航栏被其他元素遮挡，例如键盘弹出
      // IndexedStack 堆叠组件，用于放置四个导航对应的内容组件
      body: SafeArea(
        child: IndexedStack(index: _currentIndex, children: _getChildren()),
      ),
      bottomNavigationBar: BottomNavigationBar(
        showUnselectedLabels: true, //显示未选中的标签
        // showselectedLabels: true,//显示选中的标签
        selectedItemColor: Colors.black,
        unselectedItemColor: Colors.black,
        onTap: _onTabTapped,
        items: _getTabBarWidget(),
        currentIndex: _currentIndex,
      ),
    );
  }
}
