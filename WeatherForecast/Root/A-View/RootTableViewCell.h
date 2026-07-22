//
//  RootTableViewCell.h
//  WeatherForecast
//
//  Created by 秋雨梧桐叶落莳 on 2026/7/17.
//

#import <UIKit/UIKit.h>
#import "WeatherModel.h"

NS_ASSUME_NONNULL_BEGIN

@interface RootTableViewCell : UITableViewCell
- (void)configWithModel:(WeatherModel *)model;
@end

NS_ASSUME_NONNULL_END
