//
//  WeatherCodeTool.m
//  WeatherForecast
//
//  Created by 秋雨梧桐叶落莳 on 2026/7/19.
//

#import "WeatherCodeTool.h"

@implementation WeatherCodeTool
+ (NSString *)weatherDescribWithCode:(NSNumber *)number {
    NSDictionary *warining = @{
        @0 : @"晴",
        @1 : @"大部晴朗",
        @2 : @"多云",
        @3 : @"阴天",
        @45 : @"雾",
        @51 : @"小毛毛雨",
        @53 : @"毛毛雨",
        @61 : @"小雨",
        @63 : @"中雨",
        @65 : @"大雨",
        @71 : @"小雪",
        @73 : @"中雪",
        @75 : @"大雪",
        @80 : @"阵雨",
        @81 : @"较强阵雨",
        @82 : @"暴雨",
        @95 : @"雷暴"
    };
    return warining[number] ? warining[number] : @"恶劣天气";
}

+ (NSString *)weatherImageWithCode:(NSNumber *)number {
    NSDictionary *warining = @{
        @0 : @"1",
        @1 : @"1",
        @2 : @"2",
        @3 : @"3",
        @45 : @"45",
        @51 : @"61",
        @53 : @"63",
        @61 : @"61",
        @63 : @"63",
        @65 : @"65",
        @71 : @"71",
        @73 : @"73",
        @75 : @"75",
        @80 : @"80",
        @81 : @"80",
        @82 : @"80",
        @95 : @"95"
    };
    return warining[number] ? warining[number] : @"another";
}


+ (NSString *)weatherBackgroundViewWithCode:(NSNumber *)number {
    NSDictionary *warining = @{
        @0 : @"sunMost",
        @1 : @"sun",
        @2 : @"cloud",
        @3 : @"sunless",
        @45 : @"fogy",
        @51 : @"rain_small",
        @53 : @"rain_small",
        @61 : @"rain_small",
        @63 : @"rain_middle",
        @65 : @"rain_big",
        @71 : @"snow_small",
        @73 : @"snow_middle",
        @75 : @"snow_massive",
        @80 : @"rain_big",
        @81 : @"rain_massive",
        @82 : @"rain_massive",
        @95 : @"thunder"
    };
    return warining[number] ? warining[number] : @"badWeather";
}

+ (NSString *)weatherSymbolWithCode:(NSNumber *)number {
    NSDictionary *symbols = @{
        @0  : @"sun.max.fill",
        @1  : @"sun.max.fill",
        @2  : @"cloud.sun.fill",
        @3  : @"cloud.fill",
        @45 : @"cloud.fog.fill",
        @51 : @"cloud.drizzle.fill",
        @53 : @"cloud.drizzle.fill",
        @61 : @"cloud.rain.fill",
        @63 : @"cloud.rain.fill",
        @65 : @"cloud.heavyrain.fill",
        @71 : @"cloud.snow.fill",
        @73 : @"cloud.snow.fill",
        @75 : @"snow",
        @80 : @"cloud.sun.rain.fill",
        @81 : @"cloud.heavyrain.fill",
        @82 : @"cloud.bolt.rain.fill",
        @95 : @"cloud.bolt.rain.fill"
    };
    return symbols[number] ?: @"cloud.fill";
}

+ (NSString *)weatherSymbolWithCode:(NSNumber *)number isDay:(BOOL)isDay {
    NSDictionary *sun = @{
        @0  : @"sun.max.fill",
        @1  : @"sun.max.fill",
        @2  : @"cloud.sun.fill",
        @3  : @"cloud.fill",
        @45 : @"cloud.fog.fill",
        @51 : @"cloud.drizzle.fill",
        @53 : @"cloud.drizzle.fill",
        @61 : @"cloud.rain.fill",
        @63 : @"cloud.rain.fill",
        @65 : @"cloud.heavyrain.fill",
        @71 : @"cloud.snow.fill",
        @73 : @"cloud.snow.fill",
        @75 : @"snow",
        @80 : @"cloud.sun.rain.fill",
        @81 : @"cloud.heavyrain.fill",
        @82 : @"cloud.bolt.rain.fill",
        @95 : @"cloud.bolt.rain.fill"
    };
    
    NSDictionary *moon = @{
        @0  : @"moon.stars.fill",
        @1  : @"moon.stars.fill",
        @2  : @"cloud.moon.fill",
        @3  : @"cloud.fill",
        @45 : @"cloud.fog.fill",
        @51 : @"cloud.drizzle.fill",
        @53 : @"cloud.drizzle.fill",
        @61 : @"cloud.rain.fill",
        @63 : @"cloud.rain.fill",
        @65 : @"cloud.heavyrain.fill",
        @71 : @"cloud.snow.fill",
        @73 : @"cloud.snow.fill",
        @75 : @"snow",
        @80 : @"cloud.moon.rain.fill",
        @81 : @"cloud.heavyrain.fill",
        @82 : @"cloud.bolt.rain.fill",
        @95 : @"cloud.bolt.rain.fill"
    };
    
    NSDictionary *symbols = isDay ? sun : moon;
    
    return symbols[number] ?: @"cloud.fill";
}

@end
