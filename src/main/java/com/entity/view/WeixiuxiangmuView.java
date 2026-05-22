package com.entity.view;

import com.entity.WeixiuxiangmuEntity;

import com.baomidou.mybatisplus.annotations.TableName;
import org.springframework.beans.BeanUtils;
import org.springframework.beans.BeansException;
import java.math.BigDecimal;

import java.io.Serializable;
import com.utils.EncryptUtil;
 

/**
 * 维修项目
 * 后端返回视图实体辅助类   
 * （通常后端关联的表或者自定义的字段需要返回使用）
 * @author 
 * @email 
 * @date 2026-02-20 18:58:18
 */
@TableName("weixiuxiangmu")
public class WeixiuxiangmuView  extends WeixiuxiangmuEntity implements Serializable {
	private static final long serialVersionUID = 1L;

	public WeixiuxiangmuView(){
	}
 
 	public WeixiuxiangmuView(WeixiuxiangmuEntity weixiuxiangmuEntity){
 	try {
			BeanUtils.copyProperties(this, weixiuxiangmuEntity);
		} catch (BeansException e) {
			// TODO Auto-generated catch block
			e.printStackTrace();
		}
 		
	}


}
