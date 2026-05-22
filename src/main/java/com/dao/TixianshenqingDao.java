package com.dao;

import com.entity.TixianshenqingEntity;
import com.baomidou.mybatisplus.mapper.BaseMapper;
import java.util.List;
import java.util.Map;
import com.baomidou.mybatisplus.mapper.Wrapper;
import com.baomidou.mybatisplus.plugins.pagination.Pagination;

import org.apache.ibatis.annotations.Param;
import com.entity.vo.TixianshenqingVO;
import com.entity.view.TixianshenqingView;


/**
 * 提现申请
 * 
 * @author 
 * @email 
 * @date 2026-02-20 18:58:19
 */
public interface TixianshenqingDao extends BaseMapper<TixianshenqingEntity> {
	
	List<TixianshenqingVO> selectListVO(@Param("ew") Wrapper<TixianshenqingEntity> wrapper);
	
	TixianshenqingVO selectVO(@Param("ew") Wrapper<TixianshenqingEntity> wrapper);
	
	List<TixianshenqingView> selectListView(@Param("ew") Wrapper<TixianshenqingEntity> wrapper);

	List<TixianshenqingView> selectListView(Pagination page,@Param("ew") Wrapper<TixianshenqingEntity> wrapper);

	
	TixianshenqingView selectView(@Param("ew") Wrapper<TixianshenqingEntity> wrapper);
	

}
