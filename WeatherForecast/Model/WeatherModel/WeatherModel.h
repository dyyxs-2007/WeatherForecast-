//
//  WeatherModel.h
//  WeatherForecast
//
//  Created by 秋雨梧桐叶落莳 on 2026/7/17.
//

#import <Foundation/Foundation.h>
#import "CityModel.h"

NS_ASSUME_NONNULL_BEGIN

@interface WeatherModel : NSObject
@property (nonatomic, strong) CityModel *city;

//新

@property (nonatomic, copy) NSString *currentTime;//时间
@property (nonatomic, strong) NSNumber *currentTemperature;//温度
@property (nonatomic, strong) NSNumber *currentRelativeHumidity;//湿度
@property (nonatomic, strong) NSNumber *currentApparentTemperature;//体感温度
@property (nonatomic, strong) NSNumber *currentIsday;//是否白天
@property (nonatomic, strong) NSNumber *currentWeatherCode;//天气代码
@property (nonatomic, strong) NSNumber *currentWindSpeed;//风速
@property (nonatomic, strong) NSNumber *currentWindDirection;//风向

@property (nonatomic, strong) NSMutableArray *hourly;
@property (nonatomic, strong) NSMutableArray *daily;

@end
NS_ASSUME_NONNULL_END
