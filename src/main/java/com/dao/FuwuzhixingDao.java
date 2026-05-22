package com.dao;

import com.entity.FuwuzhixingEntity;
import com.baomidou.mybatisplus.mapper.BaseMapper;
import java.util.List;
import java.util.Map;
import com.baomidou.mybatisplus.mapper.Wrapper;
import com.baomidou.mybatisplus.plugins.pagination.Pagination;

import org.apache.ibatis.annotations.Param;
import com.entity.vo.FuwuzhixingVO;
import com.entity.view.FuwuzhixingView;


/**
 * 服务执行
 * 
 * @author 
 * @email 
 * @date 2026-02-20 18:58:18
 */
public interface FuwuzhixingDao extends BaseMapper<FuwuzhixingEntity> {
	
	List<FuwuzhixingVO> selectListVO(@Param("ew") Wrapper<FuwuzhixingEntity> wrapper);
	
	FuwuzhixingVO selectVO(@Param("ew") Wrapper<FuwuzhixingEntity> wrapper);
	
	List<FuwuzhixingView> selectListView(@Param("ew") Wrapper<FuwuzhixingEntity> wrapper);

	List<FuwuzhixingView> selectListView(Pagination page,@Param("ew") Wrapper<FuwuzhixingEntity> wrapper);

	
	FuwuzhixingView selectView(@Param("ew") Wrapper<FuwuzhixingEntity> wrapper);
	

}
