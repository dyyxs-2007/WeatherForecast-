//
//  WeathersInstance.m
//  WeatherForecast
//
//  Created by 秋雨梧桐叶落莳 on 2026/7/22.
//

#import "WeathersInstance.h"

@implementation WeathersInstance
   
+ (instancetype)sharedInstance {
    static WeathersInstance *instance;
    static dispatch_once_t onceToken;
    dispatch_once(&onceToken, ^{
        instance = [[super allocWithZone:NULL] init];
        instance.dict = [NSMutableDictionary dictionary];
    });
    return instance;
}

+ (instancetype)allocWithZone:(struct _NSZone *)zone {
    return [self sharedInstance];
}

@end
