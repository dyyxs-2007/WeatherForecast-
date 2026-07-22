//
//  NetWorkManager.h
//  WeatherForecast
//
//  Created by 秋雨梧桐叶落莳 on 2026/7/17.
//

#import <Foundation/Foundation.h>
#import "CityModel.h"
#import "WeatherModel.h"

NS_ASSUME_NONNULL_BEGIN

@interface NetWorkManager : NSObject
+(instancetype)sharedNetWork;
- (NSURLSessionTask *)GET:(NSString *)http completion:(void(^)(NSArray *citys, NSError *error))completion;
- (void)GET:(NSString *)http Weather:(void(^)(WeatherModel *model, NSError *error))completion;
@end

NS_ASSUME_NONNULL_END
