//
//  BottomCardView.m
//  WeatherForecast
//
//  Created by 秋雨梧桐叶落莳 on 2026/7/21.
//

#import "BottomCardView.h"
#import "GlassCard.h"
#import <Masonry/Masonry.h>

@interface BottomCardView ()
@property (nonatomic, strong) UIView *card;
@property (nonatomic, strong) UIImageView *map;
@property (nonatomic, strong) UIImageView *list;
@property (nonatomic, strong) UIPageControl *pageControl;
@end

@implementation BottomCardView

- (instancetype)initWithFrame:(CGRect)frame
{
    self = [super initWithFrame:frame];
    if (self) {
        [self setupUI];
    }
    return self;
}

- (void)setupUI {
    self.layer.borderColor = [UIColor colorWithWhite:1 alpha:0.08].CGColor;
    self.layer.borderWidth = 0.5;
    
    UIBlurEffect *effect = [UIBlurEffect effectWithStyle:UIBlurEffectStyleSystemUltraThinMaterial];
    UIVisualEffectView *blurView = [[UIVisualEffectView alloc] initWithEffect:effect];
    blurView.alpha = 0.9;
    blurView.backgroundColor = [[UIColor systemBlueColor] colorWithAlphaComponent:0.08];
    blurView.alpha = 1;
    [self addSubview:blurView];
    [blurView mas_makeConstraints:^(MASConstraintMaker *make) {
        make.edges.equalTo(self);
    }];
    
    self.card = [[UIView alloc] init];
    [self addSubview:self.card];
    [self.card mas_makeConstraints:^(MASConstraintMaker *make) {
        make.edges.equalTo(self);
        make.height.mas_equalTo(68);
    }];
    
    self.map = [[UIImageView alloc] initWithImage:[UIImage systemImageNamed:@"map"]];
    self.map.tintColor = [UIColor whiteColor];
    [self.card addSubview:self.map];
    
    self.list = [[UIImageView alloc] initWithImage:[UIImage systemImageNamed:@"list.bullet"]];
    self.list.tintColor = [UIColor whiteColor];
    self.list.userInteractionEnabled = YES;
    [self.card addSubview:self.list];
    
    self.pageControl = [[UIPageControl alloc] init];
    self.pageControl.currentPageIndicatorTintColor = [UIColor whiteColor];
    self.pageControl.userInteractionEnabled = NO;
    self.pageControl.pageIndicatorTintColor = [UIColor lightGrayColor];
    [self.card addSubview:self.pageControl];
    
    [self.map mas_makeConstraints:^(MASConstraintMaker *make) {
        make.left.equalTo(self.card).offset(24);
        make.top.equalTo(self.card).offset(16);
        make.height.width.mas_equalTo(24);
    }];
    
    [self.list mas_makeConstraints:^(MASConstraintMaker *make) {
        make.right.equalTo(self.card).offset(-24);
        make.top.equalTo(self.card).offset(16);
        make.height.width.mas_equalTo(24);
    }];
    
    [self.pageControl mas_makeConstraints:^(MASConstraintMaker *make) {
        make.centerX.equalTo(self.card);
        make.top.equalTo(self.map);
    }];
    
    UIView *sepa = [[UIView alloc] init];
    sepa.backgroundColor = [UIColor colorWithWhite:1 alpha:0.18];
    [self.card addSubview:sepa];
    [sepa mas_makeConstraints:^(MASConstraintMaker *make) {
        make.left.right.top.equalTo(self.card);
        make.height.mas_equalTo(0.5);
    }];
    
    UITapGestureRecognizer *tap = [[UITapGestureRecognizer alloc] initWithTarget:self action:@selector(tapped)];
    [self.list addGestureRecognizer:tap];
}

- (void)tapped {
    if (self.tappedDisMiss) {
        self.tappedDisMiss();
    }
}

- (void)configWithIndex:(NSInteger)index total:(NSInteger)all {
    self.pageControl.numberOfPages = all;
    self.pageControl.currentPage = index;
}

@end
