<template>
	<div class="home-preview">




		<!-- 新闻资讯 -->
		<div id="animate_newsnews" class="news animate__animated">
			<div class="news_title_box">
				<span class="news_title">公告信息</span>
				<span class="news_subhead">{{'news'.toUpperCase()}}</span>
			</div>
			<div class="list list28 index-pv1">
				<div class="news-body-left">
					<div class="list-item" v-for="(item,index) in newsList" :key="index" v-if="index>0&&index<=Number(4)" @click="toDetail('newsDetail', item)">
						<div class="time-item">
							<div class="day">{{item.addtime.split(' ')[0].split('-')[2]}}</div>
							<div class="month">{{item.addtime.split(' ')[0].split('-')[0]}}-{{item.addtime.split(' ')[0].split('-')[1]}}</div>
						</div>
						<div class="infoBox">
							<div class="desc">{{item.introduction}}</div>
							<div class="publisher_item">
								<span class="icon iconfont icon-geren16"></span>
								<span class="label">发布人：</span>
								<span class="text">{{item.name}}</span>
							</div>
						</div>
					</div>
				</div>
				<div class="news-body-right">
					<div class="news-hot-div" @click="toDetail('newsDetail', newsList[0])" v-if="newsList.length">
						<div class="news-hot-left">
							<div class="name">{{newsList[0].title}}</div>
							<div class="time-item">{{newsList[0].addtime.split(' ')[0]}}</div>
							<div class="desc">{{newsList[0].introduction}}</div>
							<div class="publisher_item">
								<span class="icon iconfont icon-geren16"></span>
								<span class="label">发布人：</span>
								<span class="text">{{newsList[0].name}}</span>
							</div>
						</div>
						<div class="news-hot-right">
							<img :src="baseUrl + (newsList[0].picture?newsList[0].picture.split(',')[0]:'')">
						</div>
					</div>
					<div class="list-body">
						<div class="list-item" v-for="(item,index) in newsList" :key="index" v-if="index>Number(4)" @click="toDetail('newsDetail', item)">
							<div class="time-item">
								<div class="day">{{item.addtime.split(' ')[0].split('-')[2]}}</div>
								<div class="month">{{item.addtime.split(' ')[0].split('-')[0]}}-{{item.addtime.split(' ')[0].split('-')[1]}}</div>
							</div>
							<div class="infoBox">
								<div class="desc">{{item.introduction}}</div>
								<div class="publisher_item">
									<span class="icon iconfont icon-geren16"></span>
									<span class="label">发布人：</span>
									<span class="text">{{item.name}}</span>
								</div>
							</div>
						</div>
					</div>
				</div>
			</div>
			<div class="moreBtn" @click="moreBtn('news')">
				<span class="text">查看更多</span>
				<i class="icon iconfont icon-jiantou25"></i>
			</div>
		</div>
		<!-- 新闻资讯 -->
		<!-- 特价商品 -->
		<div id="animate_listweixiuxiangmu" class="lists animate__animated">
			<div class="list_title_box">
				<span class="list_title">维修项目展示</span>
				<span class="list_subhead">{{'weixiuxiangmu'.toUpperCase()}} SHOW</span>
			</div>
			<div class="list list18 index-pv1">
				<div class="tab_view">
					<div class="tab" :class="listIndex18weixiuxiangmu == 0 ? 'tabActive' : ''" @click="listIndexClick18(0, 'weixiuxiangmu')">
						全部
					</div>
					<template v-for="(item,index) in listList18weixiuxiangmu">
						<div v-if="index < 6" class="tab" :class="listIndex18weixiuxiangmu == index + 1 ? 'tabActive' : ''" @click="listIndexClick18(index + 1, 'weixiuxiangmu')">
							{{item[listColumn18weixiuxiangmu]}}
						</div>
					</template>
				</div>
				<div class="list-body" v-if="weixiuxiangmuList.length">
					<div class="list-body-left">
						<div class="list-item1" @click="toDetail('weixiuxiangmuDetail', weixiuxiangmuList[0])">
							<div class="infoBox">
								<div class="name">{{weixiuxiangmuList[0].weixiuxiangmu}}</div>
								<div class="name">{{weixiuxiangmuList[0].weixiuleixing}}</div>
								<div class="name">参考价格:{{weixiuxiangmuList[0].cankaojiage}}</div>
								<div class="time_item">
									<span class="icon iconfont icon-shijian21"></span>
									<span class="label">发布时间：</span>
									<span class="text">{{weixiuxiangmuList[0].addtime.split(' ')[0]}}</span>
								</div>
								<div class="like_item">
									<span class="icon iconfont icon-zan10"></span>
									<span class="label">点赞数：</span>
									<span class="text">{{weixiuxiangmuList[0].thumbsupnum}}</span>
								</div>
								<div class="collect_item">
									<span class="icon iconfont icon-shoucang10"></span>
									<span class="label">收藏量：</span>
									<span class="text">{{weixiuxiangmuList[0].storeupnum}}</span>
								</div>
							</div>
							<div class="img">
								<img v-if="preHttp(weixiuxiangmuList[0].xiangmutupian)" :src="weixiuxiangmuList[0].xiangmutupian.split(',')[0]" alt="" />
								<img v-else :src="baseUrl + (weixiuxiangmuList[0].xiangmutupian?weixiuxiangmuList[0].xiangmutupian.split(',')[0]:'')" alt="" />
							</div>
						</div>
						<div class="list-item2" @click="toDetail('weixiuxiangmuDetail', weixiuxiangmuList[1])">
							<div class="img">
								<img v-if="preHttp(weixiuxiangmuList[1].xiangmutupian)" :src="weixiuxiangmuList[1].xiangmutupian.split(',')[0]" alt="" />
								<img v-else :src="baseUrl + (weixiuxiangmuList[1].xiangmutupian?weixiuxiangmuList[1].xiangmutupian.split(',')[0]:'')" alt="" />
							</div>
							<div class="infoBox">
								<div class="name">{{weixiuxiangmuList[1].weixiuxiangmu}}</div>
								<div class="name">{{weixiuxiangmuList[1].weixiuleixing}}</div>
								<div class="name">参考价格:{{weixiuxiangmuList[1].cankaojiage}}</div>
								<div class="time_item">
									<span class="icon iconfont icon-shijian21"></span>
									<span class="label">发布时间：</span>
									<span class="text">{{weixiuxiangmuList[1].addtime.split(' ')[0]}}</span>
								</div>
								<div class="like_item">
									<span class="icon iconfont icon-zan10"></span>
									<span class="label">点赞数：</span>
									<span class="text">{{weixiuxiangmuList[1].thumbsupnum}}</span>
								</div>
								<div class="collect_item">
									<span class="icon iconfont icon-shoucang10"></span>
									<span class="label">收藏量：</span>
									<span class="text">{{weixiuxiangmuList[1].storeupnum}}</span>
								</div>
							</div>
						</div>
					</div>
					<div class="list-body-right">
						<div class="swiper-container listSwiper18 list-list-18weixiuxiangmu">
							<div class="swiper-wrapper">
								<div class="swiper-slide" v-for="(item,index) in weixiuxiangmuList" :key="index" v-if="index>2">
									<div class="list-item" @click="toDetail('weixiuxiangmuDetail', item)">
										<div class="img">
											<img v-if="preHttp(item.xiangmutupian)" :src="item.xiangmutupian.split(',')[0]" alt="" />
											<img v-else :src="baseUrl + (item.xiangmutupian?item.xiangmutupian.split(',')[0]:'')" alt="" />
										</div>
										<div class="infoBox">
											<div class="name">{{item.weixiuxiangmu}}</div>
											<div class="name">{{item.weixiuleixing}}</div>
											<div class="name">参考价格:{{item.cankaojiage}}</div>
											<div class="time_item">
												<span class="icon iconfont icon-shijian21"></span>
												<span class="label">发布时间：</span>
												<span class="text">{{item.addtime.split(' ')[0]}}</span>
											</div>
											<div class="like_item">
												<span class="icon iconfont icon-zan10"></span>
												<span class="label">点赞数：</span>
												<span class="text">{{item.thumbsupnum}}</span>
											</div>
											<div class="collect_item">
												<span class="icon iconfont icon-shoucang10"></span>
												<span class="label">收藏量：</span>
												<span class="text">{{item.storeupnum}}</span>
											</div>
										</div>
									</div>
								</div>
							</div>
							<div class="swiper-button-prev"></div>
							<div class="swiper-button-next"></div>
							<div class="swiper-pagination"></div>
						</div>
					</div>
				</div>
			</div>
			<div class="moreBtn" @click="moreBtn('weixiuxiangmu')">
				<span class="text">查看更多</span>
				<i class="icon iconfont icon-jiantou25"></i>
			</div>
	

		</div>
		<!-- 特价商品 -->
	</div>
</template>

<script>
import 'animate.css'
import Swiper from "swiper";

	export default {
		//数据集合
		data() {
			return {
				baseUrl: '',
				newsList: [],

				weixiuxiangmuList: [],



				listListSwiper18weixiuxiangmu: null,
				listIndex18weixiuxiangmu: 0,
				listList18weixiuxiangmu: [],
				listColumn18weixiuxiangmu: '',

			}
		},
		created() {
			this.baseUrl = this.$config.baseUrl;
			this.getNewsList();
			this.getList();
			this.weixiuxiangmuListCate()
		},
		mounted() {
			window.addEventListener('scroll', this.handleScroll)
			setTimeout(()=>{
				this.handleScroll()
			},100)
			
			this.swiperChanges()
		},
		beforeDestroy() {
			window.removeEventListener('scroll', this.handleScroll)
		},
		computed: {
			username() {
				return localStorage.getItem('username')
			}
		},
		//方法集合
		methods: {
			swiperChanges() {
				if (this['listListSwiper18weixiuxiangmu']) this['listListSwiper18weixiuxiangmu'].destroy()
				setTimeout(()=>{
					this['listListSwiper18weixiuxiangmu'] = new Swiper(".list-list-18weixiuxiangmu", {"navigation":{"nextEl":".xz_ul .swiper-button-next","prevEl":".xz_ul .swiper-button-prev"},"loop":true,"resistanceRatio":0,"loopedSlides":7,"breakpoints":{"1299":{"spaceBetween":20},"1599":{"spaceBetween":30},"1023":{"spaceBetween":15}},"centeredSlides":true,"preventClicks":true,"slidesPerView":"auto","speed":5000,"autoplay":false,"spaceBetween":51})
				},750)
			},

			weixiuxiangmuListCate(){
				this.$http.get('weixiuleixing/list',{
					params: {
						limit: Number(6)
					}
				}).then(res => {
					if (res.data.code == 0) {
						this.listList18weixiuxiangmu = res.data.data.list
					}
				});
				this.listColumn18weixiuxiangmu = 'weixiuleixing'
			},
			listIndexClick18(index, name) {
				this['listIndex18' + name] = index[this['listColumn18' + name]]
				this.getList()
			},

			handleScroll() {
				let arr = [
					{id:'about',css:'animate__'},
					{id:'system',css:'animate__'},
					{id:'animate_listweixiuxiangmu',css:'animate__'},
					{id:'animate_newsnews',css:'animate__'},
				]
			
				for (let i in arr) {
					let doc = document.getElementById(arr[i].id)
					if (doc) {
						let top = doc.offsetTop
						let win_top = window.innerHeight + window.pageYOffset
						// console.log(top,win_top)
						if (win_top > top && doc.classList.value.indexOf(arr[i].css) < 0) {
							// console.log(doc)
							doc.classList.add(arr[i].css)
						}
					}
				}
			},
			preHttp(str) {
				return str && str.substr(0,4)=='http';
			},
			preHttp2(str) {
				return str && str.split(',w').length>1;
			},
			getNewsList() {
				let data = {
					page: 1,
					limit: 5,
					sort: 'addtime',
					order: 'desc'
				}
				this.$http.get('news/list', {params: data}).then(res => {
					if (res.data.code == 0) {
						this.newsList = res.data.data.list;
					
					}
				});
			},
			getList() {
				let autoSortUrl = "";
				let data = {}
			
				data = {
					page: 1,
					limit: 4,
				}

				if(this.listIndex18weixiuxiangmu != 0){
					data.weixiuleixing = this.listList18weixiuxiangmu[this.listIndex18weixiuxiangmu - 1].weixiuleixing
				}
				this.$http.get('weixiuxiangmu/list', {params: data}).then(res => {
					if (res.data.code == 0) {
						this.weixiuxiangmuList = res.data.data.list;
					}
				});
			},
			toDetail(path, item) {
				this.$router.push({path: '/index/' + path, query: {id: item.id, storeupType: 1}});
			},
			moreBtn(path) {
				this.$router.push({path: '/index/' + path});
			}
		}
	}
</script>

<style rel="stylesheet/scss" lang="scss" scoped>
	.home-preview {
		padding: 0;
		margin: 0 auto;
		overflow: hidden;
		display: flex;
		width: 100%;
		justify-content: space-between;
		flex-wrap: wrap;
		.news {
			padding: 0px 10% 40px;
			margin: 0 auto;
			background: none;
			width: 100%;
			position: relative;
			order: 10;
			.news_title_box {
				padding: 0;
				margin: 20px auto;
				background: none;
				display: flex;
				width: 100%;
				justify-content: center;
				flex-wrap: wrap;
				height: auto;
				.news_title {
					padding: 0;
					color: #000000;
					background: url(http://codegen.caihongy.cn/20251216/01df11827f544c1cb3e1d2e19e43b803.png) no-repeat right center ;
					font-weight: 600;
					display: block;
					letter-spacing: 10px;
					width: auto;
					font-size: 30px;
					line-height: 94px;
					text-align: center;
					height: 94px;
				}
				.news_subhead {
					margin: 0;
					color: #CBCBCB;
					font-weight: 500;
					display: none;
					width: 100%;
					font-size: 20px;
					line-height: 2;
					text-align: center;
				}
			}
			.index-pv1 .animation-box:hover {
				transform: rotate(0deg) scale(1) skew(0deg, 0deg) translate3d(0px, -4px, 0px);
				-webkit-perspective: 1000px;
				perspective: 1000px;
				transition: 0.3s;
				z-index: 1;
			}
			.index-pv1 .animation-box img:hover {
				transform: rotate(0deg) scale(1) skew(0deg, 0deg) translate3d(0px, 0px, 0px);
				-webkit-perspective: 1000px;
				perspective: 1000px;
				transition: 0.3s;
			}
			.list28 {
				padding: 0px;
				margin: 40px auto 0;
				overflow: hidden;
				background: none;
				width: 100%;
				clear: both;
				.news-body-left {
					border: 0px solid #CDCDCD;
					padding: 0;
					width: 49%;
					border-width: 0 0px 0 0;
					float: left;
					.list-item {
						box-shadow: 0px 10px 30px 1px rgba(0,0,0,0.16);
						margin: 0 0 23px;
						overflow: hidden;
						background: #fff;
						display: flex;
						align-items: flex-start;
						.time-item {
							background: #f6f6f6;
							width: 120px;
							text-align: center;
							height: 100px;
							.day {
								margin: 10px 0 0;
								color: rgb(64, 158, 255);
								font-size: 48px;
								line-height: normal;
							}
							.month {
								color: #515151;
								display: block;
							}
						}
						.infoBox {
							padding: 5px 0 0 10px;
							color: #666;
							display: flex;
							width: calc(100% - 120px);
							font-size: 14px;
							flex-wrap: wrap;
							.desc {
								padding: 0 5px;
								margin: 0 0 5px;
								overflow: hidden;
								color: #666;
								display: -webkit-box;
								width: 100%;
								font-size: 15px;
								line-height: 30px;
								text-overflow: ellipsis;
								-webkit-box-orient: vertical;
								-webkit-line-clamp: 2;
							}
							.publisher_item {
								padding: 0 10px 0 0;
								.iconfont {
									margin: 0 2px 0 0;
									line-height: 1.5;
								}
								.label {
									line-height: 1.5;
								}
								.text {
									line-height: 1.5;
								}
							}
							.like_item {
								padding: 0 10px 0 0;
								.iconfont {
									margin: 0 2px 0 0;
									line-height: 1.5;
								}
								.label {
									line-height: 1.5;
								}
								.text {
									line-height: 1.5;
								}
							}
							.collect_item {
								padding: 0 10px 0 0;
								.iconfont {
									margin: 0 2px 0 0;
									line-height: 1.5;
								}
								.label {
									line-height: 1.5;
								}
								.text {
									line-height: 1.5;
								}
							}
							.view_item {
								padding: 0 10px 0 0;
								.iconfont {
									margin: 0 2px 0 0;
									line-height: 1.5;
								}
								.label {
									line-height: 1.5;
								}
								.text {
									line-height: 1.5;
								}
							}
						}
					}
					.list-item:hover {
						cursor: pointer;
						background: #EBEBEB;
						.time-item {
							background: #058747;
							.day {
								color: #fff;
							}
							.month {
								color: #fff;
							}
						}
						.infoBox {
							.desc {
								color: #000;
							}
							.publisher_item {
								.iconfont {
									color: #000;
								}
								.label {
									color: #000;
								}
								.text {
									color: #000;
								}
							}
							.like_item {
								.iconfont {
									color: #000;
								}
								.label {
									color: #000;
								}
								.text {
									color: #000;
								}
							}
							.collect_item {
								.iconfont {
									color: #000;
								}
								.label {
									color: #000;
								}
								.text {
									color: #000;
								}
							}
							.view_item {
								.iconfont {
									color: #000;
								}
								.label {
									color: #000;
								}
								.text {
									color: #000;
								}
							}
						}
					}
				}
				.news-body-right {
					width: 49%;
					float: right;
					.news-hot-div {
						cursor: pointer;
						padding: 10px;
						margin: 0 0 24px;
						overflow: hidden;
						background: #fff;
						display: flex;
						flex-wrap: wrap;
						.news-hot-left {
							display: flex;
							width: 100%;
							flex-wrap: wrap;
							order: 2;
							.name {
								margin: 0;
								overflow: hidden;
								font-weight: bold;
								display: -webkit-box;
								font-size: 16px;
								text-overflow: ellipsis;
								-webkit-box-orient: vertical;
								-webkit-line-clamp: 2;
							}
							.time-item {
								margin: 10px 0 10px auto;
								color: #999;
								font-size: 16px;
								line-height: 1.5;
							}
							.desc {
								margin: 0 0 20px;
								overflow: hidden;
								color: #666;
								display: -webkit-box;
								font-size: 16px;
								line-height: 1.5;
								text-o-overflow: ellipsis;
								-webkit-box-orient: vertical;
								-webkit-line-clamp: 2;
							}
							.publisher_item {
								padding: 0 10px 0 0;
								.iconfont {
									margin: 0 2px 0 0;
									color: #666;
									font-size: 12px;
									line-height: 1.5;
								}
								.label {
									color: #666;
									font-size: 12px;
									line-height: 1.5;
								}
								.text {
									color: #666;
									font-size: 12px;
									line-height: 1.5;
								}
							}
							.like_item {
								padding: 0 10px 0 0;
								.iconfont {
									margin: 0 2px 0 0;
									color: #666;
									font-size: 12px;
									line-height: 1.5;
								}
								.label {
									color: #666;
									font-size: 12px;
									line-height: 1.5;
								}
								.text {
									color: #666;
									font-size: 12px;
									line-height: 1.5;
								}
							}
							.collect_item {
								padding: 0 10px 0 0;
								.iconfont {
									margin: 0 2px 0 0;
									color: #666;
									font-size: 12px;
									line-height: 1.5;
								}
								.label {
									color: #666;
									font-size: 12px;
									line-height: 1.5;
								}
								.text {
									color: #666;
									font-size: 12px;
									line-height: 1.5;
								}
							}
							.view_item {
								padding: 0 10px 0 0;
								.iconfont {
									margin: 0 2px 0 0;
									color: #666;
									font-size: 12px;
									line-height: 1.5;
								}
								.label {
									color: #666;
									font-size: 12px;
									line-height: 1.5;
								}
								.text {
									color: #666;
									font-size: 12px;
									line-height: 1.5;
								}
							}
						}
						.news-hot-right {
							margin: 0 0 20px 0;
							overflow: hidden;
							width: 100%;
							height: auto;
							order: 1;
							img {
								object-fit: cover;
								width: 100%;
								transition: all 0.6s;
								height: 200px;
							}
						}
					}
					.news-hot-div:hover {
						margin: 0 0 24px;
						.news-hot-left {
							.name {
								color: #058747;
							}
							.time-item {
								color: #666;
							}
							.desc {
								color: #000;
							}
							.publisher_item {
								.iconfont {
									color: #000;
								}
								.label {
									color: #000;
								}
								.text {
									color: #000;
								}
							}
							.like_item {
								.iconfont {
									color: #000;
								}
								.label {
									color: #000;
								}
								.text {
									color: #000;
								}
							}
							.collect_item {
								.iconfont {
									color: #000;
								}
								.label {
									color: #000;
								}
								.text {
									color: #000;
								}
							}
							.view_item {
								.iconfont {
									color: #000;
								}
								.label {
									color: #000;
								}
								.text {
									color: #000;
								}
							}
						}
						.news-hot-right {
							img {
								transform: scale(1.05);
							}
						}
					}
					.list-body {
						width: 100%;
						.list-item {
							margin: 0 0 24px;
							overflow: hidden;
							background: #fff;
							display: flex;
							align-items: flex-start;
							.time-item {
								background: #f6f6f6;
								width: 120px;
								text-align: center;
								height: 100px;
								.day {
									margin: 10px 0 0;
									color: rgb(64, 158, 255);
									font-size: 48px;
									line-height: normal;
								}
								.month {
									color: #515151;
									display: block;
								}
							}
							.infoBox {
								padding: 5px 0 0 10px;
								color: #666;
								display: flex;
								width: calc(100% - 120px);
								font-size: 14px;
								flex-wrap: wrap;
								.desc {
									padding: 0 5px;
									margin: 0 0 4px;
									overflow: hidden;
									color: #666;
									display: -webkit-box;
									width: 100%;
									font-size: 15px;
									line-height: 30px;
									text-overflow: ellipsis;
									-webkit-box-orient: vertical;
									-webkit-line-clamp: 2;
								}
								.publisher_item {
									padding: 0 10px 0 0;
									.iconfont {
										margin: 0 2px 0 0;
										line-height: 1.5;
									}
									.label {
										line-height: 1.5;
									}
									.text {
										line-height: 1.5;
									}
								}
								.like_item {
									padding: 0 10px 0 0;
									.iconfont {
										margin: 0 2px 0 0;
										line-height: 1.5;
									}
									.label {
										line-height: 1.5;
									}
									.text {
										line-height: 1.5;
									}
								}
								.collect_item {
									padding: 0 10px 0 0;
									.iconfont {
										margin: 0 2px 0 0;
										line-height: 1.5;
									}
									.label {
										line-height: 1.5;
									}
									.text {
										line-height: 1.5;
									}
								}
								.view_item {
									padding: 0 10px 0 0;
									.iconfont {
										margin: 0 2px 0 0;
										line-height: 1.5;
									}
									.label {
										line-height: 1.5;
									}
									.text {
										line-height: 1.5;
									}
								}
							}
						}
						.list-item:hover {
							cursor: pointer;
							background: #EBEBEB;
							.time-item {
								background: rgb(64, 158, 255);
								.day {
									color: #fff;
								}
								.month {
									color: #fff;
								}
							}
							.infoBox {
								.desc {
									color: #000;
								}
								.publisher_item {
									.iconfont {
										color: #000;
									}
									.label {
										color: #000;
									}
									.text {
										color: #000;
									}
								}
								.like_item {
									.iconfont {
										color: #000;
									}
									.label {
										color: #000;
									}
									.text {
										color: #000;
									}
								}
								.collect_item {
									.iconfont {
										color: #000;
									}
									.label {
										color: #000;
									}
									.text {
										color: #000;
									}
								}
								.view_item {
									.iconfont {
										color: #000;
									}
									.label {
										color: #000;
									}
									.text {
										color: #000;
									}
								}
							}
						}
					}
				}
			}
			.moreBtn {
				border: 0px solid #ddd;
				cursor: pointer;
				margin: 30px auto 0;
				display: none;
				line-height: 40px;
				right: 7%;
				border-radius: 0px;
				top: 10px;
				background: #6aac5a;
				width: 120px;
				justify-content: center;
				position: absolute;
				text-align: center;
				.text {
					margin: 0 5px 0 0;
					color: #fff;
					font-size: 16px;
					order: 2;
				}
				.icon {
					color: #999;
					background: none;
					display: none;
					width: 23px;
					font-size: 16px;
					height: 7px;
				}
			}
		}
		.lists {
			padding: 30px 10% 40px;
			margin: 0 auto;
			background: none;
			width: 100%;
			position: relative;
			order: 4;
			.list_title_box {
				padding: 0 0 0 40px;
				margin: 20px auto;
				background: none;
				display: flex;
				width: 100%;
				justify-content: center;
				flex-wrap: wrap;
				.list_title {
					padding: 0;
					color: #000000;
					background: url(http://codegen.caihongy.cn/20251216/01df11827f544c1cb3e1d2e19e43b803.png) no-repeat right center ;
					font-weight: 600;
					display: block;
					letter-spacing: 10px;
					width: auto;
					font-size: 30px;
					line-height: 94px;
					text-align: center;
					height: 94px;
				}
				.list_subhead {
					margin: 0;
					color: #CBCBCB;
					font-weight: 500;
					display: none;
					width: auto;
					font-size: 20px;
					line-height: 2;
					text-align: center;
				}
			}
			.index-pv1 .animation-box {
				transform: rotate(0deg) scale(1) skew(0deg, 0deg) translate3d(0px, 0px, 0px);
				z-index: initial;
			}
			
			.index-pv1 .animation-box:hover {
				transform: rotate(0deg) scale(1) skew(0deg, 0deg) translate3d(0px, -5px, 0px);
				-webkit-perspective: 1000px;
				perspective: 1000px;
				transition: 0.3s;
				z-index: 1;
			}
			
			.index-pv1 .animation-box img {
				transform: rotate(0deg) scale(1) skew(0deg, 0deg) translate3d(0px, 0px, 0px);
			}
			
			.index-pv1 .animation-box img:hover {
				transform: rotate(0deg) scale(1) skew(0deg, 0deg) translate3d(0px, 0px, 0px);
				-webkit-perspective: 1000px;
				perspective: 1000px;
				transition: 0.3s;
			}
			.list18 {
				margin: 30px auto;
				background: none;
				width: 100%;
				.tab_view {
					margin: 10px auto;
					background: none;
					display: none;
					width: 100%;
					justify-content: center;
					flex-wrap: wrap;
					.tab {
						cursor: pointer;
						padding: 0 10px;
						margin: 0 10px 20px;
						color: #333;
						display: block;
						font-size: 16px;
						line-height: 40px;
						border-radius: 5px;
						background: #fff;
						width: auto;
						text-align: center;
						min-width: 100px;
						height: 40px;
					}
					.tab:hover {
						color: #fff;
						background: #FBAE3C;
					}
					.tab.tabActive {
						padding: 0 10px;
						color: #fff;
						background: #FBAE3C;
						font-size: 16px;
						min-width: 100px;
					}
				}
				.list-body {
					padding: 0 10px;
					display: flex;
					width: 100%;
					.list-body-left {
						margin: 0 auto 0 0;
						width: 49%;
						.list-item1 {
							display: flex;
							width: 100%;
							align-items: center;
							transition: all .3s;
							.infoBox {
								border: 0px solid #d2dee7;
								padding: 10px;
								align-content: center;
								background: #fff;
								display: flex;
								width: 50%;
								align-items: center;
								flex-wrap: wrap;
								height: 225px;
								.name {
									overflow: hidden;
									color: #000;
									white-space: nowrap;
									font-weight: 600;
									width: 100%;
									font-size: 15px;
									line-height: 1.5;
									text-overflow: ellipsis;
								}
								.price {
									padding: 5px 0;
									color: #f00;
									width: 100%;
									font-size: 16px;
									line-height: 1.5;
								}
								.time_item {
									padding: 0 15px 0 0;
									.icon {
										margin: 0 2px 0 0;
										color: #000;
										font-size: 12px;
										line-height: 1.5;
									}
									.label {
										color: #000;
										font-size: 12px;
										line-height: 1.5;
									}
									.text {
										color: #000;
										font-size: 12px;
										line-height: 1.5;
									}
								}
								.publisher_item {
									padding: 0 15px 0 0;
									.icon {
										margin: 0 2px 0 0;
										color: #000;
										font-size: 12px;
										line-height: 1.5;
									}
									.label {
										color: #000;
										font-size: 12px;
										line-height: 1.5;
									}
									.text {
										color: #000;
										font-size: 12px;
										line-height: 1.5;
									}
								}
								.like_item {
									padding: 0 15px 0 0;
									.icon {
										margin: 0 2px 0 0;
										color: #000;
										font-size: 12px;
										line-height: 1.5;
									}
									.label {
										color: #000;
										font-size: 12px;
										line-height: 1.5;
									}
									.text {
										color: #000;
										font-size: 12px;
										line-height: 1.5;
									}
								}
								.collect_item {
									padding: 0 15px 0 0;
									.icon {
										margin: 0 2px 0 0;
										color: #000;
										font-size: 12px;
										line-height: 1.5;
									}
									.label {
										color: #000;
										font-size: 12px;
										line-height: 1.5;
									}
									.text {
										color: #000;
										font-size: 12px;
										line-height: 1.5;
									}
								}
								.view_item {
									padding: 0;
									.icon {
										margin: 0 2px 0 0;
										color: #000;
										font-size: 12px;
										line-height: 1.5;
									}
									.label {
										color: #000;
										font-size: 12px;
										line-height: 1.5;
									}
									.text {
										color: #000;
										font-size: 12px;
										line-height: 1.5;
									}
								}
							}
							.img {
								overflow: hidden;
								width: 50%;
								transition: all .3s;
								height: 225px;
								img {
									transform: scale(1);
									object-fit: cover;
									display: block;
									width: 100%;
									transition: all .3s;
									height: 100%;
								}
							}
						}
						.list-item1:hover {
							cursor: pointer;
							transform: translate3d(0px, 0px, 0px);
							.infoBox {
								background: #FBAE3C;
								.name {
									color: #fff;
								}
								.price {
									color: #fff;
								}
								.time_item {
									.icon {
										color: #fff;
									}
									.label {
										color: #fff;
									}
									.text {
										color: #fff;
									}
								}
								.publisher_item {
									.icon {
										color: #fff;
									}
									.label {
										color: #fff;
									}
									.text {
										color: #fff;
									}
								}
								.like_item {
									.icon {
										color: #fff;
									}
									.label {
										color: #fff;
									}
									.text {
										color: #fff;
									}
								}
								.collect_item {
									.icon {
										color: #fff;
									}
									.label {
										color: #fff;
									}
									.text {
										color: #fff;
									}
								}
								.view_item {
									.icon {
										color: #fff;
									}
									.label {
										color: #fff;
									}
									.text {
										color: #fff;
									}
								}
							}
							.img {
								overflow: hidden;
								img {
									transform: scale(1.2);
								}
							}
						}
						.list-item2 {
							display: flex;
							width: 100%;
							align-items: center;
							transition: all .3s;
							.img {
								overflow: hidden;
								width: 50%;
								transition: all .3s;
								height: 225px;
								img {
									transform: scale(1);
									object-fit: cover;
									display: block;
									width: 100%;
									transition: all .3s;
									height: 100%;
								}
							}
							.infoBox {
								border: 0px solid #d2dee7;
								padding: 10px;
								align-content: center;
								background: #fff;
								display: flex;
								width: 50%;
								align-items: center;
								flex-wrap: wrap;
								height: 225px;
								.name {
									overflow: hidden;
									color: #000;
									white-space: nowrap;
									font-weight: 600;
									width: 100%;
									font-size: 15px;
									line-height: 1.5;
									text-overflow: ellipsis;
								}
								.price {
									padding: 5px 0;
									color: #f00;
									width: 100%;
									font-size: 16px;
									line-height: 1.5;
								}
								.time_item {
									padding: 0 15px 0 0;
									.icon {
										margin: 0 2px 0 0;
										color: #000;
										font-size: 12px;
										line-height: 1.5;
									}
									.label {
										color: #000;
										font-size: 12px;
										line-height: 1.5;
									}
									.text {
										color: #000;
										font-size: 12px;
										line-height: 1.5;
									}
								}
								.publisher_item {
									padding: 0 15px 0 0;
									.icon {
										margin: 0 2px 0 0;
										color: #000;
										font-size: 12px;
										line-height: 1.5;
									}
									.label {
										color: #000;
										font-size: 12px;
										line-height: 1.5;
									}
									.text {
										color: #000;
										font-size: 12px;
										line-height: 1.5;
									}
								}
								.like_item {
									padding: 0 15px 0 0;
									.icon {
										margin: 0 2px 0 0;
										color: #000;
										font-size: 12px;
										line-height: 1.5;
									}
									.label {
										color: #000;
										font-size: 12px;
										line-height: 1.5;
									}
									.text {
										color: #000;
										font-size: 12px;
										line-height: 1.5;
									}
								}
								.collect_item {
									padding: 0 15px 0 0;
									.icon {
										margin: 0 2px 0 0;
										color: #000;
										font-size: 12px;
										line-height: 1.5;
									}
									.label {
										color: #000;
										font-size: 12px;
										line-height: 1.5;
									}
									.text {
										color: #000;
										font-size: 12px;
										line-height: 1.5;
									}
								}
								.view_item {
									padding: 0;
									.icon {
										margin: 0 2px 0 0;
										color: #000;
										font-size: 12px;
										line-height: 1.5;
									}
									.label {
										color: #000;
										font-size: 12px;
										line-height: 1.5;
									}
									.text {
										color: #000;
										font-size: 12px;
										line-height: 1.5;
									}
								}
							}
						}
						.list-item2:hover {
							cursor: pointer;
							transform: translate3d(0px, 0px, 0px);
							.img {
								overflow: hidden;
								img {
									transform: scale(1.2);
								}
							}
							.infoBox {
								background: #FBAE3C;
								.name {
									color: #fff;
								}
								.price {
									color: #fff;
								}
								.time_item {
									.icon {
										color: #fff;
									}
									.label {
										color: #fff;
									}
									.text {
										color: #fff;
									}
								}
								.publisher_item {
									.icon {
										color: #fff;
									}
									.label {
										color: #fff;
									}
									.text {
										color: #fff;
									}
								}
								.like_item {
									.icon {
										color: #fff;
									}
									.label {
										color: #fff;
									}
									.text {
										color: #fff;
									}
								}
								.collect_item {
									.icon {
										color: #fff;
									}
									.label {
										color: #fff;
									}
									.text {
										color: #fff;
									}
								}
								.view_item {
									.icon {
										color: #fff;
									}
									.label {
										color: #fff;
									}
									.text {
										color: #fff;
									}
								}
							}
						}
					}
					.list-body-right {
						cursor: pointer;
						width: 49%;
						.list-item {
							width: 100%;
							position: relative;
							.img {
								width: 100%;
								height: 450px;
								img {
									transform: scale(1);
									object-fit: cover;
									display: block;
									width: 100%;
									transition: all .3s;
									height: 100%;
								}
							}
							.infoBox {
								padding: 10px;
								align-content: center;
								left: 0;
								bottom: 0;
								background: rgba(255, 255, 255, .5);
								display: flex;
								width: 100%;
								align-items: center;
								position: absolute;
								flex-wrap: wrap;
								.name {
									overflow: hidden;
									color: #000;
									white-space: nowrap;
									font-weight: 600;
									width: 100%;
									font-size: 15px;
									line-height: 1.5;
									text-overflow: ellipsis;
								}
								.price {
									padding: 5px 0;
									color: #f00;
									width: 100%;
									font-size: 16px;
									line-height: 1.5;
								}
								.time_item {
									padding: 0 15px 0 0;
									.icon {
										margin: 0 2px 0 0;
										color: #000;
										font-size: 12px;
										line-height: 1.5;
									}
									.label {
										color: #000;
										font-size: 12px;
										line-height: 1.5;
									}
									.text {
										color: #000;
										font-size: 12px;
										line-height: 1.5;
									}
								}
								.publisher_item {
									padding: 0 15px 0 0;
									.icon {
										margin: 0 2px 0 0;
										color: #000;
										font-size: 12px;
										line-height: 1.5;
									}
									.label {
										color: #000;
										font-size: 12px;
										line-height: 1.5;
									}
									.text {
										color: #000;
										font-size: 12px;
										line-height: 1.5;
									}
								}
								.like_item {
									padding: 0 15px 0 0;
									.icon {
										margin: 0 2px 0 0;
										color: #000;
										font-size: 12px;
										line-height: 1.5;
									}
									.label {
										color: #000;
										font-size: 12px;
										line-height: 1.5;
									}
									.text {
										color: #000;
										font-size: 12px;
										line-height: 1.5;
									}
								}
								.collect_item {
									padding: 0 15px 0 0;
									.icon {
										margin: 0 2px 0 0;
										color: #000;
										font-size: 12px;
										line-height: 1.5;
									}
									.label {
										color: #000;
										font-size: 12px;
										line-height: 1.5;
									}
									.text {
										color: #000;
										font-size: 12px;
										line-height: 1.5;
									}
								}
								.view_item {
									padding: 0;
									.icon {
										margin: 0 2px 0 0;
										color: #000;
										font-size: 12px;
										line-height: 1.5;
									}
									.label {
										color: #000;
										font-size: 12px;
										line-height: 1.5;
									}
									.text {
										color: #000;
										font-size: 12px;
										line-height: 1.5;
									}
								}
							}
						}
						.swiper-button-prev {
							left: 10px;
							right: auto;
						}
						.swiper-button-prev::after {
							color: #FBAE3C;
						}
						.swiper-button-next {
							left: auto;
							right: 10px;
						}
						.swiper-button-next::after {
							color: #FBAE3C;
						}
						/deep/.swiper-pagination {
							transform: translate3d(0,0,0);
							z-index: 10;
							left: 0;
							bottom: 10px;
							width: 100%;
							position: absolute;
							transition: .3s opacity;
							text-align: center;
							.swiper-pagination-bullet {
								cursor: pointer;
								border-radius: 100%;
								margin: 0 4px;
								background: #000;
								display: inline-block;
								width: 8px;
								opacity: .2;
								height: 8px;
							}
							.swiper-pagination-bullet:hover {
								background: #f00;
							}
							.swiper-pagination-bullet.swiper-pagination-bullet-active {
								background: #007aff;
							}
						}
					}
				}
			}
			.moreBtn {
				border: 1px solid #707070;
				cursor: pointer;
				border-radius: 0px;
				margin: 0px auto;
				background: none;
				display: block;
				width: 120px;
				line-height: 40px;
				justify-content: center;
				position: relative;
				text-align: center;
				.text {
					margin: 0 5px 0 0;
					color: #000000;
					font-size: 16px;
					order: 2;
				}
				.icon {
					color: #000000;
					background: none;
					display: none;
					width: 23px;
					font-size: 16px;
					height: 7px;
				}
			}
		}
	}
</style>
