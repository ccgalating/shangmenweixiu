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


import com.dao.DiscussweixiuxiangmuDao;
import com.entity.DiscussweixiuxiangmuEntity;
import com.service.DiscussweixiuxiangmuService;
import com.entity.vo.DiscussweixiuxiangmuVO;
import com.entity.view.DiscussweixiuxiangmuView;

@Service("discussweixiuxiangmuService")
public class DiscussweixiuxiangmuServiceImpl extends ServiceImpl<DiscussweixiuxiangmuDao, DiscussweixiuxiangmuEntity> implements DiscussweixiuxiangmuService {
	
	
    @Override
    public PageUtils queryPage(Map<String, Object> params) {
        Page<DiscussweixiuxiangmuEntity> page = this.selectPage(
                new Query<DiscussweixiuxiangmuEntity>(params).getPage(),
                new EntityWrapper<DiscussweixiuxiangmuEntity>()
        );
        return new PageUtils(page);
    }
    
    @Override
	public PageUtils queryPage(Map<String, Object> params, Wrapper<DiscussweixiuxiangmuEntity> wrapper) {
		  Page<DiscussweixiuxiangmuView> page =new Query<DiscussweixiuxiangmuView>(params).getPage();
	        page.setRecords(baseMapper.selectListView(page,wrapper));
	    	PageUtils pageUtil = new PageUtils(page);
	    	return pageUtil;
 	}

    
    @Override
	public List<DiscussweixiuxiangmuVO> selectListVO(Wrapper<DiscussweixiuxiangmuEntity> wrapper) {
 		return baseMapper.selectListVO(wrapper);
	}
	
	@Override
	public DiscussweixiuxiangmuVO selectVO(Wrapper<DiscussweixiuxiangmuEntity> wrapper) {
 		return baseMapper.selectVO(wrapper);
	}
	
	@Override
	public List<DiscussweixiuxiangmuView> selectListView(Wrapper<DiscussweixiuxiangmuEntity> wrapper) {
		return baseMapper.selectListView(wrapper);
	}

	@Override
	public DiscussweixiuxiangmuView selectView(Wrapper<DiscussweixiuxiangmuEntity> wrapper) {
		return baseMapper.selectView(wrapper);
	}


}
