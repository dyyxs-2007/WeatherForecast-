//
//  GlassCard.m
//  WeatherForecast
//
//  Created by 秋雨梧桐叶落莳 on 2026/7/17.
//

#import "GlassCard.h"
#import <Masonry/Masonry.h>

@interface GlassCard ()
@property (nonatomic, strong, readwrite) UIView *contentView;
@property (nonatomic, strong) UIView *overLay;
@property (nonatomic, strong) UIVisualEffectView *effectView;
@property (nonatomic, strong) UIImageView *imageView;

@end

@implementation GlassCard

- (instancetype)initWithFrame:(CGRect)frame
{
    self = [super initWithFrame:frame];
    if (self) {
        [self setupUI];
    }
    return self;
}

- (void)setupUI {
    [self setupCard];
    [self setupMasonry];
}

- (void)setupCard {
    self.layer.cornerRadius = 24;
    self.clipsToBounds = YES;
    self.layer.borderColor = [UIColor colorWithWhite:1 alpha:0.08].CGColor;
    self.layer.borderWidth = 0.5;
    
    self.imageView = [[UIImageView alloc] init];
    self.imageView.contentMode = UIViewContentModeScaleAspectFill;
    self.imageView.clipsToBounds = YES;
    [self addSubview:self.imageView];
    
    UIBlurEffect *effect = [UIBlurEffect effectWithStyle:UIBlurEffectStyleRegular];
    self.effectView = [[UIVisualEffectView alloc] initWithEffect:effect];
    self.effectView.alpha = 0.6;
    [self addSubview:self.effectView];
    
    
    
    self.overLay = [[UIView alloc] init];
    self.overLay.backgroundColor = [UIColor colorWithWhite:1 alpha:0.08];
    [self addSubview:self.overLay];
    
    self.contentView = [[UIView alloc] init];
    [self addSubview:self.contentView];
}

- (void)setupMasonry {
    [self.effectView mas_makeConstraints:^(MASConstraintMaker *make) {
        make.edges.equalTo(self);
    }];
    [self.imageView mas_makeConstraints:^(MASConstraintMaker *make) {
        make.edges.equalTo(self);
    }];
    [self.overLay mas_makeConstraints:^(MASConstraintMaker *make) {
        make.edges.equalTo(self);
    }];
    [self.contentView mas_makeConstraints:^(MASConstraintMaker *make) {
        make.edges.equalTo(self).insets(UIEdgeInsetsMake(9, 14, 9, 14));
    }];
}

- (void)setupImage:(UIImage *)image {
    self.imageView.image = image;
}

- (void)setAlphaTo:(CGFloat)newAlpha {
    self.effectView.alpha = newAlpha;
    self.effectView.contentView.backgroundColor = [[UIColor systemBlueColor] colorWithAlphaComponent:0.08];
    //self.overLay.backgroundColor = [[UIColor blackColor] colorWithAlphaComponent:0.08];
    self.layer.cornerRadius = 14;
}

@end
