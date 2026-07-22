//
//  WeatherCodeTool.h
//  WeatherForecast
//
//  Created by 秋雨梧桐叶落莳 on 2026/7/19.
//

#import <Foundation/Foundation.h>

NS_ASSUME_NONNULL_BEGIN

@interface WeatherCodeTool : NSObject
+ (NSString *)weatherDescribWithCode:(NSNumber *)number;
+ (NSString *)weatherImageWithCode:(NSNumber *)number;
+ (NSString *)weatherBackgroundViewWithCode:(NSNumber *)number;
+ (NSString *)weatherSymbolWithCode:(NSNumber *)number;
+ (NSString *)weatherSymbolWithCode:(NSNumber *)number isDay:(BOOL)isDay;
@end

NS_ASSUME_NONNULL_END
