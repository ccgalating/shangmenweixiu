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


import com.dao.WeixiuxiaozhishiDao;
import com.entity.WeixiuxiaozhishiEntity;
import com.service.WeixiuxiaozhishiService;
import com.entity.vo.WeixiuxiaozhishiVO;
import com.entity.view.WeixiuxiaozhishiView;

@Service("weixiuxiaozhishiService")
public class WeixiuxiaozhishiServiceImpl extends ServiceImpl<WeixiuxiaozhishiDao, WeixiuxiaozhishiEntity> implements WeixiuxiaozhishiService {
	
	
    @Override
    public PageUtils queryPage(Map<String, Object> params) {
        Page<WeixiuxiaozhishiEntity> page = this.selectPage(
                new Query<WeixiuxiaozhishiEntity>(params).getPage(),
                new EntityWrapper<WeixiuxiaozhishiEntity>()
        );
        return new PageUtils(page);
    }
    
    @Override
	public PageUtils queryPage(Map<String, Object> params, Wrapper<WeixiuxiaozhishiEntity> wrapper) {
		  Page<WeixiuxiaozhishiView> page =new Query<WeixiuxiaozhishiView>(params).getPage();
	        page.setRecords(baseMapper.selectListView(page,wrapper));
	    	PageUtils pageUtil = new PageUtils(page);
	    	return pageUtil;
 	}

    
    @Override
	public List<WeixiuxiaozhishiVO> selectListVO(Wrapper<WeixiuxiaozhishiEntity> wrapper) {
 		return baseMapper.selectListVO(wrapper);
	}
	
	@Override
	public WeixiuxiaozhishiVO selectVO(Wrapper<WeixiuxiaozhishiEntity> wrapper) {
 		return baseMapper.selectVO(wrapper);
	}
	
	@Override
	public List<WeixiuxiaozhishiView> selectListView(Wrapper<WeixiuxiaozhishiEntity> wrapper) {
		return baseMapper.selectListView(wrapper);
	}

	@Override
	public WeixiuxiaozhishiView selectView(Wrapper<WeixiuxiaozhishiEntity> wrapper) {
		return baseMapper.selectView(wrapper);
	}


}
