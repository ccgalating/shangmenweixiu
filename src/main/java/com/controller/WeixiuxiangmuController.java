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

import com.entity.WeixiuxiangmuEntity;
import com.entity.view.WeixiuxiangmuView;

import com.service.WeixiuxiangmuService;
import com.utils.PageUtils;
import com.utils.R;
import com.utils.EncryptUtil;
import com.utils.MPUtil;
import com.utils.MapUtils;
import com.utils.CommonUtil;
import java.io.IOException;
import com.service.StoreupService;
import com.entity.StoreupEntity;

/**
 * 维修项目
 * 后端接口
 * @author 
 * @email 
 * @date 2026-02-20 18:58:18
 */
@RestController
@RequestMapping("/weixiuxiangmu")
public class WeixiuxiangmuController {
    @Autowired
    private WeixiuxiangmuService weixiuxiangmuService;

    @Autowired
    private StoreupService storeupService;









    /**
     * 后台列表
     */
    @RequestMapping("/page")
    public R page(@RequestParam Map<String, Object> params,WeixiuxiangmuEntity weixiuxiangmu,
		HttpServletRequest request){
        //设置查询条件
        EntityWrapper<WeixiuxiangmuEntity> ew = new EntityWrapper<WeixiuxiangmuEntity>();


        //查询结果
		PageUtils page = weixiuxiangmuService.queryPage(params, MPUtil.sort(MPUtil.between(MPUtil.likeOrEq(ew, weixiuxiangmu), params), params));
        Map<String, String> deSens = new HashMap<>();
        //给需要脱敏的字段脱敏
        DeSensUtil.desensitize(page,deSens);
        return R.ok().put("data", page);
    }


    /**
     * 前台列表
     */
	@IgnoreAuth
    @RequestMapping("/list")
    public R list(@RequestParam Map<String, Object> params,WeixiuxiangmuEntity weixiuxiangmu,
                @RequestParam(required = false) Double thumbsupnumstart,
                @RequestParam(required = false) Double thumbsupnumend,
                @RequestParam(required = false) Double crazilynumstart,
                @RequestParam(required = false) Double crazilynumend,
                @RequestParam(required = false) Double discussnumstart,
                @RequestParam(required = false) Double discussnumend,
                @RequestParam(required = false) Double totalscorestart,
                @RequestParam(required = false) Double totalscoreend,
                @RequestParam(required = false) Double storeupnumstart,
                @RequestParam(required = false) Double storeupnumend,
		HttpServletRequest request){
        //设置查询条件
        EntityWrapper<WeixiuxiangmuEntity> ew = new EntityWrapper<WeixiuxiangmuEntity>();
        if(thumbsupnumstart!=null) ew.ge("thumbsupnum", thumbsupnumstart);
        if(thumbsupnumend!=null) ew.le("thumbsupnum", thumbsupnumend);
        if(crazilynumstart!=null) ew.ge("crazilynum", crazilynumstart);
        if(crazilynumend!=null) ew.le("crazilynum", crazilynumend);
        if(discussnumstart!=null) ew.ge("discussnum", discussnumstart);
        if(discussnumend!=null) ew.le("discussnum", discussnumend);
        if(totalscorestart!=null) ew.ge("totalscore", totalscorestart);
        if(totalscoreend!=null) ew.le("totalscore", totalscoreend);
        if(storeupnumstart!=null) ew.ge("storeupnum", storeupnumstart);
        if(storeupnumend!=null) ew.le("storeupnum", storeupnumend);

        //查询结果
		PageUtils page = weixiuxiangmuService.queryPage(params, MPUtil.sort(MPUtil.between(MPUtil.likeOrEq(ew, weixiuxiangmu), params), params));
        Map<String, String> deSens = new HashMap<>();
        //给需要脱敏的字段脱敏
        DeSensUtil.desensitize(page,deSens);
        return R.ok().put("data", page);
    }




	/**
     * 列表
     */
    @RequestMapping("/lists")
    public R list( WeixiuxiangmuEntity weixiuxiangmu){
       	EntityWrapper<WeixiuxiangmuEntity> ew = new EntityWrapper<WeixiuxiangmuEntity>();
      	ew.allEq(MPUtil.allEQMapPre( weixiuxiangmu, "weixiuxiangmu"));
        return R.ok().put("data", weixiuxiangmuService.selectListView(ew));
    }

	 /**
     * 查询
     */
    @RequestMapping("/query")
    public R query(WeixiuxiangmuEntity weixiuxiangmu){
        EntityWrapper< WeixiuxiangmuEntity> ew = new EntityWrapper< WeixiuxiangmuEntity>();
 		ew.allEq(MPUtil.allEQMapPre( weixiuxiangmu, "weixiuxiangmu"));
		WeixiuxiangmuView weixiuxiangmuView =  weixiuxiangmuService.selectView(ew);
		return R.ok("查询维修项目成功").put("data", weixiuxiangmuView);
    }

    /**
     * 后台详情
     */
    @RequestMapping("/info/{id}")
    public R info(@PathVariable("id") Long id){
        WeixiuxiangmuEntity weixiuxiangmu = weixiuxiangmuService.selectById(id);
        Map<String, String> deSens = new HashMap<>();
        //给需要脱敏的字段脱敏
        DeSensUtil.desensitize(weixiuxiangmu,deSens);
        return R.ok().put("data", weixiuxiangmu);
    }

    /**
     * 前台详情
     */
	@IgnoreAuth
    @RequestMapping("/detail/{id}")
    public R detail(@PathVariable("id") Long id){
        WeixiuxiangmuEntity weixiuxiangmu = weixiuxiangmuService.selectById(id);
        Map<String, String> deSens = new HashMap<>();
        //给需要脱敏的字段脱敏
        DeSensUtil.desensitize(weixiuxiangmu,deSens);
        return R.ok().put("data", weixiuxiangmu);
    }



    /**
     * 赞或踩
     */
    @RequestMapping("/thumbsup/{id}")
    public R vote(@PathVariable("id") String id,String type){
        WeixiuxiangmuEntity weixiuxiangmu = weixiuxiangmuService.selectById(id);
        if(type.equals("1")) {
        	weixiuxiangmu.setThumbsupnum(weixiuxiangmu.getThumbsupnum()+1);
        } else {
        	weixiuxiangmu.setCrazilynum(weixiuxiangmu.getCrazilynum()+1);
        }
        weixiuxiangmuService.updateById(weixiuxiangmu);
        return R.ok("投票成功");
    }

    /**
     * 后台保存
     */
    @RequestMapping("/save")
    @SysLog("新增维修项目")
    public R save(@RequestBody WeixiuxiangmuEntity weixiuxiangmu, HttpServletRequest request){
        //ValidatorUtils.validateEntity(weixiuxiangmu);
        weixiuxiangmuService.insert(weixiuxiangmu);
        return R.ok().put("data",weixiuxiangmu.getId());
    }

    /**
     * 前台保存
     */
    @SysLog("新增维修项目")
    @RequestMapping("/add")
    public R add(@RequestBody WeixiuxiangmuEntity weixiuxiangmu, HttpServletRequest request){
        //ValidatorUtils.validateEntity(weixiuxiangmu);
        weixiuxiangmuService.insert(weixiuxiangmu);
        return R.ok().put("data",weixiuxiangmu.getId());
    }





    /**
     * 修改
     */
    @RequestMapping("/update")
    @Transactional
    @SysLog("修改维修项目")
    public R update(@RequestBody WeixiuxiangmuEntity weixiuxiangmu, HttpServletRequest request){
        //ValidatorUtils.validateEntity(weixiuxiangmu);
        //全部更新
        weixiuxiangmuService.updateById(weixiuxiangmu);
        return R.ok();
    }





    /**
     * 删除
     */
    @RequestMapping("/delete")
    @SysLog("删除维修项目")
    public R delete(@RequestBody Long[] ids){
        weixiuxiangmuService.deleteBatchIds(Arrays.asList(ids));
        return R.ok();
    }










}
