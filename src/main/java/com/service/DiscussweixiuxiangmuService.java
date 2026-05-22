package com.service;

import com.baomidou.mybatisplus.mapper.Wrapper;
import com.baomidou.mybatisplus.service.IService;
import com.utils.PageUtils;
import com.entity.DiscussweixiuxiangmuEntity;
import java.util.List;
import java.util.Map;
import com.entity.vo.DiscussweixiuxiangmuVO;
import org.apache.ibatis.annotations.Param;
import com.entity.view.DiscussweixiuxiangmuView;


/**
 * 维修项目评论
 *
 * @author 
 * @email 
 * @date 2026-02-20 18:58:20
 */
public interface DiscussweixiuxiangmuService extends IService<DiscussweixiuxiangmuEntity> {

    PageUtils queryPage(Map<String, Object> params);
    
   	List<DiscussweixiuxiangmuVO> selectListVO(Wrapper<DiscussweixiuxiangmuEntity> wrapper);
   	
   	DiscussweixiuxiangmuVO selectVO(@Param("ew") Wrapper<DiscussweixiuxiangmuEntity> wrapper);
   	
   	List<DiscussweixiuxiangmuView> selectListView(Wrapper<DiscussweixiuxiangmuEntity> wrapper);
   	
   	DiscussweixiuxiangmuView selectView(@Param("ew") Wrapper<DiscussweixiuxiangmuEntity> wrapper);
   	
   	PageUtils queryPage(Map<String, Object> params,Wrapper<DiscussweixiuxiangmuEntity> wrapper);

   	

}

