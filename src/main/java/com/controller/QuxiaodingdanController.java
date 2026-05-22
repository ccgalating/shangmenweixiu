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

import com.entity.QuxiaodingdanEntity;
import com.entity.view.QuxiaodingdanView;

import com.service.QuxiaodingdanService;
import com.utils.PageUtils;
import com.utils.R;
import com.utils.EncryptUtil;
import com.utils.MPUtil;
import com.utils.MapUtils;
import com.utils.CommonUtil;
import java.io.IOException;

/**
 * 取消订单
 * 后端接口
 * @author 
 * @email 
 * @date 2026-02-20 18:58:19
 */
@RestController
@RequestMapping("/quxiaodingdan")
public class QuxiaodingdanController {
    @Autowired
    private QuxiaodingdanService quxiaodingdanService;










    /**
     * 后台列表
     */
    @RequestMapping("/page")
    public R page(@RequestParam Map<String, Object> params,QuxiaodingdanEntity quxiaodingdan,
		HttpServletRequest request){
		String tableName = request.getSession().getAttribute("tableName").toString();
		if(tableName.equals("yonghu")) {
			quxiaodingdan.setYonghuming((String)request.getSession().getAttribute("username"));
		}
        //设置查询条件
        EntityWrapper<QuxiaodingdanEntity> ew = new EntityWrapper<QuxiaodingdanEntity>();


        //查询结果
		PageUtils page = quxiaodingdanService.queryPage(params, MPUtil.sort(MPUtil.between(MPUtil.likeOrEq(ew, quxiaodingdan), params), params));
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
    public R list(@RequestParam Map<String, Object> params,QuxiaodingdanEntity quxiaodingdan,
                @RequestParam(required = false) @DateTimeFormat(pattern="yyyy-MM-dd HH:mm:ss") Date quxiaoshijianstart,
                @RequestParam(required = false) @DateTimeFormat(pattern="yyyy-MM-dd HH:mm:ss") Date quxiaoshijianend,
		HttpServletRequest request){
        //设置查询条件
        EntityWrapper<QuxiaodingdanEntity> ew = new EntityWrapper<QuxiaodingdanEntity>();
        if(quxiaoshijianstart!=null) ew.ge("quxiaoshijian", quxiaoshijianstart);
        if(quxiaoshijianend!=null) ew.le("quxiaoshijian", quxiaoshijianend);

        //查询结果
		PageUtils page = quxiaodingdanService.queryPage(params, MPUtil.sort(MPUtil.between(MPUtil.likeOrEq(ew, quxiaodingdan), params), params));
        Map<String, String> deSens = new HashMap<>();
        //给需要脱敏的字段脱敏
        DeSensUtil.desensitize(page,deSens);
        return R.ok().put("data", page);
    }




	/**
     * 列表
     */
    @RequestMapping("/lists")
    public R list( QuxiaodingdanEntity quxiaodingdan){
       	EntityWrapper<QuxiaodingdanEntity> ew = new EntityWrapper<QuxiaodingdanEntity>();
      	ew.allEq(MPUtil.allEQMapPre( quxiaodingdan, "quxiaodingdan"));
        return R.ok().put("data", quxiaodingdanService.selectListView(ew));
    }

	 /**
     * 查询
     */
    @RequestMapping("/query")
    public R query(QuxiaodingdanEntity quxiaodingdan){
        EntityWrapper< QuxiaodingdanEntity> ew = new EntityWrapper< QuxiaodingdanEntity>();
 		ew.allEq(MPUtil.allEQMapPre( quxiaodingdan, "quxiaodingdan"));
		QuxiaodingdanView quxiaodingdanView =  quxiaodingdanService.selectView(ew);
		return R.ok("查询取消订单成功").put("data", quxiaodingdanView);
    }

    /**
     * 后台详情
     */
    @RequestMapping("/info/{id}")
    public R info(@PathVariable("id") Long id){
        QuxiaodingdanEntity quxiaodingdan = quxiaodingdanService.selectById(id);
        Map<String, String> deSens = new HashMap<>();
        //给需要脱敏的字段脱敏
        DeSensUtil.desensitize(quxiaodingdan,deSens);
        return R.ok().put("data", quxiaodingdan);
    }

    /**
     * 前台详情
     */
	@IgnoreAuth
    @RequestMapping("/detail/{id}")
    public R detail(@PathVariable("id") Long id){
        QuxiaodingdanEntity quxiaodingdan = quxiaodingdanService.selectById(id);
        Map<String, String> deSens = new HashMap<>();
        //给需要脱敏的字段脱敏
        DeSensUtil.desensitize(quxiaodingdan,deSens);
        return R.ok().put("data", quxiaodingdan);
    }




    /**
     * 后台保存
     */
    @RequestMapping("/save")
    @SysLog("新增取消订单")
    public R save(@RequestBody QuxiaodingdanEntity quxiaodingdan, HttpServletRequest request){
        //ValidatorUtils.validateEntity(quxiaodingdan);
        quxiaodingdanService.insert(quxiaodingdan);
        return R.ok().put("data",quxiaodingdan.getId());
    }

    /**
     * 前台保存
     */
    @SysLog("新增取消订单")
    @RequestMapping("/add")
    public R add(@RequestBody QuxiaodingdanEntity quxiaodingdan, HttpServletRequest request){
        //ValidatorUtils.validateEntity(quxiaodingdan);
        quxiaodingdanService.insert(quxiaodingdan);
        return R.ok().put("data",quxiaodingdan.getId());
    }





    /**
     * 修改
     */
    @RequestMapping("/update")
    @Transactional
    @SysLog("修改取消订单")
    public R update(@RequestBody QuxiaodingdanEntity quxiaodingdan, HttpServletRequest request){
        //ValidatorUtils.validateEntity(quxiaodingdan);
        //全部更新
        quxiaodingdanService.updateById(quxiaodingdan);
        return R.ok();
    }





    /**
     * 删除
     */
    @RequestMapping("/delete")
    @SysLog("删除取消订单")
    public R delete(@RequestBody Long[] ids){
        quxiaodingdanService.deleteBatchIds(Arrays.asList(ids));
        return R.ok();
    }










}
