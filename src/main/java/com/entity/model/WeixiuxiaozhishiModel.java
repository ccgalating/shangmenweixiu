package com.entity.model;

import com.entity.WeixiuxiaozhishiEntity;

import com.baomidou.mybatisplus.annotations.TableName;
import java.util.Date;
import org.springframework.format.annotation.DateTimeFormat;

import com.fasterxml.jackson.annotation.JsonFormat;
import java.io.Serializable;
 

/**
 * 维修小知识
 * 接收传参的实体类  
 *（实际开发中配合移动端接口开发手动去掉些没用的字段， 后端一般用entity就够用了） 
 * 取自ModelAndView 的model名称
 * @author 
 * @email 
 * @date 2026-02-20 18:58:19
 */
public class WeixiuxiaozhishiModel  implements Serializable {
	private static final long serialVersionUID = 1L;

	 			
	/**
	 * 封面
	 */
	
	private String fengmian;
		
	/**
	 * 故障类型
	 */
	
	private String guzhangleixing;
		
	/**
	 * 注意事项
	 */
	
	private String zhuyishixiang;
		
	/**
	 * 维修步骤
	 */
	
	private String weixiubuzhou;
		
	/**
	 * 维护措施
	 */
	
	private String weihucuoshi;
		
	/**
	 * 知识详情
	 */
	
	private String zhishixiangqing;
		
	/**
	 * 赞
	 */
	
	private Integer thumbsupnum;
		
	/**
	 * 踩
	 */
	
	private Integer crazilynum;
		
	/**
	 * 收藏数
	 */
	
	private Integer storeupnum;
				
	
	/**
	 * 设置：封面
	 */
	 
	public void setFengmian(String fengmian) {
		this.fengmian = fengmian;
	}
	
	/**
	 * 获取：封面
	 */
	public String getFengmian() {
		return fengmian;
	}
				
	
	/**
	 * 设置：故障类型
	 */
	 
	public void setGuzhangleixing(String guzhangleixing) {
		this.guzhangleixing = guzhangleixing;
	}
	
	/**
	 * 获取：故障类型
	 */
	public String getGuzhangleixing() {
		return guzhangleixing;
	}
				
	
	/**
	 * 设置：注意事项
	 */
	 
	public void setZhuyishixiang(String zhuyishixiang) {
		this.zhuyishixiang = zhuyishixiang;
	}
	
	/**
	 * 获取：注意事项
	 */
	public String getZhuyishixiang() {
		return zhuyishixiang;
	}
				
	
	/**
	 * 设置：维修步骤
	 */
	 
	public void setWeixiubuzhou(String weixiubuzhou) {
		this.weixiubuzhou = weixiubuzhou;
	}
	
	/**
	 * 获取：维修步骤
	 */
	public String getWeixiubuzhou() {
		return weixiubuzhou;
	}
				
	
	/**
	 * 设置：维护措施
	 */
	 
	public void setWeihucuoshi(String weihucuoshi) {
		this.weihucuoshi = weihucuoshi;
	}
	
	/**
	 * 获取：维护措施
	 */
	public String getWeihucuoshi() {
		return weihucuoshi;
	}
				
	
	/**
	 * 设置：知识详情
	 */
	 
	public void setZhishixiangqing(String zhishixiangqing) {
		this.zhishixiangqing = zhishixiangqing;
	}
	
	/**
	 * 获取：知识详情
	 */
	public String getZhishixiangqing() {
		return zhishixiangqing;
	}
				
	
	/**
	 * 设置：赞
	 */
	 
	public void setThumbsupnum(Integer thumbsupnum) {
		this.thumbsupnum = thumbsupnum;
	}
	
	/**
	 * 获取：赞
	 */
	public Integer getThumbsupnum() {
		return thumbsupnum;
	}
				
	
	/**
	 * 设置：踩
	 */
	 
	public void setCrazilynum(Integer crazilynum) {
		this.crazilynum = crazilynum;
	}
	
	/**
	 * 获取：踩
	 */
	public Integer getCrazilynum() {
		return crazilynum;
	}
				
	
	/**
	 * 设置：收藏数
	 */
	 
	public void setStoreupnum(Integer storeupnum) {
		this.storeupnum = storeupnum;
	}
	
	/**
	 * 获取：收藏数
	 */
	public Integer getStoreupnum() {
		return storeupnum;
	}
			
}
