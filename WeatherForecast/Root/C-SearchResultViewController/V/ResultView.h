//
//  ResultView.h
//  WeatherForecast
//
//  Created by 秋雨梧桐叶落莳 on 2026/7/17.
//

#import <UIKit/UIKit.h>

NS_ASSUME_NONNULL_BEGIN

@interface ResultView : UIView
@property (nonatomic, strong) UITableView *tableView;
@property (nonatomic, strong) UIView *nullCard;

@end

NS_ASSUME_NONNULL_END
