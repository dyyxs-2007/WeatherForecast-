//
//  BottomCardView.h
//  WeatherForecast
//
//  Created by 秋雨梧桐叶落莳 on 2026/7/21.
//

#import <UIKit/UIKit.h>

NS_ASSUME_NONNULL_BEGIN

@interface BottomCardView : UIView
- (void)configWithIndex:(NSInteger)index total:(NSInteger)all;
@property (nonatomic, copy) void(^tappedDisMiss)(void);
@end

NS_ASSUME_NONNULL_END
