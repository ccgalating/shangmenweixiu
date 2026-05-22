	import Vue from 'vue';
//配置路由
	import VueRouter from 'vue-router'
	Vue.use(VueRouter);
//1.创建组件
	import Index from '@/views/index'
	import Home from '@/views/home'
	import Login from '@/views/login'
	import NotFound from '@/views/404'
	import UpdatePassword from '@/views/update-password'
	import pay from '@/views/pay'
	import register from '@/views/register'
	import center from '@/views/center'
	import yonghu from '@/views/modules/yonghu/list'
	import weixiushifu from '@/views/modules/weixiushifu/list'
	import changyongdizhi from '@/views/modules/changyongdizhi/list'
	import weixiuleixing from '@/views/modules/weixiuleixing/list'
	import weixiuxiangmu from '@/views/modules/weixiuxiangmu/list'
	import weixiudingdan from '@/views/modules/weixiudingdan/list'
	import weixiufenpei from '@/views/modules/weixiufenpei/list'
	import weixiujiedan from '@/views/modules/weixiujiedan/list'
	import fuwujindu from '@/views/modules/fuwujindu/list'
	import fuwuzhixing from '@/views/modules/fuwuzhixing/list'
	import weixiufeiyong from '@/views/modules/weixiufeiyong/list'
	import tixianshenqing from '@/views/modules/tixianshenqing/list'
	import pingjiafankui from '@/views/modules/pingjiafankui/list'
	import quxiaodingdan from '@/views/modules/quxiaodingdan/list'
	import weixiuxiaozhishi from '@/views/modules/weixiuxiaozhishi/list'
	import guzhangleixing from '@/views/modules/guzhangleixing/list'
	import news from '@/views/modules/news/list'
	import chatmessage from '@/views/modules/chatmessage/list'
	import friend from '@/views/modules/friend/list'
	import syslog from '@/views/modules/syslog/list'
	import users from '@/views/modules/users/list'
	import discussweixiuxiangmu from '@/views/modules/discussweixiuxiangmu/list'
import config from '@/views/modules/config/list'

//2.配置路由   注意：名字
export const routes = [{
	path: '/',
	name: '系统首页',
	component: Index,
	children: [{
		// 这里不设置值，是把main作为默认页面
		path: '/',
		name: '系统首页',
		component: Home,
		meta: {icon:'', title:'center', affix: true}
	}, {
		path: '/updatePassword',
		name: '修改密码',
		component: UpdatePassword,
		meta: {icon:'', title:'updatePassword'}
	}, {
		path: '/pay',
		name: '支付',
		component: pay,
		meta: {icon:'', title:'pay'}
	}, {
		path: '/center',
		name: '个人信息',
		component: center,
		meta: {icon:'', title:'center'}
	}
	,{
		path: '/yonghu',
		name: '用户',
		component: yonghu
	}
	,{
		path: '/weixiushifu',
		name: '维修师傅',
		component: weixiushifu
	}
	,{
		path: '/changyongdizhi',
		name: '常用地址',
		component: changyongdizhi
	}
	,{
		path: '/weixiuleixing',
		name: '维修类型',
		component: weixiuleixing
	}
	,{
		path: '/weixiuxiangmu',
		name: '维修项目',
		component: weixiuxiangmu
	}
	,{
		path: '/weixiudingdan',
		name: '维修订单',
		component: weixiudingdan
	}
	,{
		path: '/weixiufenpei',
		name: '维修分配',
		component: weixiufenpei
	}
	,{
		path: '/weixiujiedan',
		name: '维修接单',
		component: weixiujiedan
	}
	,{
		path: '/fuwujindu',
		name: '服务进度',
		component: fuwujindu
	}
	,{
		path: '/fuwujindustat',
		name: '服务进度统计',
		component: fuwujindu
	}
	,{
		path: '/fuwuzhixing',
		name: '服务执行',
		component: fuwuzhixing
	}
	,{
		path: '/weixiufeiyong',
		name: '维修费用',
		component: weixiufeiyong
	}
	,{
		path: '/tixianshenqing',
		name: '提现申请',
		component: tixianshenqing
	}
	,{
		path: '/pingjiafankui',
		name: '评价反馈',
		component: pingjiafankui
	}
	,{
		path: '/quxiaodingdan',
		name: '取消订单',
		component: quxiaodingdan
	}
	,{
		path: '/weixiuxiaozhishi',
		name: '维修小知识',
		component: weixiuxiaozhishi
	}
	,{
		path: '/guzhangleixing',
		name: '故障类型',
		component: guzhangleixing
	}
	,{
		path: '/news',
		name: '公告信息',
		component: news
	}
	,{
		path: '/chatmessage',
		name: '消息表',
		component: chatmessage
	}
	,{
		path: '/friend',
		name: '好友表',
		component: friend
	}
	,{
		path: '/syslog',
		name: '系统日志',
		component: syslog
	}
	,{
		path: '/users',
		name: '管理员',
		component: users
	}
	,{
		path: '/discussweixiuxiangmu',
		name: '维修项目评论',
		component: discussweixiuxiangmu
	}
	,{
		path: '/config/:type',
		name: '配置管理',
		component: config
	}
	]
	},
	{
		path: '/login',
		name: 'login',
		component: Login,
		meta: {icon:'', title:'login'}
	},
	{
		path: '/register',
		name: 'register',
		component: register,
		meta: {icon:'', title:'register'}
	},
	{
		path: '*',
		component: NotFound
	}
]
//3.实例化VueRouter  注意：名字
const router = new VueRouter({
	mode: 'hash',
	/*hash模式改为history*/
	routes // （缩写）相当于 routes: routes
})
const originalPush = VueRouter.prototype.push
//修改原型对象中的push方法
VueRouter.prototype.push = function push(location) {
	return originalPush.call(this, location).catch(err => err)
}
export default router;
