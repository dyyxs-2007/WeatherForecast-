//
//  SunCruveView.h
//  WeatherForecast
//
//  Created by 秋雨梧桐叶落莳 on 2026/7/22.
//

#import <UIKit/UIKit.h>

NS_ASSUME_NONNULL_BEGIN

@interface SunCruveView : UIView
- (void)updateWithStartTime:(NSString *)startTime endTime:(NSString *)endTime currTime:(NSString *)currTime;
@end

NS_ASSUME_NONNULL_END
