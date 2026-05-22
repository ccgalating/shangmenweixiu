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


import com.dao.WeixiujiedanDao;
import com.entity.WeixiujiedanEntity;
import com.service.WeixiujiedanService;
import com.entity.vo.WeixiujiedanVO;
import com.entity.view.WeixiujiedanView;

@Service("weixiujiedanService")
public class WeixiujiedanServiceImpl extends ServiceImpl<WeixiujiedanDao, WeixiujiedanEntity> implements WeixiujiedanService {
	
	
    @Override
    public PageUtils queryPage(Map<String, Object> params) {
        Page<WeixiujiedanEntity> page = this.selectPage(
                new Query<WeixiujiedanEntity>(params).getPage(),
                new EntityWrapper<WeixiujiedanEntity>()
        );
        return new PageUtils(page);
    }
    
    @Override
	public PageUtils queryPage(Map<String, Object> params, Wrapper<WeixiujiedanEntity> wrapper) {
		  Page<WeixiujiedanView> page =new Query<WeixiujiedanView>(params).getPage();
	        page.setRecords(baseMapper.selectListView(page,wrapper));
	    	PageUtils pageUtil = new PageUtils(page);
	    	return pageUtil;
 	}

    
    @Override
	public List<WeixiujiedanVO> selectListVO(Wrapper<WeixiujiedanEntity> wrapper) {
 		return baseMapper.selectListVO(wrapper);
	}
	
	@Override
	public WeixiujiedanVO selectVO(Wrapper<WeixiujiedanEntity> wrapper) {
 		return baseMapper.selectVO(wrapper);
	}
	
	@Override
	public List<WeixiujiedanView> selectListView(Wrapper<WeixiujiedanEntity> wrapper) {
		return baseMapper.selectListView(wrapper);
	}

	@Override
	public WeixiujiedanView selectView(Wrapper<WeixiujiedanEntity> wrapper) {
		return baseMapper.selectView(wrapper);
	}

    @Override
    public List<Map<String, Object>> selectValue(Map<String, Object> params, Wrapper<WeixiujiedanEntity> wrapper) {
        return baseMapper.selectValue(params, wrapper);
    }

    @Override
    public List<Map<String, Object>> selectTimeStatValue(Map<String, Object> params, Wrapper<WeixiujiedanEntity> wrapper) {
        return baseMapper.selectTimeStatValue(params, wrapper);
    }

    @Override
    public List<Map<String, Object>> selectGroup(Map<String, Object> params, Wrapper<WeixiujiedanEntity> wrapper) {
        return baseMapper.selectGroup(params, wrapper);
    }




}
