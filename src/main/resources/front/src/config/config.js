export default {
	baseUrl: 'http://localhost:8080/onsiterepair/',
	name: '/onsiterepair',
	indexNav: [
		// weixiuxiangmu
		{
			name: '维修项目',
			url: '/index/weixiuxiangmu',
		},
		// weixiuxiaozhishi
		{
			name: '维修小知识',
			url: '/index/weixiuxiaozhishi',
		},
		// news
		{
			name: '公告信息',
			url: '/index/news',
		},
		// {
		// 	name: '公告信息',
		// 	url: '/index/news'
		// },
	],
	cateList: [
		{
			name: '维修项目',
			refTable: 'weixiuleixing',
			refColumn: 'weixiuleixing',
		},
		{
			name: '维修小知识',
			refTable: 'guzhangleixing',
			refColumn: 'guzhangleixing',
		},
	],
	payList: [
	],
}
