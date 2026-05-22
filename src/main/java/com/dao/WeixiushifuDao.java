package com.dao;

import com.entity.WeixiushifuEntity;
import com.baomidou.mybatisplus.mapper.BaseMapper;
import java.util.List;
import java.util.Map;
import com.baomidou.mybatisplus.mapper.Wrapper;
import com.baomidou.mybatisplus.plugins.pagination.Pagination;

import org.apache.ibatis.annotations.Param;
import com.entity.vo.WeixiushifuVO;
import com.entity.view.WeixiushifuView;


/**
 * 维修师傅
 * 
 * @author 
 * @email 
 * @date 2026-02-20 18:58:17
 */
public interface WeixiushifuDao extends BaseMapper<WeixiushifuEntity> {
	
	List<WeixiushifuVO> selectListVO(@Param("ew") Wrapper<WeixiushifuEntity> wrapper);
	
	WeixiushifuVO selectVO(@Param("ew") Wrapper<WeixiushifuEntity> wrapper);
	
	List<WeixiushifuView> selectListView(@Param("ew") Wrapper<WeixiushifuEntity> wrapper);

	List<WeixiushifuView> selectListView(Pagination page,@Param("ew") Wrapper<WeixiushifuEntity> wrapper);

	
	WeixiushifuView selectView(@Param("ew") Wrapper<WeixiushifuEntity> wrapper);
	

    List<Map<String, Object>> selectValue(@Param("params") Map<String, Object> params,@Param("ew") Wrapper<WeixiushifuEntity> wrapper);

    List<Map<String, Object>> selectTimeStatValue(@Param("params") Map<String, Object> params,@Param("ew") Wrapper<WeixiushifuEntity> wrapper);

    List<Map<String, Object>> selectGroup(@Param("params") Map<String, Object> params,@Param("ew") Wrapper<WeixiushifuEntity> wrapper);



}
