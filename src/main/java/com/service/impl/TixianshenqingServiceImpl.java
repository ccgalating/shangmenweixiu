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


import com.dao.TixianshenqingDao;
import com.entity.TixianshenqingEntity;
import com.service.TixianshenqingService;
import com.entity.vo.TixianshenqingVO;
import com.entity.view.TixianshenqingView;

@Service("tixianshenqingService")
public class TixianshenqingServiceImpl extends ServiceImpl<TixianshenqingDao, TixianshenqingEntity> implements TixianshenqingService {
	
	
    @Override
    public PageUtils queryPage(Map<String, Object> params) {
        Page<TixianshenqingEntity> page = this.selectPage(
                new Query<TixianshenqingEntity>(params).getPage(),
                new EntityWrapper<TixianshenqingEntity>()
        );
        return new PageUtils(page);
    }
    
    @Override
	public PageUtils queryPage(Map<String, Object> params, Wrapper<TixianshenqingEntity> wrapper) {
		  Page<TixianshenqingView> page =new Query<TixianshenqingView>(params).getPage();
	        page.setRecords(baseMapper.selectListView(page,wrapper));
	    	PageUtils pageUtil = new PageUtils(page);
	    	return pageUtil;
 	}

    
    @Override
	public List<TixianshenqingVO> selectListVO(Wrapper<TixianshenqingEntity> wrapper) {
 		return baseMapper.selectListVO(wrapper);
	}
	
	@Override
	public TixianshenqingVO selectVO(Wrapper<TixianshenqingEntity> wrapper) {
 		return baseMapper.selectVO(wrapper);
	}
	
	@Override
	public List<TixianshenqingView> selectListView(Wrapper<TixianshenqingEntity> wrapper) {
		return baseMapper.selectListView(wrapper);
	}

	@Override
	public TixianshenqingView selectView(Wrapper<TixianshenqingEntity> wrapper) {
		return baseMapper.selectView(wrapper);
	}


}
