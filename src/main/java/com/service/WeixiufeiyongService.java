package com.service;

import com.baomidou.mybatisplus.mapper.Wrapper;
import com.baomidou.mybatisplus.service.IService;
import com.utils.PageUtils;
import com.entity.WeixiufeiyongEntity;
import java.util.List;
import java.util.Map;
import com.entity.vo.WeixiufeiyongVO;
import org.apache.ibatis.annotations.Param;
import com.entity.view.WeixiufeiyongView;


/**
 * 维修费用
 *
 * @author 
 * @email 
 * @date 2026-02-20 18:58:18
 */
public interface WeixiufeiyongService extends IService<WeixiufeiyongEntity> {

    PageUtils queryPage(Map<String, Object> params);
    
   	List<WeixiufeiyongVO> selectListVO(Wrapper<WeixiufeiyongEntity> wrapper);
   	
   	WeixiufeiyongVO selectVO(@Param("ew") Wrapper<WeixiufeiyongEntity> wrapper);
   	
   	List<WeixiufeiyongView> selectListView(Wrapper<WeixiufeiyongEntity> wrapper);
   	
   	WeixiufeiyongView selectView(@Param("ew") Wrapper<WeixiufeiyongEntity> wrapper);
   	
   	PageUtils queryPage(Map<String, Object> params,Wrapper<WeixiufeiyongEntity> wrapper);

   	

}

