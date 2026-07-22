//
//  ResultViewTableViewCell.h
//  WeatherForecast
//
//  Created by 秋雨梧桐叶落莳 on 2026/7/17.
//

#import <UIKit/UIKit.h>
#import "CityModel.h"

NS_ASSUME_NONNULL_BEGIN

@interface ResultViewTableViewCell : UITableViewCell
- (void)configWithModel:(CityModel *)model;
@end

NS_ASSUME_NONNULL_END
