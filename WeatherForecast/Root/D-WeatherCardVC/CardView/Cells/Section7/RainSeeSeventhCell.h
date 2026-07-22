//
//  RainSeeSeventhCell.h
//  WeatherForecast
//
//  Created by 秋雨梧桐叶落莳 on 2026/7/20.
//

#import <UIKit/UIKit.h>
#import "WeatherModel.h"

NS_ASSUME_NONNULL_BEGIN

@interface RainSeeSeventhCell : UITableViewCell
- (void)configWithModel:(WeatherModel *)weatherModel;
@property (nonatomic, strong) WeatherModel *weatherModel;

@end

NS_ASSUME_NONNULL_END
