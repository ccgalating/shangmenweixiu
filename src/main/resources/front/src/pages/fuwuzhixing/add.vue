
































<template>
	<div class="add-update-preview">
		<el-form
			class="add-update-form"
			ref="ruleForm"
			:model="ruleForm"
			:rules="rules"
			label-width="200px"
			>
			<el-form-item class="add-item" label="维修单号" prop="weixiudanhao">
				<el-input v-model="ruleForm.weixiudanhao" 
					placeholder="维修单号" clearable :readonly="ro.weixiudanhao"></el-input>
			</el-form-item>
			<el-form-item class="add-item" label="用户名" prop="yonghuming">
				<el-input v-model="ruleForm.yonghuming" 
					placeholder="用户名" clearable :readonly="ro.yonghuming"></el-input>
			</el-form-item>
			<el-form-item class="add-item" label="用户姓名" prop="xingming">
				<el-input v-model="ruleForm.xingming" 
					placeholder="用户姓名" clearable :readonly="ro.xingming"></el-input>
			</el-form-item>
			<el-form-item class="add-item" label="联系电话" prop="lianxidianhua">
				<el-input v-model="ruleForm.lianxidianhua" 
					placeholder="联系电话" clearable :readonly="ro.lianxidianhua"></el-input>
			</el-form-item>
			<el-form-item class="add-item" label="维修项目" prop="weixiuxiangmu">
				<el-input v-model="ruleForm.weixiuxiangmu" 
					placeholder="维修项目" clearable :readonly="ro.weixiuxiangmu"></el-input>
			</el-form-item>
			<el-form-item class="add-item" label="维修类型" prop="weixiuleixing">
				<el-input v-model="ruleForm.weixiuleixing" 
					placeholder="维修类型" clearable :readonly="ro.weixiuleixing"></el-input>
			</el-form-item>
			<el-form-item class="add-item" label="设备名称" prop="shebeimingcheng">
				<el-input v-model="ruleForm.shebeimingcheng" 
					placeholder="设备名称" clearable :readonly="ro.shebeimingcheng"></el-input>
			</el-form-item>
			<el-form-item class="add-item" label="型号" prop="xinghao">
				<el-input v-model="ruleForm.xinghao" 
					placeholder="型号" clearable :readonly="ro.xinghao"></el-input>
			</el-form-item>
			<el-form-item class="add-item" label="品牌" prop="pinpai">
				<el-input v-model="ruleForm.pinpai" 
					placeholder="品牌" clearable :readonly="ro.pinpai"></el-input>
			</el-form-item>
			<el-form-item class="add-item" label="维修时间" prop="weixiushijian">
				<el-date-picker
					:disabled="ro.weixiushijian"
					value-format="yyyy-MM-dd HH:mm:ss"
					v-model="ruleForm.weixiushijian" 
					type="datetime"
					placeholder="维修时间">
				</el-date-picker>
			</el-form-item>
			<el-form-item class="add-item" label="维修工号" prop="weixiugonghao">
				<el-input v-model="ruleForm.weixiugonghao" 
					placeholder="维修工号" clearable :readonly="ro.weixiugonghao"></el-input>
			</el-form-item>
			<el-form-item class="add-item" label="维修师傅" prop="weixiuxingming">
				<el-input v-model="ruleForm.weixiuxingming" 
					placeholder="维修师傅" clearable :readonly="ro.weixiuxingming"></el-input>
			</el-form-item>
			<el-form-item class="add-item" label="现场照片" v-if="type!='cross' || (type=='cross' && !ro.xianchangzhaopian)" prop="xianchangzhaopian">
				<file-upload
					tip="点击上传现场照片"
					action="file/upload"
					:limit="3"
					:multiple="true"
					:disabled="ro.xianchangzhaopian"
					:fileUrls="ruleForm.xianchangzhaopian?ruleForm.xianchangzhaopian:''"
					@change="xianchangzhaopianUploadChange"
					></file-upload>
			</el-form-item>
			<el-form-item class="add-item" v-else label="现场照片" prop="xianchangzhaopian">
				<img v-if="ruleForm.xianchangzhaopian.substring(0,4)=='http'" class="upload-img" v-bind:key="index" :src="ruleForm.xianchangzhaopian.split(',')[0]">
				<img v-else class="upload-img" v-bind:key="index" v-for="(item,index) in ruleForm.xianchangzhaopian.split(',')" :src="baseUrl+item">
			</el-form-item>
			<el-form-item class="add-item" label="故障原因" prop="guzhangyuanyin">
				<el-input
					type="textarea"
					:rows="8"
					:disabled="ro.guzhangyuanyin"
					placeholder="故障原因"
					v-model="ruleForm.guzhangyuanyin">
					</el-input>
			</el-form-item>
			<el-form-item class="add-item" label="维修方案" prop="weixiufangan">
				<el-input
					type="textarea"
					:rows="8"
					:disabled="ro.weixiufangan"
					placeholder="维修方案"
					v-model="ruleForm.weixiufangan">
					</el-input>
			</el-form-item>
			<el-form-item class="add-item" label="更换配件" prop="genghuanpeijian">
				<el-input
					type="textarea"
					:rows="8"
					:disabled="ro.genghuanpeijian"
					placeholder="更换配件"
					v-model="ruleForm.genghuanpeijian">
					</el-input>
			</el-form-item>

			<el-form-item class="add-btn-item">
				<el-button class="submitBtn"  type="primary" @click="onSubmit(null)">
					<span class="icon iconfont icon-xiugai17"></span>
					<span class="text">提交信息</span>
				</el-button>
				<el-button class="closeBtn" @click="back()">
					<span class="icon iconfont icon-shanchu8"></span>
					<span class="text">取消</span>
				</el-button>
			</el-form-item>
		</el-form>
	</div>
</template>

<script>
	export default {
		data() {
			return {
				id: '',
				baseUrl: '',
				ro:{
					weixiudanhao : false,
					yonghuming : false,
					xingming : false,
					lianxidianhua : false,
					weixiuxiangmu : false,
					weixiuleixing : false,
					shebeimingcheng : false,
					xinghao : false,
					pinpai : false,
					weixiushijian : false,
					weixiugonghao : false,
					weixiuxingming : false,
					guzhangyuanyin : false,
					weixiufangan : false,
					genghuanpeijian : false,
					xianchangzhaopian : false,
				},
				type: '',
				userTableName: localStorage.getItem('UserTableName'),
				ruleForm: {
					weixiudanhao: '',
					yonghuming: '',
					xingming: '',
					lianxidianhua: '',
					weixiuxiangmu: '',
					weixiuleixing: '',
					shebeimingcheng: '',
					xinghao: '',
					pinpai: '',
					weixiushijian: '',
					weixiugonghao: '',
					weixiuxingming: '',
					guzhangyuanyin: '',
					weixiufangan: '',
					genghuanpeijian: '',
					xianchangzhaopian: '',
				},

				rules: {
					weixiudanhao: [
					],
					yonghuming: [
					],
					xingming: [
					],
					lianxidianhua: [
					],
					weixiuxiangmu: [
					],
					weixiuleixing: [
					],
					shebeimingcheng: [
					],
					xinghao: [
					],
					pinpai: [
					],
					weixiushijian: [
					],
					weixiugonghao: [
					],
					weixiuxingming: [
					],
					guzhangyuanyin: [
					],
					weixiufangan: [
					],
					genghuanpeijian: [
					],
					xianchangzhaopian: [
					],
				},
				centerType: false,
			};
		},
		computed: {
			sessionForm() {
				return JSON.parse(localStorage.getItem('sessionForm'))
			},



		},
		components: {
		},
		created() {
			if(this.$route.query.centerType){
				this.centerType = true
			}
			//this.bg();
			let type = this.$route.query.type ? this.$route.query.type : '';
			this.init(type);
			this.baseUrl = this.$config.baseUrl;
		},
		methods: {
			getMakeZero(s) {
				return s < 10 ? '0' + s : s;
			},
			// 下载
			download(file ){
				window.open(`${file}`)
			},
			// 初始化
			init(type) {
				this.type = type;
				if(type=='cross'){
					var obj = JSON.parse(localStorage.getItem('crossObj'));
					for (var o in obj){
						if(o=='weixiudanhao'){
							this.ruleForm.weixiudanhao = obj[o];
							this.ro.weixiudanhao = true;
							continue;
						}
						if(o=='yonghuming'){
							this.ruleForm.yonghuming = obj[o];
							this.ro.yonghuming = true;
							continue;
						}
						if(o=='xingming'){
							this.ruleForm.xingming = obj[o];
							this.ro.xingming = true;
							continue;
						}
						if(o=='lianxidianhua'){
							this.ruleForm.lianxidianhua = obj[o];
							this.ro.lianxidianhua = true;
							continue;
						}
						if(o=='weixiuxiangmu'){
							this.ruleForm.weixiuxiangmu = obj[o];
							this.ro.weixiuxiangmu = true;
							continue;
						}
						if(o=='weixiuleixing'){
							this.ruleForm.weixiuleixing = obj[o];
							this.ro.weixiuleixing = true;
							continue;
						}
						if(o=='shebeimingcheng'){
							this.ruleForm.shebeimingcheng = obj[o];
							this.ro.shebeimingcheng = true;
							continue;
						}
						if(o=='xinghao'){
							this.ruleForm.xinghao = obj[o];
							this.ro.xinghao = true;
							continue;
						}
						if(o=='pinpai'){
							this.ruleForm.pinpai = obj[o];
							this.ro.pinpai = true;
							continue;
						}
						if(o=='weixiushijian'){
							this.ruleForm.weixiushijian = obj[o];
							this.ro.weixiushijian = true;
							continue;
						}
						if(o=='weixiugonghao'){
							this.ruleForm.weixiugonghao = obj[o];
							this.ro.weixiugonghao = true;
							continue;
						}
						if(o=='weixiuxingming'){
							this.ruleForm.weixiuxingming = obj[o];
							this.ro.weixiuxingming = true;
							continue;
						}
						if(o=='guzhangyuanyin'){
							this.ruleForm.guzhangyuanyin = obj[o];
							this.ro.guzhangyuanyin = true;
							continue;
						}
						if(o=='weixiufangan'){
							this.ruleForm.weixiufangan = obj[o];
							this.ro.weixiufangan = true;
							continue;
						}
						if(o=='genghuanpeijian'){
							this.ruleForm.genghuanpeijian = obj[o];
							this.ro.genghuanpeijian = true;
							continue;
						}
						if(o=='xianchangzhaopian'){
							this.ruleForm.xianchangzhaopian = obj[o]?obj[o].split(",")[0]:'';
							this.ro.xianchangzhaopian = true;
							continue;
						}
					}
				}else if(type=='edit'){
					this.info()
				}
				// 获取用户信息
				this.$http.get(this.userTableName + '/session', {emulateJSON: true}).then(res => {
					if (res.data.code == 0) {
						var json = res.data.data;
						if((json.weixiugonghao!=''&&json.weixiugonghao) || json.weixiugonghao==0){
							this.ruleForm.weixiugonghao = json.weixiugonghao;
							this.ro.weixiugonghao = true;
						}
						if((json.weixiuxingming!=''&&json.weixiuxingming) || json.weixiuxingming==0){
							this.ruleForm.weixiuxingming = json.weixiuxingming;
							this.ro.weixiuxingming = true;
						}
					}
				});

				if (localStorage.getItem('raffleType') && localStorage.getItem('raffleType') != null) {
					localStorage.removeItem('raffleType')
					setTimeout(() => {
						this.onSubmit(null)
					}, 300)
				}
			},

			// 多级联动参数
			// 多级联动参数
			async info() {
				await this.$http.get(`fuwuzhixing/detail/${this.$route.query.id}`, {emulateJSON: true}).then(res => {
					if (res.data.code == 0) {
						this.ruleForm = res.data.data;
					}
				});
			},
			// 提交
			async onSubmit(subMitType=null) {
				if(!this.ruleForm.id) {
					delete this.ruleForm.userid
				}
				await this.$refs["ruleForm"].validate(async valid => {
					if(valid) {
						if(this.type=='cross'){
							var statusColumnName = localStorage.getItem('statusColumnName');
							var statusColumnValue = localStorage.getItem('statusColumnValue');
							if(statusColumnName && statusColumnName!='') {
								var obj = JSON.parse(localStorage.getItem('crossObj'));
								if(!statusColumnName.startsWith("[")) {
									for (var o in obj){
										if(o==statusColumnName){
											obj[o] = statusColumnValue;
										}
									}
									var table = localStorage.getItem('crossTable');
									await this.$http.post(table+'/update', obj).then(res => {});
								}
							}
						}

						let changeType = true
						let errMsg = ''
						let hasBackType = false
						hasBackType = false
						if(this.type=='cross') {
							if(this.ruleForm.weixiudanhao) {
								await this.$http.post('deleteColumn/fuwujindu',{
								csuConditionColumn: 'weixiudanhao',
								csuConditionColumnValue: this.ruleForm.weixiudanhao
								}).then(rs=>{
									hasBackType = true
								})
							}
						}
						await this.$http.post(`fuwuzhixing/${this.ruleForm.id?'update':this.centerType?'save':'add'}`, this.ruleForm).then(async res => {
							if (res.data.code == 0) {
								await this.$message({
									message: '操作成功',
									type: 'success',
									duration: 1500,
									onClose: () => {
										if(hasBackType) {
											this.$router.go(-2);
										}else {
											this.$router.go(-1);
										}
										
									}
								});
							} else {
								this.$message({
									message: res.data.msg,
									type: 'error',
									duration: 1500
								});
							}
						});
					}
				});
			},
			// 获取uuid
			getUUID () {
				return new Date().getTime();
			},
			// 返回
			back() {
				this.$router.go(-1);
			},
			xianchangzhaopianUploadChange(fileUrls) {
				this.ruleForm.xianchangzhaopian = fileUrls.replace(new RegExp(this.$config.baseUrl,"g"),"");
			},
		}
	};
</script>

<style rel="stylesheet/scss" lang="scss" scoped>
	.add-update-preview {
		padding: 20px 10% 40px;
		margin: 10px auto;
		background: none;
		width: 100%;
		position: relative;
		.add-update-form {
			border: 0px solid #eee;
			border-radius: 10px;
			padding: 40px 10% 20px 10%;
			background: none;
			width: 100%;
			position: relative;
			.add-item.el-form-item {
				border: 1px solid #09855F;
				padding: 0;
				margin: 0 0 24px;
				background: none;
				/deep/ .el-form-item__label {
					padding: 0 10px 0 0;
					color: #333;
					white-space: nowrap;
					font-weight: 500;
					width: 200px;
					font-size: 16px;
					line-height: 40px;
					text-align: right;
				}
				/deep/ .el-form-item__content {
					margin-left: 200px;
				}
				.el-input {
					width: 100%;
				}
				.el-input /deep/ .el-input__inner {
					border: 0 solid #000;
					border-radius: 0px;
					padding: 0 12px;
					box-shadow: none;
					outline: none;
					color: #666;
					width: 100%;
					font-size: 16px;
					height: 40px;
				}
				.el-input /deep/ .el-input__inner[readonly="readonly"] {
					border: 0;
					cursor: not-allowed;
					border-radius: 4px;
					padding: 0 12px;
					box-shadow: none;
					outline: none;
					color: #999;
					width: 100%;
					font-size: 16px;
					height: 40px;
				}
				.el-input-number /deep/ .el-input__inner {
					text-align: left;
					border: 0 solid #000;
					border-radius: 0px;
					padding: 0 12px;
					box-shadow: none;
					outline: none;
					color: #666;
					width: 100%;
					font-size: 16px;
					height: 40px;
				}
				.el-input-number /deep/ .is-disabled .el-input__inner {
					text-align: left;
					border: 0;
					cursor: not-allowed;
					border-radius: 4px;
					padding: 0 12px;
					box-shadow: none;
					outline: none;
					color: #999;
					width: 100%;
					font-size: 16px;
					height: 40px;
				}
				.el-input-number /deep/ .el-input-number__decrease {
					display: none;
				}
				.el-input-number /deep/ .el-input-number__increase {
					display: none;
				}
				.el-select {
					width: 100%;
				}
				.el-select /deep/ .el-input__inner {
					border: 0 solid #000;
					border-radius: 0px;
					padding: 0 10px;
					box-shadow: none;
					outline: none;
					color: rgba(64, 158, 255, 1);
					width: 100%;
					font-size: 14px;
					height: 40px;
				}
				.el-select /deep/ .is-disabled .el-input__inner {
					border: 0;
					cursor: not-allowed;
					border-radius: 4px;
					padding: 0 10px;
					box-shadow: none;
					outline: none;
					color: #999;
					background: #eee;
					width: 100%;
					font-size: 14px;
					height: 40px;
				}
				.el-date-editor {
					width: 100%;
				}
				.el-date-editor /deep/ .el-input__inner {
					border: 0 solid #000;
					border-radius: 0px;
					padding: 0 10px 0 30px;
					box-shadow: none;
					outline: none;
					color: #666;
					width: 100%;
					font-size: 16px;
					height: 40px;
				}
				.el-date-editor /deep/ .el-input__inner[readonly="readonly"] {
					border: 0;
					cursor: not-allowed;
					border-radius: 4px;
					padding: 0 10px 0 30px;
					box-shadow: none;
					outline: none;
					color: #999;
					background: #eee;
					width: 100%;
					font-size: 16px;
					height: 40px;
				}
				/deep/ .el-upload--picture-card {
					background: transparent;
					border: 0;
					border-radius: 0;
					width: auto;
					height: auto;
					line-height: initial;
					vertical-align: middle;
				}
				/deep/ .upload .upload-img {
					border: 1px solid #eee;
					cursor: pointer;
					border-radius: 0px;
					color: #999;
					width: 80px;
					font-size: 26px;
					line-height: 80px;
					text-align: center;
					height: 80px;
				}
				/deep/ .el-upload-list .el-upload-list__item {
					border: 1px solid #eee;
					cursor: pointer;
					border-radius: 0px;
					color: #999;
					width: 80px;
					font-size: 26px;
					line-height: 80px;
					text-align: center;
					height: 80px;
					font-size: 14px;
					line-height: 1.8;
				}
				/deep/ .el-upload .el-icon-plus {
					border: 1px solid #eee;
					cursor: pointer;
					border-radius: 0px;
					color: #999;
					width: 80px;
					font-size: 26px;
					line-height: 80px;
					text-align: center;
					height: 80px;
				}
				/deep/ .el-upload__tip {
					color: #666;
					font-size: 16px;
				}
				.el-textarea /deep/ .el-textarea__inner {
					border: 0 solid #000;
					border-radius: 0px;
					padding: 12px;
					box-shadow: none;
					outline: none;
					color: #666;
					width: 100%;
					font-size: 16px;
					height: auto;
				}
				.el-textarea /deep/ .el-textarea__inner[readonly="readonly"] {
					border: 0;
					cursor: not-allowed;
					border-radius: 4px;
					padding: 12px;
					box-shadow: none;
					outline: none;
					color: #999;
					width: 100%;
					font-size: 16px;
					height: auto;
				}
				/deep/ .el-input__inner::placeholder {
					color: #123;
					font-size: 16px;
				}
				/deep/ textarea::placeholder {
					color: #123;
					font-size: 16px;
				}
				.editor {
					background-color: #fff;
					border-radius: 0;
					padding: 0;
					box-shadow: none;
					margin: 0;
					width: 100%;
					border-color: #ccc;
					border-width: 0;
					border-style: solid;
					height: auto;
				}
				.editor /deep/.ql-toolbar {
					border: 1px solid #eee;
					background: none;
					border-width: 1px 1px 0;
				}
				.editor /deep/.ql-container {
					border: 1px solid #eee;
					background: none;
					min-height: 180px;
				}
				.editor /deep/.ql-container .ql-blank::before {
					color: #999;
				}
				.upload-img {
					object-fit: cover;
					width: 120px;
					height: 120px;
				}
				.viewBtn {
					border: 0;
					cursor: pointer;
					padding: 0 20px;
					margin: 0;
					color: #fff;
					display: inline-block;
					font-size: 14px;
					line-height: 34px;
					border-radius: 4px;
					outline: none;
					background: #09855F;
					width: auto;
					height: 34px;
				}
				.viewBtn:hover {
					opacity: 0.7;
				}
				.unviewBtn {
					border: 0;
					cursor: pointer;
					padding: 0 20px;
					margin: 0;
					color: #666;
					display: inline-block;
					font-size: 14px;
					line-height: 34px;
					border-radius: 4px;
					outline: none;
					background: #ddd;
					width: auto;
					height: 34px;
				}
				.unviewBtn:hover {
					opacity: 0.8;
				}
			}
			.add-btn-item {
				padding: 0;
				margin: 20px auto;
				width: 100%;
				text-align: center;
				.submitBtn {
					border: 1px solid #09855F;
					cursor: pointer;
					border-radius: 20px;
					padding: 0 15px;
					margin: 0 20px 0 0;
					outline: none;
					background: #09855F;
					display: inline-block;
					width: auto;
					font-size: 14px;
					line-height: 40px;
					height: 40px;
					.icon {
						color: #fff;
					}
					.text {
						color: #fff;
						font-size: 16px;
					}
				}
				.submitBtn:hover {
					opacity: 0.7;
					.icon {
						color: #000;
					}
					.text {
						color: #000;
					}
				}
				.closeBtn {
					border: 1px solid #000;
					cursor: pointer;
					border-radius: 20px;
					padding: 0 15px;
					margin: 0 20px 0 0;
					outline: none;
					background: none;
					display: inline-block;
					width: auto;
					font-size: 14px;
					line-height: 40px;
					height: 40px;
					.icon {
						color: #000;
						font-size: 18px;
					}
					.text {
						color: #000;
						font-size: 16px;
					}
				}
				.closeBtn:hover {
					opacity: 0.7;
					.icon {
					}
					.text {
					}
				}
			}
		}
	}
	.el-date-editor.el-input {
		width: auto;
	}
</style>
