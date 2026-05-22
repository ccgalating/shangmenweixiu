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

import com.entity.WeixiuxiaozhishiEntity;
import com.entity.view.WeixiuxiaozhishiView;

import com.service.WeixiuxiaozhishiService;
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
 * 维修小知识
 * 后端接口
 * @author 
 * @email 
 * @date 2026-02-20 18:58:19
 */
@RestController
@RequestMapping("/weixiuxiaozhishi")
public class WeixiuxiaozhishiController {
    @Autowired
    private WeixiuxiaozhishiService weixiuxiaozhishiService;

    @Autowired
    private StoreupService storeupService;









    /**
     * 后台列表
     */
    @RequestMapping("/page")
    public R page(@RequestParam Map<String, Object> params,WeixiuxiaozhishiEntity weixiuxiaozhishi,
		HttpServletRequest request){
        //设置查询条件
        EntityWrapper<WeixiuxiaozhishiEntity> ew = new EntityWrapper<WeixiuxiaozhishiEntity>();


        //查询结果
		PageUtils page = weixiuxiaozhishiService.queryPage(params, MPUtil.sort(MPUtil.between(MPUtil.likeOrEq(ew, weixiuxiaozhishi), params), params));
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
    public R list(@RequestParam Map<String, Object> params,WeixiuxiaozhishiEntity weixiuxiaozhishi,
                @RequestParam(required = false) Double thumbsupnumstart,
                @RequestParam(required = false) Double thumbsupnumend,
                @RequestParam(required = false) Double crazilynumstart,
                @RequestParam(required = false) Double crazilynumend,
                @RequestParam(required = false) Double storeupnumstart,
                @RequestParam(required = false) Double storeupnumend,
		HttpServletRequest request){
        //设置查询条件
        EntityWrapper<WeixiuxiaozhishiEntity> ew = new EntityWrapper<WeixiuxiaozhishiEntity>();
        if(thumbsupnumstart!=null) ew.ge("thumbsupnum", thumbsupnumstart);
        if(thumbsupnumend!=null) ew.le("thumbsupnum", thumbsupnumend);
        if(crazilynumstart!=null) ew.ge("crazilynum", crazilynumstart);
        if(crazilynumend!=null) ew.le("crazilynum", crazilynumend);
        if(storeupnumstart!=null) ew.ge("storeupnum", storeupnumstart);
        if(storeupnumend!=null) ew.le("storeupnum", storeupnumend);

        //查询结果
		PageUtils page = weixiuxiaozhishiService.queryPage(params, MPUtil.sort(MPUtil.between(MPUtil.likeOrEq(ew, weixiuxiaozhishi), params), params));
        Map<String, String> deSens = new HashMap<>();
        //给需要脱敏的字段脱敏
        DeSensUtil.desensitize(page,deSens);
        return R.ok().put("data", page);
    }




	/**
     * 列表
     */
    @RequestMapping("/lists")
    public R list( WeixiuxiaozhishiEntity weixiuxiaozhishi){
       	EntityWrapper<WeixiuxiaozhishiEntity> ew = new EntityWrapper<WeixiuxiaozhishiEntity>();
      	ew.allEq(MPUtil.allEQMapPre( weixiuxiaozhishi, "weixiuxiaozhishi"));
        return R.ok().put("data", weixiuxiaozhishiService.selectListView(ew));
    }

	 /**
     * 查询
     */
    @RequestMapping("/query")
    public R query(WeixiuxiaozhishiEntity weixiuxiaozhishi){
        EntityWrapper< WeixiuxiaozhishiEntity> ew = new EntityWrapper< WeixiuxiaozhishiEntity>();
 		ew.allEq(MPUtil.allEQMapPre( weixiuxiaozhishi, "weixiuxiaozhishi"));
		WeixiuxiaozhishiView weixiuxiaozhishiView =  weixiuxiaozhishiService.selectView(ew);
		return R.ok("查询维修小知识成功").put("data", weixiuxiaozhishiView);
    }

    /**
     * 后台详情
     */
    @RequestMapping("/info/{id}")
    public R info(@PathVariable("id") Long id){
        WeixiuxiaozhishiEntity weixiuxiaozhishi = weixiuxiaozhishiService.selectById(id);
        Map<String, String> deSens = new HashMap<>();
        //给需要脱敏的字段脱敏
        DeSensUtil.desensitize(weixiuxiaozhishi,deSens);
        return R.ok().put("data", weixiuxiaozhishi);
    }

    /**
     * 前台详情
     */
	@IgnoreAuth
    @RequestMapping("/detail/{id}")
    public R detail(@PathVariable("id") Long id){
        WeixiuxiaozhishiEntity weixiuxiaozhishi = weixiuxiaozhishiService.selectById(id);
        Map<String, String> deSens = new HashMap<>();
        //给需要脱敏的字段脱敏
        DeSensUtil.desensitize(weixiuxiaozhishi,deSens);
        return R.ok().put("data", weixiuxiaozhishi);
    }



    /**
     * 赞或踩
     */
    @RequestMapping("/thumbsup/{id}")
    public R vote(@PathVariable("id") String id,String type){
        WeixiuxiaozhishiEntity weixiuxiaozhishi = weixiuxiaozhishiService.selectById(id);
        if(type.equals("1")) {
        	weixiuxiaozhishi.setThumbsupnum(weixiuxiaozhishi.getThumbsupnum()+1);
        } else {
        	weixiuxiaozhishi.setCrazilynum(weixiuxiaozhishi.getCrazilynum()+1);
        }
        weixiuxiaozhishiService.updateById(weixiuxiaozhishi);
        return R.ok("投票成功");
    }

    /**
     * 后台保存
     */
    @RequestMapping("/save")
    @SysLog("新增维修小知识")
    public R save(@RequestBody WeixiuxiaozhishiEntity weixiuxiaozhishi, HttpServletRequest request){
        //ValidatorUtils.validateEntity(weixiuxiaozhishi);
        weixiuxiaozhishiService.insert(weixiuxiaozhishi);
        return R.ok().put("data",weixiuxiaozhishi.getId());
    }

    /**
     * 前台保存
     */
    @SysLog("新增维修小知识")
    @RequestMapping("/add")
    public R add(@RequestBody WeixiuxiaozhishiEntity weixiuxiaozhishi, HttpServletRequest request){
        //ValidatorUtils.validateEntity(weixiuxiaozhishi);
        weixiuxiaozhishiService.insert(weixiuxiaozhishi);
        return R.ok().put("data",weixiuxiaozhishi.getId());
    }





    /**
     * 修改
     */
    @RequestMapping("/update")
    @Transactional
    @SysLog("修改维修小知识")
    public R update(@RequestBody WeixiuxiaozhishiEntity weixiuxiaozhishi, HttpServletRequest request){
        //ValidatorUtils.validateEntity(weixiuxiaozhishi);
        //全部更新
        weixiuxiaozhishiService.updateById(weixiuxiaozhishi);
        return R.ok();
    }





    /**
     * 删除
     */
    @RequestMapping("/delete")
    @SysLog("删除维修小知识")
    public R delete(@RequestBody Long[] ids){
        weixiuxiaozhishiService.deleteBatchIds(Arrays.asList(ids));
        return R.ok();
    }










}
