package com.dao;

import com.entity.ChangyongdizhiEntity;
import com.baomidou.mybatisplus.mapper.BaseMapper;
import java.util.List;
import java.util.Map;
import com.baomidou.mybatisplus.mapper.Wrapper;
import com.baomidou.mybatisplus.plugins.pagination.Pagination;

import org.apache.ibatis.annotations.Param;
import com.entity.vo.ChangyongdizhiVO;
import com.entity.view.ChangyongdizhiView;


/**
 * 常用地址
 * 
 * @author 
 * @email 
 * @date 2026-02-20 18:58:17
 */
public interface ChangyongdizhiDao extends BaseMapper<ChangyongdizhiEntity> {
	
	List<ChangyongdizhiVO> selectListVO(@Param("ew") Wrapper<ChangyongdizhiEntity> wrapper);
	
	ChangyongdizhiVO selectVO(@Param("ew") Wrapper<ChangyongdizhiEntity> wrapper);
	
	List<ChangyongdizhiView> selectListView(@Param("ew") Wrapper<ChangyongdizhiEntity> wrapper);

	List<ChangyongdizhiView> selectListView(Pagination page,@Param("ew") Wrapper<ChangyongdizhiEntity> wrapper);

	
	ChangyongdizhiView selectView(@Param("ew") Wrapper<ChangyongdizhiEntity> wrapper);
	

}
