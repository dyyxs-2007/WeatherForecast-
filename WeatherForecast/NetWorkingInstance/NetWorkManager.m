//
//  NetWorkManager.m
//  WeatherForecast
//
//  Created by 秋雨梧桐叶落莳 on 2026/7/17.
//

#import "NetWorkManager.h"
#import "HourlyWeatherModel.h"
#import "DailyWeatherModel.h"

@implementation NetWorkManager
+ (instancetype)sharedNetWork {
    static NetWorkManager *instance;
    static dispatch_once_t onceToken;
    dispatch_once(&onceToken, ^{
        instance = [[super allocWithZone:NULL] init];
    });
    return instance;
}

+ (instancetype)allocWithZone:(struct _NSZone *)zone {
    return [self sharedNetWork];
}

- (NSURLSessionTask *)GET:(NSString *)http completion:(void (^)(NSArray *, NSError * _Nonnull))completion {
    NSURL *url = [NSURL URLWithString:http];
    NSURLRequest *request = [NSURLRequest requestWithURL:url];
    NSURLSession *session = [NSURLSession sharedSession];
    NSURLSessionTask *task = [session dataTaskWithRequest:request completionHandler:^(NSData * _Nullable data, NSURLResponse * _Nullable response, NSError * _Nullable error) {
        if (error) {
            NSLog(@"网络请求失败");
            dispatch_async(dispatch_get_main_queue(), ^{
                completion(nil, error);
            });
            return;
        }
        NSError *jsonError;
        NSMutableDictionary *rootDict = [NSJSONSerialization JSONObjectWithData:data options:0 error:&jsonError];
        if (jsonError) {
            dispatch_async(dispatch_get_main_queue(), ^{
                completion(nil, jsonError);
            });
            return;
        }
        NSMutableArray *arr = rootDict[@"results"];
        NSMutableArray *result = [NSMutableArray array];
        for (NSDictionary *dict in arr) {
            CityModel *model = [[CityModel alloc] init];
            model.name = dict[@"admin2"];
            model.admin1 = dict[@"admin1"];
            model.latitude = dict[@"latitude"];
            model.longitude = dict[@"longitude"];
            model.ID = [dict[@"id"] intValue];
            [result addObject:model];
        }
        dispatch_async(dispatch_get_main_queue(), ^{
            completion(result, error);
        });
    }];
    [task resume];
    return task;
}

- (void)GET:(NSString *)http Weather:(void (^)(WeatherModel *, NSError * _Nonnull))completion {
    NSURL *url = [NSURL URLWithString:http];
    NSURLRequest *request = [NSURLRequest requestWithURL:url];
    NSURLSession *session = [NSURLSession sharedSession];
    NSURLSessionTask *task = [session dataTaskWithRequest:request completionHandler:^(NSData * _Nullable data, NSURLResponse * _Nullable response, NSError * _Nullable error) {
        if (error) {
            NSLog(@"网络请求失败");
            dispatch_async(dispatch_get_main_queue(), ^{
                completion(nil, error);
            });
            return;
        }
        NSError *jsonError;
        NSDictionary *rootDict = [NSJSONSerialization JSONObjectWithData:data options:0 error:&jsonError];
        if (jsonError) {
            dispatch_async(dispatch_get_main_queue(), ^{
                completion(nil, jsonError);
            });
            return;
        }
        //当前
        NSDictionary *current = rootDict[@"current"];
        NSString *currentTime = current[@"time"];
        NSNumber *currentTemperature = current[@"temperature_2m"];
        NSNumber *currentRelativeHumidity = current[@"relative_humidity_2m"];
        NSNumber *currentApparentTemperature = current[@"apparent_temperature"];
        NSNumber *currentIsday = current[@"is_day"];
        NSNumber *currentWeatherCode = current[@"weather_code"];
        NSNumber *currentWindSpeed = current[@"wind_speed_10m"];
        NSNumber *currentWindDirection = current[@"wind_direction_10m"];
        //每小时
        NSDictionary *hourly = rootDict[@"hourly"];
        NSArray *hourlyTime = hourly[@"time"];
        NSArray *hourlyTemperature = hourly[@"temperature_2m"];
        NSArray *hourlyApparentTemperature = hourly[@"apparent_temperature"];
        NSArray *hourlyWeatherCode = hourly[@"weather_code"];
        NSArray *hourlyPrecipitationProbability = hourly[@"precipitation_probability"];
        NSArray *hourlyRelativeHumidity = hourly[@"relative_humidity_2m"];
        NSArray *hourlyWindSpeed = hourly[@"wind_speed_10m"];
        NSArray *hourlySurfacePressure = hourly[@"surface_pressure"];
        NSArray *hourlyVisibility = hourly[@"visibility"];
        //每天
        NSDictionary *daily = rootDict[@"daily"];
        NSArray *dailyTime = daily[@"time"];
        NSArray *dailyWeatherCode = daily[@"weather_code"];
        NSArray *dailyTemperatureMin = daily[@"temperature_2m_min"];
        NSArray *dailyTemperatureMax = daily[@"temperature_2m_max"];
        NSArray *dailySunrise = daily[@"sunrise"];
        NSArray *dailySunset = daily[@"sunset"];
        NSArray *dailyPrecipitationProbabilityMax = daily[@"precipitation_probability_max"];
        NSArray *dailyUVIndexMax = daily[@"uv_index_max"];
        NSArray *dailyWindSpeedMax = daily[@"wind_speed_10m_max"];
        NSArray *dailywindDirectionDominant = daily[@"wind_direction_10m_dominant"];
        
        WeatherModel *weatherModel = [[WeatherModel alloc] init];
        weatherModel.currentTime = currentTime;
        weatherModel.currentTemperature = currentTemperature;
        weatherModel.currentRelativeHumidity = currentRelativeHumidity;
        weatherModel.currentApparentTemperature = currentApparentTemperature;
        weatherModel.currentIsday = currentIsday;
        weatherModel.currentWeatherCode = currentWeatherCode;
        weatherModel.currentWindSpeed = currentWindSpeed;
        weatherModel.currentWindDirection = currentWindDirection;
        
        NSMutableArray *dai = [NSMutableArray array];
        for (int i = 0; i < dailyTime.count; i++) {
            DailyWeatherModel *model = [[DailyWeatherModel alloc] init];
            model.dailyTime = dailyTime[i];
            model.dailyWeatherCode = dailyWeatherCode[i];
            model.dailyTemperatureMin = dailyTemperatureMin[i];
            model.dailyTemperatureMax = dailyTemperatureMax[i];
            model.dailySunrise = dailySunrise[i];
            model.dailySunset = dailySunset[i];
            model.dailyPrecipitationProbabilityMax = dailyPrecipitationProbabilityMax[i];
            model.dailyUVIndexMax = dailyUVIndexMax[i];
            model.dailyWindSpeedMax = dailyWindSpeedMax[i];
            model.dailywindDirectionDominant = dailywindDirectionDominant[i];
            [dai addObject:model];
        }
        weatherModel.daily = dai;
        
        NSMutableArray *hor = [NSMutableArray array];
        for (int i = 0; i < hourlyTime.count; i++) {
            HourlyWeatherModel *model = [[HourlyWeatherModel alloc] init];
            model.hourlyTime = hourlyTime[i];
            model.hourlyTemperature = hourlyTemperature[i];
            model.hourlyApparentTemperature = hourlyApparentTemperature[i];
            model.hourlyWeatherCode = hourlyWeatherCode[i];
            model.hourlyPrecipitationProbability = hourlyPrecipitationProbability[i];
            model.hourlyRelativeHumidity = hourlyRelativeHumidity[i];
            model.hourlyWindSpeed = hourlyWindSpeed[i];
            model.hourlySurfacePressure = hourlySurfacePressure[i];
            model.hourlyVisibility = hourlyVisibility[i];
            [hor addObject:model];
        }
        weatherModel.hourly = hor;
        dispatch_async(dispatch_get_main_queue(), ^{
            completion(weatherModel, error);
        });
    }];
    [task resume];
}

@end
