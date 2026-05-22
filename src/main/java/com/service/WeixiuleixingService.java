package com.service;

import com.baomidou.mybatisplus.mapper.Wrapper;
import com.baomidou.mybatisplus.service.IService;
import com.utils.PageUtils;
import com.entity.WeixiuleixingEntity;
import java.util.List;
import java.util.Map;
import com.entity.vo.WeixiuleixingVO;
import org.apache.ibatis.annotations.Param;
import com.entity.view.WeixiuleixingView;


/**
 * 维修类型
 *
 * @author 
 * @email 
 * @date 2026-02-20 18:58:18
 */
public interface WeixiuleixingService extends IService<WeixiuleixingEntity> {

    PageUtils queryPage(Map<String, Object> params);
    
   	List<WeixiuleixingVO> selectListVO(Wrapper<WeixiuleixingEntity> wrapper);
   	
   	WeixiuleixingVO selectVO(@Param("ew") Wrapper<WeixiuleixingEntity> wrapper);
   	
   	List<WeixiuleixingView> selectListView(Wrapper<WeixiuleixingEntity> wrapper);
   	
   	WeixiuleixingView selectView(@Param("ew") Wrapper<WeixiuleixingEntity> wrapper);
   	
   	PageUtils queryPage(Map<String, Object> params,Wrapper<WeixiuleixingEntity> wrapper);

   	

}

