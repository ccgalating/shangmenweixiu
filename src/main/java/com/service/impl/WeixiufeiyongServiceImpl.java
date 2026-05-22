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


import com.dao.WeixiufeiyongDao;
import com.entity.WeixiufeiyongEntity;
import com.service.WeixiufeiyongService;
import com.entity.vo.WeixiufeiyongVO;
import com.entity.view.WeixiufeiyongView;

@Service("weixiufeiyongService")
public class WeixiufeiyongServiceImpl extends ServiceImpl<WeixiufeiyongDao, WeixiufeiyongEntity> implements WeixiufeiyongService {
	
	
    @Override
    public PageUtils queryPage(Map<String, Object> params) {
        Page<WeixiufeiyongEntity> page = this.selectPage(
                new Query<WeixiufeiyongEntity>(params).getPage(),
                new EntityWrapper<WeixiufeiyongEntity>()
        );
        return new PageUtils(page);
    }
    
    @Override
	public PageUtils queryPage(Map<String, Object> params, Wrapper<WeixiufeiyongEntity> wrapper) {
		  Page<WeixiufeiyongView> page =new Query<WeixiufeiyongView>(params).getPage();
	        page.setRecords(baseMapper.selectListView(page,wrapper));
	    	PageUtils pageUtil = new PageUtils(page);
	    	return pageUtil;
 	}

    
    @Override
	public List<WeixiufeiyongVO> selectListVO(Wrapper<WeixiufeiyongEntity> wrapper) {
 		return baseMapper.selectListVO(wrapper);
	}
	
	@Override
	public WeixiufeiyongVO selectVO(Wrapper<WeixiufeiyongEntity> wrapper) {
 		return baseMapper.selectVO(wrapper);
	}
	
	@Override
	public List<WeixiufeiyongView> selectListView(Wrapper<WeixiufeiyongEntity> wrapper) {
		return baseMapper.selectListView(wrapper);
	}

	@Override
	public WeixiufeiyongView selectView(Wrapper<WeixiufeiyongEntity> wrapper) {
		return baseMapper.selectView(wrapper);
	}


}
