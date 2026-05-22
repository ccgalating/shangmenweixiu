package com.dao;

import com.entity.DiscussweixiuxiangmuEntity;
import com.baomidou.mybatisplus.mapper.BaseMapper;
import java.util.List;
import java.util.Map;
import com.baomidou.mybatisplus.mapper.Wrapper;
import com.baomidou.mybatisplus.plugins.pagination.Pagination;

import org.apache.ibatis.annotations.Param;
import com.entity.vo.DiscussweixiuxiangmuVO;
import com.entity.view.DiscussweixiuxiangmuView;


/**
 * 维修项目评论
 * 
 * @author 
 * @email 
 * @date 2026-02-20 18:58:20
 */
public interface DiscussweixiuxiangmuDao extends BaseMapper<DiscussweixiuxiangmuEntity> {
	
	List<DiscussweixiuxiangmuVO> selectListVO(@Param("ew") Wrapper<DiscussweixiuxiangmuEntity> wrapper);
	
	DiscussweixiuxiangmuVO selectVO(@Param("ew") Wrapper<DiscussweixiuxiangmuEntity> wrapper);
	
	List<DiscussweixiuxiangmuView> selectListView(@Param("ew") Wrapper<DiscussweixiuxiangmuEntity> wrapper);

	List<DiscussweixiuxiangmuView> selectListView(Pagination page,@Param("ew") Wrapper<DiscussweixiuxiangmuEntity> wrapper);

	
	DiscussweixiuxiangmuView selectView(@Param("ew") Wrapper<DiscussweixiuxiangmuEntity> wrapper);
	

}
