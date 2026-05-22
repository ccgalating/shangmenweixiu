package com.service;

import com.baomidou.mybatisplus.mapper.Wrapper;
import com.baomidou.mybatisplus.service.IService;
import com.utils.PageUtils;
import com.entity.WeixiuxiaozhishiEntity;
import java.util.List;
import java.util.Map;
import com.entity.vo.WeixiuxiaozhishiVO;
import org.apache.ibatis.annotations.Param;
import com.entity.view.WeixiuxiaozhishiView;


/**
 * 维修小知识
 *
 * @author 
 * @email 
 * @date 2026-02-20 18:58:19
 */
public interface WeixiuxiaozhishiService extends IService<WeixiuxiaozhishiEntity> {

    PageUtils queryPage(Map<String, Object> params);
    
   	List<WeixiuxiaozhishiVO> selectListVO(Wrapper<WeixiuxiaozhishiEntity> wrapper);
   	
   	WeixiuxiaozhishiVO selectVO(@Param("ew") Wrapper<WeixiuxiaozhishiEntity> wrapper);
   	
   	List<WeixiuxiaozhishiView> selectListView(Wrapper<WeixiuxiaozhishiEntity> wrapper);
   	
   	WeixiuxiaozhishiView selectView(@Param("ew") Wrapper<WeixiuxiaozhishiEntity> wrapper);
   	
   	PageUtils queryPage(Map<String, Object> params,Wrapper<WeixiuxiaozhishiEntity> wrapper);

   	

}

