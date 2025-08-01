package com.ruoyi.audiovisual;

import org.mybatis.spring.annotation.MapperScan;
import org.springframework.boot.SpringApplication;
import org.springframework.boot.autoconfigure.SpringBootApplication;
import org.springframework.context.annotation.ComponentScan;
import org.springframework.scheduling.annotation.EnableScheduling;

/**
 * 视听载体管理系统启动类
 */
@SpringBootApplication(exclude = {
    org.apache.shiro.spring.config.web.autoconfigure.ShiroWebAutoConfiguration.class,
    org.apache.shiro.spring.config.web.autoconfigure.ShiroWebFilterConfiguration.class,
    org.apache.shiro.spring.boot.autoconfigure.ShiroAnnotationProcessorAutoConfiguration.class,
    org.apache.shiro.spring.boot.autoconfigure.ShiroAutoConfiguration.class
})
@MapperScan("com.ruoyi.audiovisual.mapper")
@ComponentScan(basePackages = {"com.ruoyi", "com.ruoyi.audiovisual"})
@EnableScheduling // 启用定时任务，用于设备状态检测等
public class AudiovisualApplication {
    public static void main(String[] args) {
        SpringApplication.run(AudiovisualApplication.class, args);
        System.out.println("视听载体管理系统启动成功！");
    }
}
