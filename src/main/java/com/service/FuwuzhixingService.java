package com.service;

import com.baomidou.mybatisplus.mapper.Wrapper;
import com.baomidou.mybatisplus.service.IService;
import com.utils.PageUtils;
import com.entity.FuwuzhixingEntity;
import java.util.List;
import java.util.Map;
import com.entity.vo.FuwuzhixingVO;
import org.apache.ibatis.annotations.Param;
import com.entity.view.FuwuzhixingView;


/**
 * 服务执行
 *
 * @author 
 * @email 
 * @date 2026-02-20 18:58:18
 */
public interface FuwuzhixingService extends IService<FuwuzhixingEntity> {

    PageUtils queryPage(Map<String, Object> params);
    
   	List<FuwuzhixingVO> selectListVO(Wrapper<FuwuzhixingEntity> wrapper);
   	
   	FuwuzhixingVO selectVO(@Param("ew") Wrapper<FuwuzhixingEntity> wrapper);
   	
   	List<FuwuzhixingView> selectListView(Wrapper<FuwuzhixingEntity> wrapper);
   	
   	FuwuzhixingView selectView(@Param("ew") Wrapper<FuwuzhixingEntity> wrapper);
   	
   	PageUtils queryPage(Map<String, Object> params,Wrapper<FuwuzhixingEntity> wrapper);

   	

}

