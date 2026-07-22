//
//  WeathersInstance.h
//  WeatherForecast
//
//  Created by 秋雨梧桐叶落莳 on 2026/7/22.
//

#import <Foundation/Foundation.h>

NS_ASSUME_NONNULL_BEGIN

@interface WeathersInstance : NSObject
+ (instancetype)sharedInstance;
@property (nonatomic, strong) NSMutableDictionary *dict;
@end

NS_ASSUME_NONNULL_END
