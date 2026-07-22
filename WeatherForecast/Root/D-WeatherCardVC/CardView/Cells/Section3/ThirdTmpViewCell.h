//
//  ThirdTmpViewCell.h
//  WeatherForecast
//
//  Created by 秋雨梧桐叶落莳 on 2026/7/21.
//

#import <UIKit/UIKit.h>
#import "DailyWeatherModel.h"

NS_ASSUME_NONNULL_BEGIN

@interface ThirdTmpViewCell : UITableViewCell
- (void)configWithModel:(DailyWeatherModel *)model;
@property (nonatomic, assign) CGFloat hightT;
@property (nonatomic, assign) CGFloat lowT;
- (void)isToday:(BOOL)today;
@end

NS_ASSUME_NONNULL_END
