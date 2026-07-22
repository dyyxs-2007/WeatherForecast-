//
//  GlassCard.h
//  WeatherForecast
//
//  Created by 秋雨梧桐叶落莳 on 2026/7/17.
//

#import <UIKit/UIKit.h>

NS_ASSUME_NONNULL_BEGIN

@interface GlassCard : UIView
@property (nonatomic, strong, readonly) UIView *contentView;
- (void)setupImage:(UIImage *)image;
- (void)setAlphaTo:(CGFloat)newAlpha;
@end

NS_ASSUME_NONNULL_END
