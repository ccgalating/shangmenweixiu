package com.controller;

import java.math.BigDecimal;
import java.text.SimpleDateFormat;
import java.text.ParseException;
import java.util.*;
import java.lang.*;
import java.math.*;
import com.utils.*;
import java.util.stream.Collectors;
import javax.servlet.http.HttpServletRequest;
import org.apache.commons.lang3.StringUtils;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.transaction.annotation.Transactional;
import org.springframework.format.annotation.DateTimeFormat;
import org.springframework.web.bind.annotation.PathVariable;
import org.springframework.web.bind.annotation.RequestBody;
import org.springframework.web.bind.annotation.RequestMapping;
import org.springframework.web.bind.annotation.RequestParam;
import org.springframework.web.bind.annotation.RestController;
import com.baomidou.mybatisplus.mapper.EntityWrapper;
import com.baomidou.mybatisplus.mapper.Wrapper;
import com.annotation.IgnoreAuth;
import com.annotation.SysLog;

import com.entity.WeixiufeiyongEntity;
import com.entity.view.WeixiufeiyongView;

import com.service.WeixiufeiyongService;
import com.utils.PageUtils;
import com.utils.R;
import com.utils.EncryptUtil;
import com.utils.MPUtil;
import com.utils.MapUtils;
import com.utils.CommonUtil;
import java.io.IOException;

/**
 * 维修费用
 * 后端接口
 * @author 
 * @email 
 * @date 2026-02-20 18:58:18
 */
@RestController
@RequestMapping("/weixiufeiyong")
public class WeixiufeiyongController {
    @Autowired
    private WeixiufeiyongService weixiufeiyongService;










    /**
     * 后台列表
     */
    @RequestMapping("/page")
    public R page(@RequestParam Map<String, Object> params,WeixiufeiyongEntity weixiufeiyong,
		HttpServletRequest request){
		String tableName = request.getSession().getAttribute("tableName").toString();
		if(tableName.equals("yonghu")) {
			weixiufeiyong.setYonghuming((String)request.getSession().getAttribute("username"));
		}
		if(tableName.equals("weixiushifu")) {
			weixiufeiyong.setWeixiugonghao((String)request.getSession().getAttribute("username"));
		}
        //设置查询条件
        EntityWrapper<WeixiufeiyongEntity> ew = new EntityWrapper<WeixiufeiyongEntity>();


        //查询结果
		PageUtils page = weixiufeiyongService.queryPage(params, MPUtil.sort(MPUtil.between(MPUtil.likeOrEq(ew, weixiufeiyong), params), params));
        Map<String, String> deSens = new HashMap<>();
        //给需要脱敏的字段脱敏
        DeSensUtil.desensitize(page,deSens);
        return R.ok().put("data", page);
    }


    /**
     * 前台列表
     */
    @RequestMapping("/list")
    public R list(@RequestParam Map<String, Object> params,WeixiufeiyongEntity weixiufeiyong,
                @RequestParam(required = false) @DateTimeFormat(pattern="yyyy-MM-dd HH:mm:ss") Date weixiushijianstart,
                @RequestParam(required = false) @DateTimeFormat(pattern="yyyy-MM-dd HH:mm:ss") Date weixiushijianend,
                @RequestParam(required = false) Double weixiufeiyongstart,
                @RequestParam(required = false) Double weixiufeiyongend,
                @RequestParam(required = false) Double peijianfeiyongstart,
                @RequestParam(required = false) Double peijianfeiyongend,
                @RequestParam(required = false) Double fuwufeistart,
                @RequestParam(required = false) Double fuwufeiend,
                @RequestParam(required = false) Double jiajifeistart,
                @RequestParam(required = false) Double jiajifeiend,
                @RequestParam(required = false) Double zongfeiyongstart,
                @RequestParam(required = false) Double zongfeiyongend,
		HttpServletRequest request){
        //设置查询条件
        EntityWrapper<WeixiufeiyongEntity> ew = new EntityWrapper<WeixiufeiyongEntity>();
        if(weixiushijianstart!=null) ew.ge("weixiushijian", weixiushijianstart);
        if(weixiushijianend!=null) ew.le("weixiushijian", weixiushijianend);
        if(weixiufeiyongstart!=null) ew.ge("weixiufeiyong", weixiufeiyongstart);
        if(weixiufeiyongend!=null) ew.le("weixiufeiyong", weixiufeiyongend);
        if(peijianfeiyongstart!=null) ew.ge("peijianfeiyong", peijianfeiyongstart);
        if(peijianfeiyongend!=null) ew.le("peijianfeiyong", peijianfeiyongend);
        if(fuwufeistart!=null) ew.ge("fuwufei", fuwufeistart);
        if(fuwufeiend!=null) ew.le("fuwufei", fuwufeiend);
        if(jiajifeistart!=null) ew.ge("jiajifei", jiajifeistart);
        if(jiajifeiend!=null) ew.le("jiajifei", jiajifeiend);
        if(zongfeiyongstart!=null) ew.ge("zongfeiyong", zongfeiyongstart);
        if(zongfeiyongend!=null) ew.le("zongfeiyong", zongfeiyongend);

        //查询结果
		PageUtils page = weixiufeiyongService.queryPage(params, MPUtil.sort(MPUtil.between(MPUtil.likeOrEq(ew, weixiufeiyong), params), params));
        Map<String, String> deSens = new HashMap<>();
        //给需要脱敏的字段脱敏
        DeSensUtil.desensitize(page,deSens);
        return R.ok().put("data", page);
    }




	/**
     * 列表
     */
    @RequestMapping("/lists")
    public R list( WeixiufeiyongEntity weixiufeiyong){
       	EntityWrapper<WeixiufeiyongEntity> ew = new EntityWrapper<WeixiufeiyongEntity>();
      	ew.allEq(MPUtil.allEQMapPre( weixiufeiyong, "weixiufeiyong"));
        return R.ok().put("data", weixiufeiyongService.selectListView(ew));
    }

	 /**
     * 查询
     */
    @RequestMapping("/query")
    public R query(WeixiufeiyongEntity weixiufeiyong){
        EntityWrapper< WeixiufeiyongEntity> ew = new EntityWrapper< WeixiufeiyongEntity>();
 		ew.allEq(MPUtil.allEQMapPre( weixiufeiyong, "weixiufeiyong"));
		WeixiufeiyongView weixiufeiyongView =  weixiufeiyongService.selectView(ew);
		return R.ok("查询维修费用成功").put("data", weixiufeiyongView);
    }

    /**
     * 后台详情
     */
    @RequestMapping("/info/{id}")
    public R info(@PathVariable("id") Long id){
        WeixiufeiyongEntity weixiufeiyong = weixiufeiyongService.selectById(id);
        Map<String, String> deSens = new HashMap<>();
        //给需要脱敏的字段脱敏
        DeSensUtil.desensitize(weixiufeiyong,deSens);
        return R.ok().put("data", weixiufeiyong);
    }

    /**
     * 前台详情
     */
    @RequestMapping("/detail/{id}")
    public R detail(@PathVariable("id") Long id){
        WeixiufeiyongEntity weixiufeiyong = weixiufeiyongService.selectById(id);
        Map<String, String> deSens = new HashMap<>();
        //给需要脱敏的字段脱敏
        DeSensUtil.desensitize(weixiufeiyong,deSens);
        return R.ok().put("data", weixiufeiyong);
    }




    /**
     * 后台保存
     */
    @RequestMapping("/save")
    @SysLog("新增维修费用")
    public R save(@RequestBody WeixiufeiyongEntity weixiufeiyong, HttpServletRequest request){
        //ValidatorUtils.validateEntity(weixiufeiyong);
        weixiufeiyongService.insert(weixiufeiyong);
        return R.ok().put("data",weixiufeiyong.getId());
    }

    /**
     * 前台保存
     */
    @SysLog("新增维修费用")
    @RequestMapping("/add")
    public R add(@RequestBody WeixiufeiyongEntity weixiufeiyong, HttpServletRequest request){
        //ValidatorUtils.validateEntity(weixiufeiyong);
        weixiufeiyongService.insert(weixiufeiyong);
        return R.ok().put("data",weixiufeiyong.getId());
    }





    /**
     * 修改
     */
    @RequestMapping("/update")
    @Transactional
    @SysLog("修改维修费用")
    public R update(@RequestBody WeixiufeiyongEntity weixiufeiyong, HttpServletRequest request){
        //ValidatorUtils.validateEntity(weixiufeiyong);
        //全部更新
        weixiufeiyongService.updateById(weixiufeiyong);
        return R.ok();
    }





    /**
     * 删除
     */
    @RequestMapping("/delete")
    @SysLog("删除维修费用")
    public R delete(@RequestBody Long[] ids){
        weixiufeiyongService.deleteBatchIds(Arrays.asList(ids));
        return R.ok();
    }










}
