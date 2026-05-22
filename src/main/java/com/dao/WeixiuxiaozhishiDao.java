package com.dao;

import com.entity.WeixiuxiaozhishiEntity;
import com.baomidou.mybatisplus.mapper.BaseMapper;
import java.util.List;
import java.util.Map;
import com.baomidou.mybatisplus.mapper.Wrapper;
import com.baomidou.mybatisplus.plugins.pagination.Pagination;

import org.apache.ibatis.annotations.Param;
import com.entity.vo.WeixiuxiaozhishiVO;
import com.entity.view.WeixiuxiaozhishiView;


/**
 * 维修小知识
 * 
 * @author 
 * @email 
 * @date 2026-02-20 18:58:19
 */
public interface WeixiuxiaozhishiDao extends BaseMapper<WeixiuxiaozhishiEntity> {
	
	List<WeixiuxiaozhishiVO> selectListVO(@Param("ew") Wrapper<WeixiuxiaozhishiEntity> wrapper);
	
	WeixiuxiaozhishiVO selectVO(@Param("ew") Wrapper<WeixiuxiaozhishiEntity> wrapper);
	
	List<WeixiuxiaozhishiView> selectListView(@Param("ew") Wrapper<WeixiuxiaozhishiEntity> wrapper);

	List<WeixiuxiaozhishiView> selectListView(Pagination page,@Param("ew") Wrapper<WeixiuxiaozhishiEntity> wrapper);

	
	WeixiuxiaozhishiView selectView(@Param("ew") Wrapper<WeixiuxiaozhishiEntity> wrapper);
	

}
