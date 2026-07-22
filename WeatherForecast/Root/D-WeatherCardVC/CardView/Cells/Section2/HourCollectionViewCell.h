//
//  HourCollectionViewCell.h
//  WeatherForecast
//
//  Created by 秋雨梧桐叶落莳 on 2026/7/20.
//

#import <UIKit/UIKit.h>
#import "HourlyWeatherModel.h"

NS_ASSUME_NONNULL_BEGIN

@interface HourCollectionViewCell : UICollectionViewCell
- (void)configWithHourModel:(HourlyWeatherModel *)hourModel;
- (void)isCurrent;
@end

NS_ASSUME_NONNULL_END
