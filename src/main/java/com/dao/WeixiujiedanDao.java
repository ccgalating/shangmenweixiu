package com.dao;

import com.entity.WeixiujiedanEntity;
import com.baomidou.mybatisplus.mapper.BaseMapper;
import java.util.List;
import java.util.Map;
import com.baomidou.mybatisplus.mapper.Wrapper;
import com.baomidou.mybatisplus.plugins.pagination.Pagination;

import org.apache.ibatis.annotations.Param;
import com.entity.vo.WeixiujiedanVO;
import com.entity.view.WeixiujiedanView;


/**
 * 维修接单
 * 
 * @author 
 * @email 
 * @date 2026-02-20 18:58:18
 */
public interface WeixiujiedanDao extends BaseMapper<WeixiujiedanEntity> {
	
	List<WeixiujiedanVO> selectListVO(@Param("ew") Wrapper<WeixiujiedanEntity> wrapper);
	
	WeixiujiedanVO selectVO(@Param("ew") Wrapper<WeixiujiedanEntity> wrapper);
	
	List<WeixiujiedanView> selectListView(@Param("ew") Wrapper<WeixiujiedanEntity> wrapper);

	List<WeixiujiedanView> selectListView(Pagination page,@Param("ew") Wrapper<WeixiujiedanEntity> wrapper);

	
	WeixiujiedanView selectView(@Param("ew") Wrapper<WeixiujiedanEntity> wrapper);
	

    List<Map<String, Object>> selectValue(@Param("params") Map<String, Object> params,@Param("ew") Wrapper<WeixiujiedanEntity> wrapper);

    List<Map<String, Object>> selectTimeStatValue(@Param("params") Map<String, Object> params,@Param("ew") Wrapper<WeixiujiedanEntity> wrapper);

    List<Map<String, Object>> selectGroup(@Param("params") Map<String, Object> params,@Param("ew") Wrapper<WeixiujiedanEntity> wrapper);



}
