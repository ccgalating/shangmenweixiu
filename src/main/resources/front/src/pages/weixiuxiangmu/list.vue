<template>
	<div>
		<div class="breadcrumb-preview">
			<el-breadcrumb :separator="'/'">
				<el-breadcrumb-item class="item1" to="/"><a>首页</a></el-breadcrumb-item>
				<el-breadcrumb-item class="item2" v-for="(item, index) in breadcrumbItem" :key="index"><a>{{item.name}}</a></el-breadcrumb-item>
			</el-breadcrumb>
		</div>
		<div v-if="centerType " class="back_box">
			<el-button class="backBtn" size="mini" @click="backClick">
				<span class="icon iconfont icon-fanhui01"></span>
				<span class="text">返回</span>
			</el-button>
		</div>
		<div class="list-preview">
			<div class="category-1">
				<div class="item" :class="swiperIndex == '-1' ? 'active' : ''" @click="getList(1, '全部')" :plain="isPlain">全部</div>
				<div class="item" :class="swiperIndex == index ? 'active' : ''" v-for="(item, index) in fenlei" :key="index" @click="getList(1, item, 'btn' + index)" :ref="'btn' + index" plain>{{item}}</div>
			</div>
			<el-form :inline="true" :model="formSearch" class="list-form-pv">
				<el-form-item class="list-item" >
					<div class="lable">维修项目：</div>
					<el-input v-model="formSearch.weixiuxiangmu" placeholder="维修项目" @keydown.enter.native="getList(1, curFenlei)" clearable></el-input>
				</el-form-item>
				<el-form-item class="list-item" >
					<div class="lable">维修类型：</div>
					<el-select v-model="formSearch.weixiuleixing" placeholder="请选择维修类型" :clearable="true">
						<el-option v-for="(item, index) in weixiuleixingOptions" :key="index" :label="item" :value="item"></el-option>
					</el-select>
				</el-form-item>
				<div class="list-btn-box">
					<el-button class="list-search-btn" v-if=" true " type="primary" @click="getList(1, curFenlei)">
						<span class="icon iconfont icon-fangdajing07"></span>
						搜索
					</el-button>
					<el-button class="list-add-btn" v-if="btnAuth('weixiuxiangmu','新增')" type="primary" @click="add('/index/weixiuxiangmuAdd')">
						<span class="icon iconfont icon-tianjia7"></span>
						新增
					</el-button>
  
					<el-button class="list-add-btn" type="success" @click="compareClick()">
						对比
					</el-button>
				</div>
			</el-form>
			<div class="sort_view">
				<el-button class="collect-sort-btn" @click="sortClick('storeupnum')">
					<span class="icon iconfont icon-shoucang10" v-if="sortType!='storeupnum'"></span>
					<span class="icon iconfont icon-jiantou35" v-else-if="sortType=='storeupnum'&&sortOrder=='desc'"></span>
					<span class="icon iconfont icon-jiantou36" v-else-if="sortType=='storeupnum'&&sortOrder=='asc'"></span>
					<span class="text">按收藏量排序</span>
				</el-button>
				<el-button class="like-sort-btn" @click="sortClick('thumbsupnum')">
					<span class="icon iconfont icon-zan10" v-if="sortType!='thumbsupnum'"></span>
					<span class="icon iconfont icon-jiantou35" v-else-if="sortType=='thumbsupnum'&&sortOrder=='desc'"></span>
					<span class="icon iconfont icon-jiantou36" v-else-if="sortType=='thumbsupnum'&&sortOrder=='asc'"></span>
					<span class="text">按点赞数排序</span>
				</el-button>
				<el-button class="score-sort-btn" @click="sortClick('totalscore')">
					<span class="icon iconfont icon-kaitongfuwu" v-if="sortType!='totalscore'"></span>
					<span class="icon iconfont icon-jiantou35" v-else-if="sortType=='totalscore'&&sortOrder=='desc'"></span>
					<span class="icon iconfont icon-jiantou36" v-else-if="sortType=='totalscore'&&sortOrder=='asc'"></span>
					<span class="text">按评分排序</span>
				</el-button>
			</div>
			<div class="list">
				<!-- 样式二 -->
				<div class="list2 index-pv1">
					<div v-for="(item, index) in dataList" :key="index" class="list-item animation-box" @click.stop="toDetail(item)" style="position: relative;" >
							<div class="compareBtn" v-if="changeInCompare2(item)" @click.stop="addCompare(item)">对比</div>
							<div class="compareBtn2" v-if="!changeInCompare2(item)" @click.stop="delCompare(item)">取消对比</div>
						<div class="img">
							<img @click.stop="imgPreView(item.xiangmutupian)" v-if="item.xiangmutupian && item.xiangmutupian.substr(0,4)=='http'&&item.xiangmutupian.split(',w').length>1" :src="item.xiangmutupian" class="image" />
							<img @click.stop="imgPreView(item.xiangmutupian.split(',')[0])" v-else-if="item.xiangmutupian && item.xiangmutupian.substr(0,4)=='http'" :src="item.xiangmutupian.split(',')[0]" class="image" />
							<img @click.stop="imgPreView(baseUrl + (item.xiangmutupian?item.xiangmutupian.split(',')[0]:''))" v-else :src="baseUrl + (item.xiangmutupian?item.xiangmutupian.split(',')[0]:'')" class="image" />
						</div>
						<div class="item-info">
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
							<div class="more_btn">
							  查看详情
							</div>
						</div>
					</div>
				</div>
			</div>

	
			<el-pagination
				background
				id="pagination"
				class="pagination"
				:pager-count="7"
				:page-size="pageSize"
				prev-text="<"
				next-text=">"
				:hide-on-single-page="true"
				:layout='["total","prev","pager","next","sizes","jumper"].join()'
				:total="total"
				:page-sizes="pageSizes"
				@current-change="curChange"
				@size-change="sizeChange"
				@prev-click="prevClick"
				@next-click="nextClick"
				></el-pagination>
		</div>
		<el-dialog title="预览图" :visible.sync="previewVisible" width="50%">
			<img :src="previewImg" alt="" style="width: 100%;">
		</el-dialog>
		<el-dialog title="对比" :visible.sync="compareVisible" width="70%">
			<el-table :data="compareColumns" class="compareTable">
				<el-table-column :label="''">
					<template slot-scope="scope">
						{{scope.row.name}}
					</template>
				</el-table-column>
				<el-table-column v-for="(item,index) in compareList" :label="''">
					<template slot-scope="scope">
						<span v-if="!scope.row.type">{{compareList[index][scope.row.value]}}</span>
						<img v-else-if="scope.row.type=='img'&&compareList[index][scope.row.value].substring(0,4)=='http'&&compareList[index][scope.row.value].split(',w').length>1" :src="compareList[index][scope.row.value]" width="100" height="100" style="object-fit: cover" @click="imgPreView(compareList[index][scope.row.value])">
						<img v-else-if="scope.row.type=='img'&&compareList[index][scope.row.value].substring(0,4)=='http'" :src="compareList[index][scope.row.value].split(',')[0]" width="100" height="100" style="object-fit: cover" @click="imgPreView(compareList[index][scope.row.value].split(',')[0])">
						<img v-else :src="baseUrl+compareList[index][scope.row.value].split(',')[0]" width="100" height="100" style="object-fit: cover" @click="imgPreView(baseUrl+compareList[index][scope.row.value].split(',')[0])">
					</template>
				</el-table-column>
			</el-table>
		</el-dialog>
	</div>
</template>
<script>
	import axios from 'axios';
	export default {
		//数据集合
		data() {
			return {
				layouts: '',
				swiperIndex: -1,
				baseUrl: '',
				breadcrumbItem: [
					{
						name: '维修项目'
					}
				],
				formSearch: {
					weixiuxiangmu: '',
					weixiuleixing: '',
				},
				fenlei: [],
				dataList: [],
				total: 1,
				pageSize: 8,
				pageSizes: [],
				totalPage: 1,
				curFenlei: '全部',
				isPlain: false,
				indexQueryCondition: '',
				weixiuleixingOptions: [],
				timeRange: [],
				centerType:false,
				previewImg: '',
				previewVisible: false,
				sortType: 'id',
				sortOrder: 'desc',
				weixiuxiangmuCompare: JSON.parse(localStorage.getItem(`fweixiuxiangmuCompare${localStorage.getItem('frontUserid')}`))|| [],
				dataListSelections: [],
				compareVisible: false,
				compareColumns: [
					{
						name: '项目图片',
						value:'xiangmutupian',
						type: 'img'
					},
					{
						name: '维修项目',
						value:'weixiuxiangmu',
					},
					{
						name: '维修类型',
						value:'weixiuleixing',
					},
					{
						name: '参考价格',
						value:'cankaojiage',
					},
					{
						name: '平均完成时长',
						value:'pingjunwanchengshizhang',
					},
					{
						name: '赞',
						value:'thumbsupnum',
					},
					{
						name: '踩',
						value:'crazilynum',
					},
					{
						name: '评论数',
						value:'discussnum',
					},
					{
						name: '评分',
						value:'totalscore',
					},
					{
						name: '收藏数',
						value:'storeupnum',
					},
				],
				compareList: [],
			}
		},
		async created() {
			if(this.$route.query.centerType&&this.$route.query.centerType!=0){
				this.centerType = true
			}
			this.baseUrl = this.$config.baseUrl;
			await this.$http.get('option/weixiuleixing/weixiuleixing').then(res => {
				if (res.data.code == 0) {
					this.weixiuleixingOptions = res.data.data;
				}
			});
			if(this.centerType) {
			}
			await this.getFenlei();
			let fenlei = '全部'
			if(this.$route.query.homeFenlei){
				fenlei = this.$route.query.homeFenlei
			}
			this.getList(1, fenlei);
		},
		watch:{
			$route(newValue){
				this.getList(1, newValue.query.homeFenlei);
			}
		},
		computed: {
			role(){
				return localStorage.getItem('frontRole');
			},
			username() {
				return localStorage.getItem('username')
			}
		},
		//方法集合
		methods: {
			queryChange(arr){
				for(let x in arr) {
					if(arr[x] == this.role) {
						return true
					}
				}
				return false
			},
			add(path) {
				let query = {}
				if(this.centerType){
					query.centerType = 1
				}
				this.$router.push({path: path,query:query});
			},
			async getFenlei() {
				await this.$http.get('option/weixiuleixing/weixiuleixing').then(res => {
					if (res.data.code == 0) {
						this.fenlei = res.data.data;
						if(this.$route.query.homeFenlei){
							for(let i=0;i<this.fenlei.length;i++) {
								if(this.$route.query.homeFenlei == this.fenlei[i]) {
									this.swiperIndex = i;
									const currentRoute = this.$route;
									const routeWithoutQuery = { ...currentRoute };
									delete routeWithoutQuery.query;
									this.$router.replace(routeWithoutQuery)
									break;
								}
							}
						}
					}
				});
			},
			getList(page, fenlei, ref = '') {
				if(fenlei == '全部') this.swiperIndex = -1;
				for(let i=0;i<this.fenlei.length;i++) {
					if(fenlei == this.fenlei[i]) {
						this.swiperIndex = i;
						break;
					}
				}
				if(fenlei){
					this.curFenlei = fenlei;
				}
				let params = {
					page,
					limit: this.pageSize,
				};
				let searchWhere = {};
				if (this.formSearch.weixiuxiangmu != '') searchWhere.weixiuxiangmu = '%' + this.formSearch.weixiuxiangmu + '%';
				if (this.formSearch.weixiuleixing != '') searchWhere.weixiuleixing = this.formSearch.weixiuleixing;
				if (this.curFenlei != '全部') searchWhere.weixiuleixing = this.curFenlei;
				let user = JSON.parse(localStorage.getItem('sessionForm'))
				if (this.sortType) searchWhere.sort = this.sortType
				if (this.sortOrder) searchWhere.order = this.sortOrder
				this.$http.get(`weixiuxiangmu/${this.centerType?'page':'list'}`, {params: Object.assign(params, searchWhere)}).then(res => {
					if (res.data.code == 0) {
						this.dataList = res.data.data.list;
						this.total = Number(res.data.data.total);
						this.pageSize = Number(res.data.data.pageSize);
						this.totalPage = res.data.data.totalPage;
						if(this.pageSizes.length==0){
							this.pageSizes = [this.pageSize, this.pageSize*2, this.pageSize*3, this.pageSize*5];
						}
					}
				});
			},
			sortClick(type){
				if(this.sortType==type){
					if(this.sortOrder == 'desc'){
						this.sortOrder = 'asc'
					}else{
						this.sortOrder = 'desc'
					}
				}else{
					this.sortType = type
					this.sortOrder = 'desc'
				}
				this.getList(1, '全部')
			},
			curChange(page) {
				this.getList(page,this.curFenlei);
			},
			prevClick(page) {
				this.getList(page,this.curFenlei);
			},
			sizeChange(size){
				this.pageSize = size
				this.getList(1,this.curFenlei);
			},
			nextClick(page) {
				this.getList(page,this.curFenlei);
			},
			imgPreView(url){
				this.previewImg = url
				this.previewVisible = true
			},
			toDetail(item) {
				let params = {
					id: item.id
				}
				if(this.centerType){
					params.centerType = 1
				}
				this.$router.push({path: '/index/weixiuxiangmuDetail', query: params});
			},
			btnAuth(tableName,key){
				if(this.centerType){
					return this.isBackAuth(tableName,key)
				}else{
					return this.isAuth(tableName,key)
				}
			},
			backClick() {
				this.$router.push({path: '/index/center'});
			},

			discussClick (row){
				let params = {
					refid: row.id
				}
				if(this.centerType){
					params.centerType = 1
				}
				this.$router.push({path: '/index/discussweixiuxiangmu', query: params});
			},
			chapterClick (row){
				let params = {
					refid: row.id
				}
				if(this.centerType){
					params.centerType = 1
				}
				this.$router.push({path: '/index/chapterweixiuxiangmu', query: params});
			},
			changeInCompare(row) {
				for(let x = 0;x<this.weixiuxiangmuCompare.length;x++) {
					if(this.weixiuxiangmuCompare[x].id == row.id) {
						return Number(x)
					}
				}
			},
			changeInCompare2(row) {
				for(let x in this.weixiuxiangmuCompare) {
					if(this.weixiuxiangmuCompare[x].id == row.id) {
						return false
					}
				}
				return true
			},
			addCompare(row){
				let arr = this.weixiuxiangmuCompare
				arr.push(row)
				this.weixiuxiangmuCompare = arr
				localStorage.setItem(`fweixiuxiangmuCompare${localStorage.getItem('frontUserid')}`,JSON.stringify(arr))
			},
			delCompare(row) {
				let arr = this.weixiuxiangmuCompare
				arr.splice(this.changeInCompare(row),1)
				this.weixiuxiangmuCompare = arr
				localStorage.setItem(`fweixiuxiangmuCompare${localStorage.getItem('frontUserid')}`,JSON.stringify(arr))
			},
			compareClick() {
				if(this.weixiuxiangmuCompare.length<2||this.weixiuxiangmuCompare.length>10) {
					this.$message.error('请选择2-10条数据进行对比')
					return false
				}
				this.compareList = this.weixiuxiangmuCompare
				this.compareVisible = true
			},
		}
	}
</script>

<style rel="stylesheet/scss" lang="scss" scoped>
	.list-preview {
		padding: 0 10%;
		margin: 0px auto;
		align-content: flex-start;
		background: none;
		display: flex;
		width: 100%;
		align-items: flex-start;
		position: relative;
		flex-wrap: wrap;
		.category-1 {
			padding: 0;
			margin: 20px 30px 0 0;
			display: flex;
			border-color: #707070;
			flex-wrap: wrap;
			background: none;
			gap: 16px;
			width: 100%;
			justify-content: center;
			border-width: 0;
			border-style: solid;
			height: auto;
			order: 2;
			.item {
				cursor: pointer;
				border: 0;
				padding: 0 62px 0 20px;
				margin: 0 0 10px;
				color: #000000;
				font-weight: 600;
				display: flex;
				font-size: 16px;
				border-color: transparent;
				line-height: 45px;
				border-radius: 0;
				box-shadow: 0px 10px 30px 1px rgba(0,0,0,0.16);
				background: url(http://codegen.caihongy.cn/20251216/46953773c99f46e9a99d376cdc9e83bb.png) no-repeat right center / 42px 24px;
				width: auto;
				border-width: 2px 0 0 0;
				align-items: center;
				border-style: solid;
			}
			.item:hover {
				cursor: pointer;
				border: 0;
				padding: 0 62px 0 20px;
				margin: 0 0 10px;
				color: #46AC2E;
				font-weight: 600;
				display: flex;
				font-size: 16px;
				border-color: transparent;
				line-height: 45px;
				border-radius: 0;
				box-shadow: 0px 10px 30px 1px rgba(0,0,0,0.16);
				background: url(http://codegen.caihongy.cn/20251216/cf8d7c447abc4afe867bb6ba0e7b2683.png) no-repeat right center / 42px 24px;
				width: auto;
				border-width: 2px 0 0 0;
				align-items: center;
				border-style: solid;
			}
			.item.active {
				cursor: pointer;
				border: 0;
				padding: 0 62px 0 20px;
				margin: 0 0 10px;
				color: #46AC2E;
				font-weight: 600;
				display: flex;
				font-size: 16px;
				border-color: transparent;
				line-height: 45px;
				border-radius: 0;
				box-shadow: 0px 10px 30px 1px rgba(0,0,0,0.16);
				background: url(http://codegen.caihongy.cn/20251216/cf8d7c447abc4afe867bb6ba0e7b2683.png) no-repeat right center / 42px 24px;
				width: auto;
				border-width: 2px 0 0 0;
				align-items: center;
				border-style: solid;
			}
		}
		.list-form-pv {
			padding: 0;
			margin: 10px auto;
			background: none;
			display: flex;
			width: 100%;
			border-color: #ddd;
			border-width: 0px;
			justify-content: center;
			align-items: center;
			border-style: solid;
			flex-wrap: wrap;
			height: auto;
			.list-item {
				margin: 0 5px 0 0;
				/deep/.el-form-item__content {
					display: flex;
				}
				.lable {
					padding: 0;
					color: #333;
					white-space: nowrap;
					display: inline-block;
					width: auto;
					line-height: 42px;
				}
				.el-input {
					width: 100%;
				}
				.datetimerange {
					border: 1px solid #707070;
					border-radius: 2px;
					padding: 3px 0px;
					outline: none;
					background: none;
					width: auto;
					justify-content: center;
				}
				.el-input /deep/ .el-input__inner {
					border: 1px solid #707070;
					border-radius: 2px;
					padding: 0 10px;
					margin: 0;
					outline: none;
					color: #333;
					background: none;
					width: 140px;
					font-size: 14px;
					line-height: 42px;
					height: 42px;
				}
				.el-select {
					width: 100%;
				}
				.el-select /deep/ .el-input__inner {
					border: 1px solid #707070;
					border-radius: 2px;
					padding: 0 10px;
					margin: 0;
					outline: none;
					color: #333;
					background: none;
					width: 140px;
					font-size: 14px;
					line-height: 42px;
					height: 42px;
				}
				.el-date-editor {
					width: 100%;
				}
				.el-date-editor /deep/ .el-input__inner {
					border: 1px solid #707070;
					border-radius: 2px;
					padding: 0 30px;
					margin: 0;
					outline: none;
					color: #333;
					background: none;
					width: 140px;
					font-size: 14px;
					line-height: 42px;
					height: 42px;
				}
			}
			.list-btn-box {
				display: flex;
				flex-wrap: wrap;
			}
			.list-search-btn {
				cursor: pointer;
				border: 0 solid #000000;
				border-radius: 20px;
				padding: 0px 10px;
				margin: 0 10px 0 0;
				outline: none;
				color: #fff;
				background: #058747;
				width: auto;
				font-size: 14px;
				line-height: 42px;
				height: 42px;
				.icon {
					margin: 0 3px 0 0;
					color: inherit;
					font-size: 14px;
				}
			}
			.list-add-btn {
				cursor: pointer;
				border: 0 solid #000000;
				border-radius: 20px;
				padding: 0px 10px;
				margin: 0 10px 0 0;
				outline: none;
				color: #fff;
				background: #058747;
				width: auto;
				font-size: 14px;
				line-height: 42px;
				height: 42px;
				.icon {
					margin: 0 3px 0 0;
					color: inherit;
					font-size: 14px;
				}
			}
		}
		.sort_view {
			border: 0px solid #ddd;
			padding: 0;
			margin: 10px auto;
			color: #333;
			background: none;
			width: 100%;
			font-size: 16px;
			text-align: center;
			order: 2;
			.collect-sort-btn {
				border: 0;
				border-radius: 8px;
				padding: 0 10px;
				margin: 0 5px;
				color: inherit;
				background: none;
				font-size: inherit;
				.icon {
					margin: 0 2px 0 0;
					line-height: 40px;
				}
				.text {
					line-height: 40px;
				}
			}
			.like-sort-btn {
				border: 0;
				border-radius: 8px;
				padding: 0 10px;
				margin: 0 5px;
				color: inherit;
				background: none;
				font-size: inherit;
				.icon {
					margin: 0 2px 0 0;
					line-height: 40px;
				}
				.text {
					line-height: 40px;
				}
			}
			.score-sort-btn {
				border: 0;
				border-radius: 8px;
				padding: 0 10px;
				margin: 0 5px;
				color: inherit;
				background: none;
				font-size: inherit;
				.icon {
					margin: 0 2px 0 0;
					line-height: 40px;
				}
				.text {
					line-height: 40px;
				}
			}
		}
		.list {
			margin: 20px 0 0;
			background: none;
			flex: 1;
			width: 100%;
			order: 4;
			.index-pv1 .animation-box {
				transform: rotate(0deg) scale(1) skew(0deg, 0deg) translate3d(0px, 0px, 0px);
				z-index: initial;
			}
				
			.index-pv1 .animation-box:hover {
				transform: rotate(0) scale(1) skew(0deg, 0deg) translate3d(0px, 0px, 0px);
				-webkit-perspective: 1000px;
				perspective: 1000px;
				transition: 0.3s;
				z-index: 1;
			}
				
			.index-pv1 .animation-box img {
				transform: rotate(0deg) scale(1) skew(0deg, 0deg) translate3d(0px, 0px, 0px);
			}
			
			.index-pv1 .animation-box img:hover {
				transform: rotate(0) scale(1) skew(0deg, 0deg) translate3d(0px, 0px, 0px);
				-webkit-perspective: 1000px;
				perspective: 1000px;
				transition: 0.3s;
			}
			.list2 {
				padding: 0;
				margin: 0 0 0 -10px;
				background: none;
				display: flex;
				width: calc(100% + 20px);
				flex-wrap: wrap;
				height: auto;
				.list-item {
					border: 1px solid #999999;
					border-radius: 10px;
					padding: 10px;
					margin: 0 10px 20px;
					background: #fff;
					display: flex;
					width: calc(50% - 20px);
					position: relative;
					height: auto;
					.img {
						padding: 0px;
						overflow: hidden;
						width: auto;
						height: auto;
						.image {
							object-fit: cover;
							display: block;
							width: 200px;
							transition: all 0.4s;
							height: 200px;
						}
					}
					.item-info {
						padding: 10px;
						overflow: hidden;
						align-content: center;
						flex: 1;
						display: flex;
						align-items: center;
						flex-wrap: wrap;
						height: auto;
						.name {
							padding: 0 10px;
							overflow: hidden;
							color: #333;
							white-space: nowrap;
							font-weight: 600;
							width: 100%;
							font-size: 15px;
							line-height: 1.5;
							text-overflow: ellipsis;
						}
						.price {
							padding: 0 10px;
							color: red;
							width: 100%;
							font-size: 16px;
							line-height: 2.2;
						}
						.time_item {
							padding: 0 10px;
							.icon {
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
						.publisher_item {
							padding: 0 10px;
							.icon {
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
							padding: 0 10px;
							.icon {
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
							padding: 0 10px;
							.icon {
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
							padding: 0 10px;
							.icon {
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
						.more_btn {
							border-radius: 20px;
							margin: 20px 0 0 auto;
							color: #fff;
							background: #FBAE3C;
							display: block;
							width: 108px;
							font-size: 14px;
							line-height: 32px;
							transition: all .4s ease;
							text-align: center;
							height: 32px;
						}
					}
				}
				.list-item::before {
					border: 5px solid #FBAE3C;
					transform: scale3d(0, 1, 1);
					top: 0;
					left: 0;
					width: 100%;
					border-width: 5px 0;
					position: absolute;
					transform-origin: left;
					box-sizing: inherit;
					content: "";
					height: 100%;
				}
				.list-item::after {
					border: 5px solid #FBAE3C;
					transform: scale3d(1, 0, 1);
					top: 0;
					left: 0;
					width: 100%;
					border-width: 0 5px;
					position: absolute;
					transform-origin: bottom;
					box-sizing: inherit;
					content: "";
					height: 100%;
				}
				.list-item:hover {
					cursor: pointer;
					box-shadow: 10px 10px 10px 1px rgba(0,0,0,0.16);
					background: #dbebff;
					.img {
						.image {
							transform: scale(1.05);
						}
					}
					.item-info {
						.name {
							color: #2e89ff;
						}
						.more_btn {
							background: linear-gradient(-155deg,#5bbaf0 10%,#2e89ff);
						}
					}
				}
				.list-item:hover::before {
					transform: scale3d(1, 1, 1);
					transition: transform 0.4s;
				}
				.list-item:hover::after {
					transform: scale3d(1, 1, 1);
					transition: transform 0.4s;
				}
			}
		}
	}
	.compareTable {
		/deep/.el-table__header-wrapper {
			display: none !important;
		}
	}
	.compareBtn {
		position: absolute;
		right: 5px;
		top: 5px;
		color: #409eff;
		background: #ecf5ff;
		border: 1px solid #d9ecff;
		padding: 2px 4px;
		line-height: 1;
		font-size: 12px;
		z-index: 11;
	}
	.compareBtn2 {
		position: absolute;
		right: 5px;
		top: 5px;
		color: #f56c6c;
		background: #fef0f0;
		border: 1px solid #fde2e2;
		padding: 2px 4px;
		line-height: 1;
		font-size: 12px;
		z-index: 11;
	}
</style>
