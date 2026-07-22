//
//  DailyWeatherModel.h
//  WeatherForecast
//
//  Created by 秋雨梧桐叶落莳 on 2026/7/18.
//

#import <Foundation/Foundation.h>

NS_ASSUME_NONNULL_BEGIN

@interface DailyWeatherModel : NSObject
@property (nonatomic, copy) NSString *dailyTime;
@property (nonatomic, strong) NSNumber * dailyWeatherCode;
@property (nonatomic, strong) NSNumber *dailyTemperatureMin;
@property (nonatomic, strong) NSNumber *dailyTemperatureMax;
@property (nonatomic, copy) NSString *dailySunrise;
@property (nonatomic, copy) NSString *dailySunset;
@property (nonatomic, strong) NSNumber *dailyPrecipitationProbabilityMax;
@property (nonatomic, strong) NSNumber *dailyUVIndexMax;
@property (nonatomic, strong) NSNumber *dailyWindSpeedMax;
@property (nonatomic, strong) NSNumber *dailywindDirectionDominant;
@end

NS_ASSUME_NONNULL_END
