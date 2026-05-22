package com.entity.view;

import com.entity.TixianshenqingEntity;

import com.baomidou.mybatisplus.annotations.TableName;
import org.springframework.beans.BeanUtils;
import org.springframework.beans.BeansException;
import java.math.BigDecimal;

import java.io.Serializable;
import com.utils.EncryptUtil;
 

/**
 * 提现申请
 * 后端返回视图实体辅助类   
 * （通常后端关联的表或者自定义的字段需要返回使用）
 * @author 
 * @email 
 * @date 2026-02-20 18:58:19
 */
@TableName("tixianshenqing")
public class TixianshenqingView  extends TixianshenqingEntity implements Serializable {
	private static final long serialVersionUID = 1L;

	public TixianshenqingView(){
	}
 
 	public TixianshenqingView(TixianshenqingEntity tixianshenqingEntity){
 	try {
			BeanUtils.copyProperties(this, tixianshenqingEntity);
		} catch (BeansException e) {
			// TODO Auto-generated catch block
			e.printStackTrace();
		}
 		
	}


}
