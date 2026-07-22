//
//  SheetCardViewController.h
//  WeatherForecast
//
//  Created by 秋雨梧桐叶落莳 on 2026/7/18.
//

#import <UIKit/UIKit.h>
#import "CityModel.h"
#import "WeatherModel.h"

NS_ASSUME_NONNULL_BEGIN

@protocol SheetCardDelegate <NSObject>
- (void)addWeather:(WeatherModel *)weatherModel;
- (void)closeSearch;
@end

@interface SheetCardViewController : UIViewController
@property (nonatomic, weak) id<SheetCardDelegate> delegate;
- (void)configWithModel:(CityModel *)city;
@end

NS_ASSUME_NONNULL_END
