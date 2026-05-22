package com.service;

import com.baomidou.mybatisplus.mapper.Wrapper;
import com.baomidou.mybatisplus.service.IService;
import com.utils.PageUtils;
import com.entity.TixianshenqingEntity;
import java.util.List;
import java.util.Map;
import com.entity.vo.TixianshenqingVO;
import org.apache.ibatis.annotations.Param;
import com.entity.view.TixianshenqingView;


/**
 * 提现申请
 *
 * @author 
 * @email 
 * @date 2026-02-20 18:58:19
 */
public interface TixianshenqingService extends IService<TixianshenqingEntity> {

    PageUtils queryPage(Map<String, Object> params);
    
   	List<TixianshenqingVO> selectListVO(Wrapper<TixianshenqingEntity> wrapper);
   	
   	TixianshenqingVO selectVO(@Param("ew") Wrapper<TixianshenqingEntity> wrapper);
   	
   	List<TixianshenqingView> selectListView(Wrapper<TixianshenqingEntity> wrapper);
   	
   	TixianshenqingView selectView(@Param("ew") Wrapper<TixianshenqingEntity> wrapper);
   	
   	PageUtils queryPage(Map<String, Object> params,Wrapper<TixianshenqingEntity> wrapper);

   	

}

