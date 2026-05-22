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

import com.entity.TixianshenqingEntity;
import com.entity.view.TixianshenqingView;

import com.service.TixianshenqingService;
import com.utils.PageUtils;
import com.utils.R;
import com.utils.EncryptUtil;
import com.utils.MPUtil;
import com.utils.MapUtils;
import com.utils.CommonUtil;
import java.io.IOException;

/**
 * 提现申请
 * 后端接口
 * @author 
 * @email 
 * @date 2026-02-20 18:58:19
 */
@RestController
@RequestMapping("/tixianshenqing")
public class TixianshenqingController {
    @Autowired
    private TixianshenqingService tixianshenqingService;










    /**
     * 后台列表
     */
    @RequestMapping("/page")
    public R page(@RequestParam Map<String, Object> params,TixianshenqingEntity tixianshenqing,
		HttpServletRequest request){
		String tableName = request.getSession().getAttribute("tableName").toString();
		if(tableName.equals("yonghu")) {
			tixianshenqing.setYonghuming((String)request.getSession().getAttribute("username"));
		}
		if(tableName.equals("weixiushifu")) {
			tixianshenqing.setWeixiugonghao((String)request.getSession().getAttribute("username"));
		}
        //设置查询条件
        EntityWrapper<TixianshenqingEntity> ew = new EntityWrapper<TixianshenqingEntity>();


        //查询结果
		PageUtils page = tixianshenqingService.queryPage(params, MPUtil.sort(MPUtil.between(MPUtil.likeOrEq(ew, tixianshenqing), params), params));
        Map<String, String> deSens = new HashMap<>();
        //给需要脱敏的字段脱敏
        DeSensUtil.desensitize(page,deSens);
        return R.ok().put("data", page);
    }


    /**
     * 前台列表
     */
    @RequestMapping("/list")
    public R list(@RequestParam Map<String, Object> params,TixianshenqingEntity tixianshenqing,
                @RequestParam(required = false) @DateTimeFormat(pattern="yyyy-MM-dd HH:mm:ss") Date weixiushijianstart,
                @RequestParam(required = false) @DateTimeFormat(pattern="yyyy-MM-dd HH:mm:ss") Date weixiushijianend,
                @RequestParam(required = false) Double zongfeiyongstart,
                @RequestParam(required = false) Double zongfeiyongend,
                @RequestParam(required = false) @DateTimeFormat(pattern="yyyy-MM-dd HH:mm:ss") Date tixianshijianstart,
                @RequestParam(required = false) @DateTimeFormat(pattern="yyyy-MM-dd HH:mm:ss") Date tixianshijianend,
		HttpServletRequest request){
        //设置查询条件
        EntityWrapper<TixianshenqingEntity> ew = new EntityWrapper<TixianshenqingEntity>();
        if(weixiushijianstart!=null) ew.ge("weixiushijian", weixiushijianstart);
        if(weixiushijianend!=null) ew.le("weixiushijian", weixiushijianend);
        if(zongfeiyongstart!=null) ew.ge("zongfeiyong", zongfeiyongstart);
        if(zongfeiyongend!=null) ew.le("zongfeiyong", zongfeiyongend);
        if(tixianshijianstart!=null) ew.ge("tixianshijian", tixianshijianstart);
        if(tixianshijianend!=null) ew.le("tixianshijian", tixianshijianend);

        //查询结果
		PageUtils page = tixianshenqingService.queryPage(params, MPUtil.sort(MPUtil.between(MPUtil.likeOrEq(ew, tixianshenqing), params), params));
        Map<String, String> deSens = new HashMap<>();
        //给需要脱敏的字段脱敏
        DeSensUtil.desensitize(page,deSens);
        return R.ok().put("data", page);
    }




	/**
     * 列表
     */
    @RequestMapping("/lists")
    public R list( TixianshenqingEntity tixianshenqing){
       	EntityWrapper<TixianshenqingEntity> ew = new EntityWrapper<TixianshenqingEntity>();
      	ew.allEq(MPUtil.allEQMapPre( tixianshenqing, "tixianshenqing"));
        return R.ok().put("data", tixianshenqingService.selectListView(ew));
    }

	 /**
     * 查询
     */
    @RequestMapping("/query")
    public R query(TixianshenqingEntity tixianshenqing){
        EntityWrapper< TixianshenqingEntity> ew = new EntityWrapper< TixianshenqingEntity>();
 		ew.allEq(MPUtil.allEQMapPre( tixianshenqing, "tixianshenqing"));
		TixianshenqingView tixianshenqingView =  tixianshenqingService.selectView(ew);
		return R.ok("查询提现申请成功").put("data", tixianshenqingView);
    }

    /**
     * 后台详情
     */
    @RequestMapping("/info/{id}")
    public R info(@PathVariable("id") Long id){
        TixianshenqingEntity tixianshenqing = tixianshenqingService.selectById(id);
        Map<String, String> deSens = new HashMap<>();
        //给需要脱敏的字段脱敏
        DeSensUtil.desensitize(tixianshenqing,deSens);
        return R.ok().put("data", tixianshenqing);
    }

    /**
     * 前台详情
     */
    @RequestMapping("/detail/{id}")
    public R detail(@PathVariable("id") Long id){
        TixianshenqingEntity tixianshenqing = tixianshenqingService.selectById(id);
        Map<String, String> deSens = new HashMap<>();
        //给需要脱敏的字段脱敏
        DeSensUtil.desensitize(tixianshenqing,deSens);
        return R.ok().put("data", tixianshenqing);
    }




    /**
     * 后台保存
     */
    @RequestMapping("/save")
    @SysLog("新增提现申请")
    public R save(@RequestBody TixianshenqingEntity tixianshenqing, HttpServletRequest request){
        //ValidatorUtils.validateEntity(tixianshenqing);
        tixianshenqingService.insert(tixianshenqing);
        return R.ok().put("data",tixianshenqing.getId());
    }

    /**
     * 前台保存
     */
    @SysLog("新增提现申请")
    @RequestMapping("/add")
    public R add(@RequestBody TixianshenqingEntity tixianshenqing, HttpServletRequest request){
        //ValidatorUtils.validateEntity(tixianshenqing);
        tixianshenqingService.insert(tixianshenqing);
        return R.ok().put("data",tixianshenqing.getId());
    }





    /**
     * 修改
     */
    @RequestMapping("/update")
    @Transactional
    @SysLog("修改提现申请")
    public R update(@RequestBody TixianshenqingEntity tixianshenqing, HttpServletRequest request){
        //ValidatorUtils.validateEntity(tixianshenqing);
        //全部更新
        tixianshenqingService.updateById(tixianshenqing);
        return R.ok();
    }





    /**
     * 删除
     */
    @RequestMapping("/delete")
    @SysLog("删除提现申请")
    public R delete(@RequestBody Long[] ids){
        tixianshenqingService.deleteBatchIds(Arrays.asList(ids));
        return R.ok();
    }










}
