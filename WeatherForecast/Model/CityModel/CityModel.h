//
//  CityModel.h
//  WeatherForecast
//
//  Created by 秋雨梧桐叶落莳 on 2026/7/17.
//

#import <Foundation/Foundation.h>

NS_ASSUME_NONNULL_BEGIN

@interface CityModel : NSObject
@property (nonatomic, copy) NSString *name;
@property (nonatomic, copy) NSString *admin1;
@property (nonatomic, copy) NSNumber *latitude;
@property (nonatomic, copy) NSNumber *longitude;
@property (nonatomic, assign) NSInteger ID;
@end

NS_ASSUME_NONNULL_END
