package com.service;

import com.baomidou.mybatisplus.mapper.Wrapper;
import com.baomidou.mybatisplus.service.IService;
import com.utils.PageUtils;
import com.entity.ChangyongdizhiEntity;
import java.util.List;
import java.util.Map;
import com.entity.vo.ChangyongdizhiVO;
import org.apache.ibatis.annotations.Param;
import com.entity.view.ChangyongdizhiView;


/**
 * 常用地址
 *
 * @author 
 * @email 
 * @date 2026-02-20 18:58:17
 */
public interface ChangyongdizhiService extends IService<ChangyongdizhiEntity> {

    PageUtils queryPage(Map<String, Object> params);
    
   	List<ChangyongdizhiVO> selectListVO(Wrapper<ChangyongdizhiEntity> wrapper);
   	
   	ChangyongdizhiVO selectVO(@Param("ew") Wrapper<ChangyongdizhiEntity> wrapper);
   	
   	List<ChangyongdizhiView> selectListView(Wrapper<ChangyongdizhiEntity> wrapper);
   	
   	ChangyongdizhiView selectView(@Param("ew") Wrapper<ChangyongdizhiEntity> wrapper);
   	
   	PageUtils queryPage(Map<String, Object> params,Wrapper<ChangyongdizhiEntity> wrapper);

   	

}

