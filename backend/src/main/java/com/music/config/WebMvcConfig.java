package com.music.config;

import org.springframework.context.annotation.Configuration;
import org.springframework.web.servlet.config.annotation.ResourceHandlerRegistry;
import org.springframework.web.servlet.config.annotation.WebMvcConfigurer;

@Configuration
public class WebMvcConfig implements WebMvcConfigurer {
    @Override
    public void addResourceHandlers(ResourceHandlerRegistry registry) {
        registry.addResourceHandler("/images/**")
                .addResourceLocations("file:C:/Users/29621/Desktop/音乐云/image/");
        registry.addResourceHandler("/images/carousel/**")
                .addResourceLocations("file:C:/Users/29621/Desktop/音乐云/image/change image/");
        registry.addResourceHandler("/music/**")
                .addResourceLocations("file:C:/Users/29621/Desktop/音乐云/musicDatasoure/qu/");
        registry.addResourceHandler("/avatars/**")
                .addResourceLocations("file:C:/Users/29621/Desktop/音乐云/backend/src/main/resources/static/avatars/");
        registry.addResourceHandler("/artist/**")
                .addResourceLocations("file:C:/Users/29621/Desktop/音乐云/backend/src/main/resources/static/artist/");
    }
}
