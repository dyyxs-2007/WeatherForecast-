//
//  HourlyWeatherModel.h
//  WeatherForecast
//
//  Created by 秋雨梧桐叶落莳 on 2026/7/18.
//

#import <Foundation/Foundation.h>

NS_ASSUME_NONNULL_BEGIN

@interface HourlyWeatherModel : NSObject
@property (nonatomic, copy) NSString *hourlyTime;
@property (nonatomic, strong) NSNumber *hourlyTemperature;
@property (nonatomic, strong) NSNumber *hourlyApparentTemperature;
@property (nonatomic, strong) NSNumber *hourlyWeatherCode;
@property (nonatomic, strong) NSNumber *hourlyPrecipitationProbability;
@property (nonatomic, strong) NSNumber *hourlyRelativeHumidity;
@property (nonatomic, strong) NSNumber *hourlyWindSpeed;
@property (nonatomic, strong) NSNumber *hourlySurfacePressure;
@property (nonatomic, strong) NSNumber *hourlyVisibility;
@end

NS_ASSUME_NONNULL_END
