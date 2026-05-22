package com.entity.view;

import com.entity.FuwujinduEntity;

import com.baomidou.mybatisplus.annotations.TableName;
import org.springframework.beans.BeanUtils;
import org.springframework.beans.BeansException;
import java.math.BigDecimal;

import java.io.Serializable;
import com.utils.EncryptUtil;
 

/**
 * 服务进度
 * 后端返回视图实体辅助类   
 * （通常后端关联的表或者自定义的字段需要返回使用）
 * @author 
 * @email 
 * @date 2026-02-20 18:58:18
 */
@TableName("fuwujindu")
public class FuwujinduView  extends FuwujinduEntity implements Serializable {
	private static final long serialVersionUID = 1L;

	public FuwujinduView(){
	}
 
 	public FuwujinduView(FuwujinduEntity fuwujinduEntity){
 	try {
			BeanUtils.copyProperties(this, fuwujinduEntity);
		} catch (BeansException e) {
			// TODO Auto-generated catch block
			e.printStackTrace();
		}
 		
	}


}
