package com.dao;

import com.entity.WeixiufeiyongEntity;
import com.baomidou.mybatisplus.mapper.BaseMapper;
import java.util.List;
import java.util.Map;
import com.baomidou.mybatisplus.mapper.Wrapper;
import com.baomidou.mybatisplus.plugins.pagination.Pagination;

import org.apache.ibatis.annotations.Param;
import com.entity.vo.WeixiufeiyongVO;
import com.entity.view.WeixiufeiyongView;


/**
 * 维修费用
 * 
 * @author 
 * @email 
 * @date 2026-02-20 18:58:18
 */
public interface WeixiufeiyongDao extends BaseMapper<WeixiufeiyongEntity> {
	
	List<WeixiufeiyongVO> selectListVO(@Param("ew") Wrapper<WeixiufeiyongEntity> wrapper);
	
	WeixiufeiyongVO selectVO(@Param("ew") Wrapper<WeixiufeiyongEntity> wrapper);
	
	List<WeixiufeiyongView> selectListView(@Param("ew") Wrapper<WeixiufeiyongEntity> wrapper);

	List<WeixiufeiyongView> selectListView(Pagination page,@Param("ew") Wrapper<WeixiufeiyongEntity> wrapper);

	
	WeixiufeiyongView selectView(@Param("ew") Wrapper<WeixiufeiyongEntity> wrapper);
	

}
