package com.service;

import com.baomidou.mybatisplus.mapper.Wrapper;
import com.baomidou.mybatisplus.service.IService;
import com.utils.PageUtils;
import com.entity.WeixiujiedanEntity;
import java.util.List;
import java.util.Map;
import com.entity.vo.WeixiujiedanVO;
import org.apache.ibatis.annotations.Param;
import com.entity.view.WeixiujiedanView;


/**
 * 维修接单
 *
 * @author 
 * @email 
 * @date 2026-02-20 18:58:18
 */
public interface WeixiujiedanService extends IService<WeixiujiedanEntity> {

    PageUtils queryPage(Map<String, Object> params);
    
   	List<WeixiujiedanVO> selectListVO(Wrapper<WeixiujiedanEntity> wrapper);
   	
   	WeixiujiedanVO selectVO(@Param("ew") Wrapper<WeixiujiedanEntity> wrapper);
   	
   	List<WeixiujiedanView> selectListView(Wrapper<WeixiujiedanEntity> wrapper);
   	
   	WeixiujiedanView selectView(@Param("ew") Wrapper<WeixiujiedanEntity> wrapper);
   	
   	PageUtils queryPage(Map<String, Object> params,Wrapper<WeixiujiedanEntity> wrapper);

   	

    List<Map<String, Object>> selectValue(Map<String, Object> params,Wrapper<WeixiujiedanEntity> wrapper);

    List<Map<String, Object>> selectTimeStatValue(Map<String, Object> params,Wrapper<WeixiujiedanEntity> wrapper);

    List<Map<String, Object>> selectGroup(Map<String, Object> params,Wrapper<WeixiujiedanEntity> wrapper);



}

