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

import com.entity.ChangyongdizhiEntity;
import com.entity.view.ChangyongdizhiView;

import com.service.ChangyongdizhiService;
import com.utils.PageUtils;
import com.utils.R;
import com.utils.EncryptUtil;
import com.utils.MPUtil;
import com.utils.MapUtils;
import com.utils.CommonUtil;
import java.io.IOException;

/**
 * 常用地址
 * 后端接口
 * @author 
 * @email 
 * @date 2026-02-20 18:58:17
 */
@RestController
@RequestMapping("/changyongdizhi")
public class ChangyongdizhiController {
    @Autowired
    private ChangyongdizhiService changyongdizhiService;










    /**
     * 后台列表
     */
    @RequestMapping("/page")
    public R page(@RequestParam Map<String, Object> params,ChangyongdizhiEntity changyongdizhi,
		HttpServletRequest request){
		String tableName = request.getSession().getAttribute("tableName").toString();
		if(tableName.equals("yonghu")) {
			changyongdizhi.setYonghuming((String)request.getSession().getAttribute("username"));
		}
        //设置查询条件
        EntityWrapper<ChangyongdizhiEntity> ew = new EntityWrapper<ChangyongdizhiEntity>();


        //查询结果
		PageUtils page = changyongdizhiService.queryPage(params, MPUtil.sort(MPUtil.between(MPUtil.likeOrEq(ew, changyongdizhi), params), params));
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
    public R list(@RequestParam Map<String, Object> params,ChangyongdizhiEntity changyongdizhi,
		HttpServletRequest request){
        //设置查询条件
        EntityWrapper<ChangyongdizhiEntity> ew = new EntityWrapper<ChangyongdizhiEntity>();

        //查询结果
		PageUtils page = changyongdizhiService.queryPage(params, MPUtil.sort(MPUtil.between(MPUtil.likeOrEq(ew, changyongdizhi), params), params));
        Map<String, String> deSens = new HashMap<>();
        //给需要脱敏的字段脱敏
        DeSensUtil.desensitize(page,deSens);
        return R.ok().put("data", page);
    }




	/**
     * 列表
     */
    @RequestMapping("/lists")
    public R list( ChangyongdizhiEntity changyongdizhi){
       	EntityWrapper<ChangyongdizhiEntity> ew = new EntityWrapper<ChangyongdizhiEntity>();
      	ew.allEq(MPUtil.allEQMapPre( changyongdizhi, "changyongdizhi"));
        return R.ok().put("data", changyongdizhiService.selectListView(ew));
    }

	 /**
     * 查询
     */
    @RequestMapping("/query")
    public R query(ChangyongdizhiEntity changyongdizhi){
        EntityWrapper< ChangyongdizhiEntity> ew = new EntityWrapper< ChangyongdizhiEntity>();
 		ew.allEq(MPUtil.allEQMapPre( changyongdizhi, "changyongdizhi"));
		ChangyongdizhiView changyongdizhiView =  changyongdizhiService.selectView(ew);
		return R.ok("查询常用地址成功").put("data", changyongdizhiView);
    }

    /**
     * 后台详情
     */
    @RequestMapping("/info/{id}")
    public R info(@PathVariable("id") Long id){
        ChangyongdizhiEntity changyongdizhi = changyongdizhiService.selectById(id);
        Map<String, String> deSens = new HashMap<>();
        //给需要脱敏的字段脱敏
        DeSensUtil.desensitize(changyongdizhi,deSens);
        return R.ok().put("data", changyongdizhi);
    }

    /**
     * 前台详情
     */
	@IgnoreAuth
    @RequestMapping("/detail/{id}")
    public R detail(@PathVariable("id") Long id){
        ChangyongdizhiEntity changyongdizhi = changyongdizhiService.selectById(id);
        Map<String, String> deSens = new HashMap<>();
        //给需要脱敏的字段脱敏
        DeSensUtil.desensitize(changyongdizhi,deSens);
        return R.ok().put("data", changyongdizhi);
    }




    /**
     * 后台保存
     */
    @RequestMapping("/save")
    @SysLog("新增常用地址")
    public R save(@RequestBody ChangyongdizhiEntity changyongdizhi, HttpServletRequest request){
        //ValidatorUtils.validateEntity(changyongdizhi);
        changyongdizhiService.insert(changyongdizhi);
        return R.ok().put("data",changyongdizhi.getId());
    }

    /**
     * 前台保存
     */
    @SysLog("新增常用地址")
    @RequestMapping("/add")
    public R add(@RequestBody ChangyongdizhiEntity changyongdizhi, HttpServletRequest request){
        //ValidatorUtils.validateEntity(changyongdizhi);
        changyongdizhiService.insert(changyongdizhi);
        return R.ok().put("data",changyongdizhi.getId());
    }





    /**
     * 修改
     */
    @RequestMapping("/update")
    @Transactional
    @SysLog("修改常用地址")
    public R update(@RequestBody ChangyongdizhiEntity changyongdizhi, HttpServletRequest request){
        //ValidatorUtils.validateEntity(changyongdizhi);
        //全部更新
        changyongdizhiService.updateById(changyongdizhi);
        return R.ok();
    }





    /**
     * 删除
     */
    @RequestMapping("/delete")
    @SysLog("删除常用地址")
    public R delete(@RequestBody Long[] ids){
        changyongdizhiService.deleteBatchIds(Arrays.asList(ids));
        return R.ok();
    }










}
