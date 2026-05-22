import VueRouter from 'vue-router'
//引入组件
import Index from '../pages'
import Home from '../pages/home/home'
import Login from '../pages/login/login'
import Register from '../pages/register/register'
import Center from '../pages/center/center'
import Storeup from '../pages/storeup/list'
import payList from '../pages/pay'

import yonghuList from '../pages/yonghu/list'
import yonghuDetail from '../pages/yonghu/detail'
import yonghuAdd from '../pages/yonghu/add'
import weixiushifuList from '../pages/weixiushifu/list'
import weixiushifuDetail from '../pages/weixiushifu/detail'
import weixiushifuAdd from '../pages/weixiushifu/add'
import changyongdizhiList from '../pages/changyongdizhi/list'
import changyongdizhiDetail from '../pages/changyongdizhi/detail'
import changyongdizhiAdd from '../pages/changyongdizhi/add'
import weixiuleixingList from '../pages/weixiuleixing/list'
import weixiuleixingDetail from '../pages/weixiuleixing/detail'
import weixiuleixingAdd from '../pages/weixiuleixing/add'
import weixiuxiangmuList from '../pages/weixiuxiangmu/list'
import weixiuxiangmuDetail from '../pages/weixiuxiangmu/detail'
import weixiuxiangmuAdd from '../pages/weixiuxiangmu/add'
import weixiudingdanList from '../pages/weixiudingdan/list'
import weixiudingdanDetail from '../pages/weixiudingdan/detail'
import weixiudingdanAdd from '../pages/weixiudingdan/add'
import weixiufenpeiList from '../pages/weixiufenpei/list'
import weixiufenpeiDetail from '../pages/weixiufenpei/detail'
import weixiufenpeiAdd from '../pages/weixiufenpei/add'
import weixiujiedanList from '../pages/weixiujiedan/list'
import weixiujiedanDetail from '../pages/weixiujiedan/detail'
import weixiujiedanAdd from '../pages/weixiujiedan/add'
import fuwujinduList from '../pages/fuwujindu/list'
import fuwujinduDetail from '../pages/fuwujindu/detail'
import fuwujinduAdd from '../pages/fuwujindu/add'
import fuwuzhixingList from '../pages/fuwuzhixing/list'
import fuwuzhixingDetail from '../pages/fuwuzhixing/detail'
import fuwuzhixingAdd from '../pages/fuwuzhixing/add'
import weixiufeiyongList from '../pages/weixiufeiyong/list'
import weixiufeiyongDetail from '../pages/weixiufeiyong/detail'
import weixiufeiyongAdd from '../pages/weixiufeiyong/add'
import tixianshenqingList from '../pages/tixianshenqing/list'
import tixianshenqingDetail from '../pages/tixianshenqing/detail'
import tixianshenqingAdd from '../pages/tixianshenqing/add'
import pingjiafankuiList from '../pages/pingjiafankui/list'
import pingjiafankuiDetail from '../pages/pingjiafankui/detail'
import pingjiafankuiAdd from '../pages/pingjiafankui/add'
import quxiaodingdanList from '../pages/quxiaodingdan/list'
import quxiaodingdanDetail from '../pages/quxiaodingdan/detail'
import quxiaodingdanAdd from '../pages/quxiaodingdan/add'
import weixiuxiaozhishiList from '../pages/weixiuxiaozhishi/list'
import weixiuxiaozhishiDetail from '../pages/weixiuxiaozhishi/detail'
import weixiuxiaozhishiAdd from '../pages/weixiuxiaozhishi/add'
import guzhangleixingList from '../pages/guzhangleixing/list'
import guzhangleixingDetail from '../pages/guzhangleixing/detail'
import guzhangleixingAdd from '../pages/guzhangleixing/add'
import News from '../pages/news/news-list'
import NewsDetail from '../pages/news/news-detail'
import chatmessageList from '../pages/chatmessage/list'
import chatmessageDetail from '../pages/chatmessage/detail'
import chatmessageAdd from '../pages/chatmessage/add'
import friendList from '../pages/friend/list'
import friendDetail from '../pages/friend/detail'
import friendAdd from '../pages/friend/add'
import discussweixiuxiangmuList from '../pages/discussweixiuxiangmu/list'
import discussweixiuxiangmuDetail from '../pages/discussweixiuxiangmu/detail'
import discussweixiuxiangmuAdd from '../pages/discussweixiuxiangmu/add'

const originalPush = VueRouter.prototype.push
VueRouter.prototype.push = function push(location) {
	return originalPush.call(this, location).catch(err => err)
}

//配置路由
export default new VueRouter({
	routes:[
		{
      path: '/',
      redirect: '/index/home'
    },
		{
			path: '/index',
			component: Index,
			children:[
				{
					path: 'home',
					component: Home
				},
				{
					path: 'center',
					component: Center,
				},
				{
					path: 'pay',
					component: payList,
				},
				{
					path: 'storeup',
					component: Storeup
				},
				{
					path: 'yonghu',
					component: yonghuList
				},
				{
					path: 'yonghuDetail',
					component: yonghuDetail
				},
				{
					path: 'yonghuAdd',
					component: yonghuAdd
				},
				{
					path: 'weixiushifu',
					component: weixiushifuList
				},
				{
					path: 'weixiushifuDetail',
					component: weixiushifuDetail
				},
				{
					path: 'weixiushifuAdd',
					component: weixiushifuAdd
				},
				{
					path: 'changyongdizhi',
					component: changyongdizhiList
				},
				{
					path: 'changyongdizhiDetail',
					component: changyongdizhiDetail
				},
				{
					path: 'changyongdizhiAdd',
					component: changyongdizhiAdd
				},
				{
					path: 'weixiuleixing',
					component: weixiuleixingList
				},
				{
					path: 'weixiuleixingDetail',
					component: weixiuleixingDetail
				},
				{
					path: 'weixiuleixingAdd',
					component: weixiuleixingAdd
				},
				{
					path: 'weixiuxiangmu',
					component: weixiuxiangmuList
				},
				{
					path: 'weixiuxiangmuDetail',
					component: weixiuxiangmuDetail
				},
				{
					path: 'weixiuxiangmuAdd',
					component: weixiuxiangmuAdd
				},
				{
					path: 'weixiudingdan',
					component: weixiudingdanList
				},
				{
					path: 'weixiudingdanDetail',
					component: weixiudingdanDetail
				},
				{
					path: 'weixiudingdanAdd',
					component: weixiudingdanAdd
				},
				{
					path: 'weixiufenpei',
					component: weixiufenpeiList
				},
				{
					path: 'weixiufenpeiDetail',
					component: weixiufenpeiDetail
				},
				{
					path: 'weixiufenpeiAdd',
					component: weixiufenpeiAdd
				},
				{
					path: 'weixiujiedan',
					component: weixiujiedanList
				},
				{
					path: 'weixiujiedanDetail',
					component: weixiujiedanDetail
				},
				{
					path: 'weixiujiedanAdd',
					component: weixiujiedanAdd
				},
				{
					path: 'fuwujindu',
					component: fuwujinduList
				},
				{
					path: 'fuwujinduDetail',
					component: fuwujinduDetail
				},
				{
					path: 'fuwujinduAdd',
					component: fuwujinduAdd
				},
				{
					path: 'fuwuzhixing',
					component: fuwuzhixingList
				},
				{
					path: 'fuwuzhixingDetail',
					component: fuwuzhixingDetail
				},
				{
					path: 'fuwuzhixingAdd',
					component: fuwuzhixingAdd
				},
				{
					path: 'weixiufeiyong',
					component: weixiufeiyongList
				},
				{
					path: 'weixiufeiyongDetail',
					component: weixiufeiyongDetail
				},
				{
					path: 'weixiufeiyongAdd',
					component: weixiufeiyongAdd
				},
				{
					path: 'tixianshenqing',
					component: tixianshenqingList
				},
				{
					path: 'tixianshenqingDetail',
					component: tixianshenqingDetail
				},
				{
					path: 'tixianshenqingAdd',
					component: tixianshenqingAdd
				},
				{
					path: 'pingjiafankui',
					component: pingjiafankuiList
				},
				{
					path: 'pingjiafankuiDetail',
					component: pingjiafankuiDetail
				},
				{
					path: 'pingjiafankuiAdd',
					component: pingjiafankuiAdd
				},
				{
					path: 'quxiaodingdan',
					component: quxiaodingdanList
				},
				{
					path: 'quxiaodingdanDetail',
					component: quxiaodingdanDetail
				},
				{
					path: 'quxiaodingdanAdd',
					component: quxiaodingdanAdd
				},
				{
					path: 'weixiuxiaozhishi',
					component: weixiuxiaozhishiList
				},
				{
					path: 'weixiuxiaozhishiDetail',
					component: weixiuxiaozhishiDetail
				},
				{
					path: 'weixiuxiaozhishiAdd',
					component: weixiuxiaozhishiAdd
				},
				{
					path: 'guzhangleixing',
					component: guzhangleixingList
				},
				{
					path: 'guzhangleixingDetail',
					component: guzhangleixingDetail
				},
				{
					path: 'guzhangleixingAdd',
					component: guzhangleixingAdd
				},
				{
					path: 'news',
					component: News
				},
				{
					path: 'newsDetail',
					component: NewsDetail
				},
				{
					path: 'chatmessage',
					component: chatmessageList
				},
				{
					path: 'chatmessageDetail',
					component: chatmessageDetail
				},
				{
					path: 'chatmessageAdd',
					component: chatmessageAdd
				},
				{
					path: 'friend',
					component: friendList
				},
				{
					path: 'friendDetail',
					component: friendDetail
				},
				{
					path: 'friendAdd',
					component: friendAdd
				},
				{
					path: 'discussweixiuxiangmu',
					component: discussweixiuxiangmuList
				},
				{
					path: 'discussweixiuxiangmuDetail',
					component: discussweixiuxiangmuDetail
				},
				{
					path: 'discussweixiuxiangmuAdd',
					component: discussweixiuxiangmuAdd
				},
			]
		},
		{
			path: '/login',
			component: Login
		},
		{
			path: '/register',
			component: Register
		},
	]
})
