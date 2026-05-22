package com.service.impl;

import org.springframework.stereotype.Service;
import java.util.Map;
import java.util.List;

import com.baomidou.mybatisplus.mapper.Wrapper;
import com.baomidou.mybatisplus.mapper.EntityWrapper;
import com.baomidou.mybatisplus.plugins.Page;
import com.baomidou.mybatisplus.service.impl.ServiceImpl;
import com.utils.PageUtils;
import com.utils.Query;


import com.dao.ChangyongdizhiDao;
import com.entity.ChangyongdizhiEntity;
import com.service.ChangyongdizhiService;
import com.entity.vo.ChangyongdizhiVO;
import com.entity.view.ChangyongdizhiView;

@Service("changyongdizhiService")
public class ChangyongdizhiServiceImpl extends ServiceImpl<ChangyongdizhiDao, ChangyongdizhiEntity> implements ChangyongdizhiService {
	
	
    @Override
    public PageUtils queryPage(Map<String, Object> params) {
        Page<ChangyongdizhiEntity> page = this.selectPage(
                new Query<ChangyongdizhiEntity>(params).getPage(),
                new EntityWrapper<ChangyongdizhiEntity>()
        );
        return new PageUtils(page);
    }
    
    @Override
	public PageUtils queryPage(Map<String, Object> params, Wrapper<ChangyongdizhiEntity> wrapper) {
		  Page<ChangyongdizhiView> page =new Query<ChangyongdizhiView>(params).getPage();
	        page.setRecords(baseMapper.selectListView(page,wrapper));
	    	PageUtils pageUtil = new PageUtils(page);
	    	return pageUtil;
 	}

    
    @Override
	public List<ChangyongdizhiVO> selectListVO(Wrapper<ChangyongdizhiEntity> wrapper) {
 		return baseMapper.selectListVO(wrapper);
	}
	
	@Override
	public ChangyongdizhiVO selectVO(Wrapper<ChangyongdizhiEntity> wrapper) {
 		return baseMapper.selectVO(wrapper);
	}
	
	@Override
	public List<ChangyongdizhiView> selectListView(Wrapper<ChangyongdizhiEntity> wrapper) {
		return baseMapper.selectListView(wrapper);
	}

	@Override
	public ChangyongdizhiView selectView(Wrapper<ChangyongdizhiEntity> wrapper) {
		return baseMapper.selectView(wrapper);
	}


}
