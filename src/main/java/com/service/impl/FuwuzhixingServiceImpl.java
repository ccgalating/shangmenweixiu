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


import com.dao.FuwuzhixingDao;
import com.entity.FuwuzhixingEntity;
import com.service.FuwuzhixingService;
import com.entity.vo.FuwuzhixingVO;
import com.entity.view.FuwuzhixingView;

@Service("fuwuzhixingService")
public class FuwuzhixingServiceImpl extends ServiceImpl<FuwuzhixingDao, FuwuzhixingEntity> implements FuwuzhixingService {
	
	
    @Override
    public PageUtils queryPage(Map<String, Object> params) {
        Page<FuwuzhixingEntity> page = this.selectPage(
                new Query<FuwuzhixingEntity>(params).getPage(),
                new EntityWrapper<FuwuzhixingEntity>()
        );
        return new PageUtils(page);
    }
    
    @Override
	public PageUtils queryPage(Map<String, Object> params, Wrapper<FuwuzhixingEntity> wrapper) {
		  Page<FuwuzhixingView> page =new Query<FuwuzhixingView>(params).getPage();
	        page.setRecords(baseMapper.selectListView(page,wrapper));
	    	PageUtils pageUtil = new PageUtils(page);
	    	return pageUtil;
 	}

    
    @Override
	public List<FuwuzhixingVO> selectListVO(Wrapper<FuwuzhixingEntity> wrapper) {
 		return baseMapper.selectListVO(wrapper);
	}
	
	@Override
	public FuwuzhixingVO selectVO(Wrapper<FuwuzhixingEntity> wrapper) {
 		return baseMapper.selectVO(wrapper);
	}
	
	@Override
	public List<FuwuzhixingView> selectListView(Wrapper<FuwuzhixingEntity> wrapper) {
		return baseMapper.selectListView(wrapper);
	}

	@Override
	public FuwuzhixingView selectView(Wrapper<FuwuzhixingEntity> wrapper) {
		return baseMapper.selectView(wrapper);
	}


}
