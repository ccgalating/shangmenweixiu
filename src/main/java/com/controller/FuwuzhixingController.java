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

import com.entity.FuwuzhixingEntity;
import com.entity.view.FuwuzhixingView;

import com.service.FuwuzhixingService;
import com.utils.PageUtils;
import com.utils.R;
import com.utils.EncryptUtil;
import com.utils.MPUtil;
import com.utils.MapUtils;
import com.utils.CommonUtil;
import java.io.IOException;

/**
 * 服务执行
 * 后端接口
 * @author 
 * @email 
 * @date 2026-02-20 18:58:18
 */
@RestController
@RequestMapping("/fuwuzhixing")
public class FuwuzhixingController {
    @Autowired
    private FuwuzhixingService fuwuzhixingService;










    /**
     * 后台列表
     */
    @RequestMapping("/page")
    public R page(@RequestParam Map<String, Object> params,FuwuzhixingEntity fuwuzhixing,
		HttpServletRequest request){
		String tableName = request.getSession().getAttribute("tableName").toString();
		if(tableName.equals("yonghu")) {
			fuwuzhixing.setYonghuming((String)request.getSession().getAttribute("username"));
		}
		if(tableName.equals("weixiushifu")) {
			fuwuzhixing.setWeixiugonghao((String)request.getSession().getAttribute("username"));
		}
        //设置查询条件
        EntityWrapper<FuwuzhixingEntity> ew = new EntityWrapper<FuwuzhixingEntity>();


        //查询结果
		PageUtils page = fuwuzhixingService.queryPage(params, MPUtil.sort(MPUtil.between(MPUtil.likeOrEq(ew, fuwuzhixing), params), params));
        Map<String, String> deSens = new HashMap<>();
        //给需要脱敏的字段脱敏
        DeSensUtil.desensitize(page,deSens);
        return R.ok().put("data", page);
    }


    /**
     * 前台列表
     */
    @RequestMapping("/list")
    public R list(@RequestParam Map<String, Object> params,FuwuzhixingEntity fuwuzhixing,
                @RequestParam(required = false) @DateTimeFormat(pattern="yyyy-MM-dd HH:mm:ss") Date weixiushijianstart,
                @RequestParam(required = false) @DateTimeFormat(pattern="yyyy-MM-dd HH:mm:ss") Date weixiushijianend,
		HttpServletRequest request){
        //设置查询条件
        EntityWrapper<FuwuzhixingEntity> ew = new EntityWrapper<FuwuzhixingEntity>();
        if(weixiushijianstart!=null) ew.ge("weixiushijian", weixiushijianstart);
        if(weixiushijianend!=null) ew.le("weixiushijian", weixiushijianend);

        //查询结果
		PageUtils page = fuwuzhixingService.queryPage(params, MPUtil.sort(MPUtil.between(MPUtil.likeOrEq(ew, fuwuzhixing), params), params));
        Map<String, String> deSens = new HashMap<>();
        //给需要脱敏的字段脱敏
        DeSensUtil.desensitize(page,deSens);
        return R.ok().put("data", page);
    }




	/**
     * 列表
     */
    @RequestMapping("/lists")
    public R list( FuwuzhixingEntity fuwuzhixing){
       	EntityWrapper<FuwuzhixingEntity> ew = new EntityWrapper<FuwuzhixingEntity>();
      	ew.allEq(MPUtil.allEQMapPre( fuwuzhixing, "fuwuzhixing"));
        return R.ok().put("data", fuwuzhixingService.selectListView(ew));
    }

	 /**
     * 查询
     */
    @RequestMapping("/query")
    public R query(FuwuzhixingEntity fuwuzhixing){
        EntityWrapper< FuwuzhixingEntity> ew = new EntityWrapper< FuwuzhixingEntity>();
 		ew.allEq(MPUtil.allEQMapPre( fuwuzhixing, "fuwuzhixing"));
		FuwuzhixingView fuwuzhixingView =  fuwuzhixingService.selectView(ew);
		return R.ok("查询服务执行成功").put("data", fuwuzhixingView);
    }

    /**
     * 后台详情
     */
    @RequestMapping("/info/{id}")
    public R info(@PathVariable("id") Long id){
        FuwuzhixingEntity fuwuzhixing = fuwuzhixingService.selectById(id);
        Map<String, String> deSens = new HashMap<>();
        //给需要脱敏的字段脱敏
        DeSensUtil.desensitize(fuwuzhixing,deSens);
        return R.ok().put("data", fuwuzhixing);
    }

    /**
     * 前台详情
     */
    @RequestMapping("/detail/{id}")
    public R detail(@PathVariable("id") Long id){
        FuwuzhixingEntity fuwuzhixing = fuwuzhixingService.selectById(id);
        Map<String, String> deSens = new HashMap<>();
        //给需要脱敏的字段脱敏
        DeSensUtil.desensitize(fuwuzhixing,deSens);
        return R.ok().put("data", fuwuzhixing);
    }




    /**
     * 后台保存
     */
    @RequestMapping("/save")
    @SysLog("新增服务执行")
    public R save(@RequestBody FuwuzhixingEntity fuwuzhixing, HttpServletRequest request){
        //ValidatorUtils.validateEntity(fuwuzhixing);
        fuwuzhixingService.insert(fuwuzhixing);
        return R.ok().put("data",fuwuzhixing.getId());
    }

    /**
     * 前台保存
     */
    @SysLog("新增服务执行")
    @RequestMapping("/add")
    public R add(@RequestBody FuwuzhixingEntity fuwuzhixing, HttpServletRequest request){
        //ValidatorUtils.validateEntity(fuwuzhixing);
        fuwuzhixingService.insert(fuwuzhixing);
        return R.ok().put("data",fuwuzhixing.getId());
    }





    /**
     * 修改
     */
    @RequestMapping("/update")
    @Transactional
    @SysLog("修改服务执行")
    public R update(@RequestBody FuwuzhixingEntity fuwuzhixing, HttpServletRequest request){
        //ValidatorUtils.validateEntity(fuwuzhixing);
        //全部更新
        fuwuzhixingService.updateById(fuwuzhixing);
        return R.ok();
    }





    /**
     * 删除
     */
    @RequestMapping("/delete")
    @SysLog("删除服务执行")
    public R delete(@RequestBody Long[] ids){
        fuwuzhixingService.deleteBatchIds(Arrays.asList(ids));
        return R.ok();
    }










}
