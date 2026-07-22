//
//  WeatherCardViewController.h
//  WeatherForecast
//
//  Created by 秋雨梧桐叶落莳 on 2026/7/19.
//

#import <UIKit/UIKit.h>
#import "WeatherModel.h"
#import "HourlyWeatherModel.h"
#import "CardView.h"
#import "DailyWeatherModel.h"

NS_ASSUME_NONNULL_BEGIN

@interface WeatherCardViewController : UIViewController
- (void)configWithModel:(WeatherModel *)weatherModel;
@property (nonatomic, strong) CardView *cardView;
@end

NS_ASSUME_NONNULL_END
