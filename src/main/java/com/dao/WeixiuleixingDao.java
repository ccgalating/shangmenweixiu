package com.dao;

import com.entity.WeixiuleixingEntity;
import com.baomidou.mybatisplus.mapper.BaseMapper;
import java.util.List;
import java.util.Map;
import com.baomidou.mybatisplus.mapper.Wrapper;
import com.baomidou.mybatisplus.plugins.pagination.Pagination;

import org.apache.ibatis.annotations.Param;
import com.entity.vo.WeixiuleixingVO;
import com.entity.view.WeixiuleixingView;


/**
 * 维修类型
 * 
 * @author 
 * @email 
 * @date 2026-02-20 18:58:18
 */
public interface WeixiuleixingDao extends BaseMapper<WeixiuleixingEntity> {
	
	List<WeixiuleixingVO> selectListVO(@Param("ew") Wrapper<WeixiuleixingEntity> wrapper);
	
	WeixiuleixingVO selectVO(@Param("ew") Wrapper<WeixiuleixingEntity> wrapper);
	
	List<WeixiuleixingView> selectListView(@Param("ew") Wrapper<WeixiuleixingEntity> wrapper);

	List<WeixiuleixingView> selectListView(Pagination page,@Param("ew") Wrapper<WeixiuleixingEntity> wrapper);

	
	WeixiuleixingView selectView(@Param("ew") Wrapper<WeixiuleixingEntity> wrapper);
	

}
