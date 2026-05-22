package com.entity;

import com.baomidou.mybatisplus.annotations.TableId;
import com.baomidou.mybatisplus.annotations.TableName;
import javax.validation.constraints.NotBlank;
import javax.validation.constraints.NotEmpty;
import javax.validation.constraints.NotNull;

import com.fasterxml.jackson.annotation.JsonIgnoreProperties;

import java.io.Serializable;
import java.util.Date;
import java.util.List;

import org.springframework.beans.BeanUtils;
import org.springframework.beans.BeansException;
import org.springframework.format.annotation.DateTimeFormat;
import com.fasterxml.jackson.annotation.JsonFormat;
import com.baomidou.mybatisplus.annotations.TableField;
import com.baomidou.mybatisplus.enums.FieldFill;
import com.baomidou.mybatisplus.enums.IdType;


/**
 * 维修小知识
 * 数据库通用操作实体类（普通增删改查）
 * @author 
 * @email 
 * @date 2026-02-20 18:58:19
 */
@TableName("weixiuxiaozhishi")
public class WeixiuxiaozhishiEntity<T> implements Serializable {
	private static final long serialVersionUID = 1L;


	public WeixiuxiaozhishiEntity() {
		
	}
	
	public WeixiuxiaozhishiEntity(T t) {
		try {
			BeanUtils.copyProperties(this, t);
		} catch (BeansException e) {
			// TODO Auto-generated catch block
			e.printStackTrace();
		}
	}

	
	/**
	 * 主键id
	 */
    @TableId(type = IdType.AUTO)
	private Long id;
	/**
	 * 知识标题
	 */
					
	private String zhishibiaoti;
	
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
	
	@JsonFormat(locale="zh", timezone="GMT+8", pattern="yyyy-MM-dd HH:mm:ss")
	@DateTimeFormat
	private Date addtime;

	public Date getAddtime() {
		return addtime;
	}
	public void setAddtime(Date addtime) {
		this.addtime = addtime;
	}
	public Long getId() {
		return id;
	}

	public void setId(Long id) {
		this.id = id;
	}
	/**
	 * 设置：知识标题
	 */
	public void setZhishibiaoti(String zhishibiaoti) {
		this.zhishibiaoti = zhishibiaoti;
	}
	/**
	 * 获取：知识标题
	 */
	public String getZhishibiaoti() {
		return zhishibiaoti;
	}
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
