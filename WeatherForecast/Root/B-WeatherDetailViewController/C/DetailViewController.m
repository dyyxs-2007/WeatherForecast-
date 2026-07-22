//
//  DetailViewController.m
//  WeatherForecast
//
//  Created by 秋雨梧桐叶落莳 on 2026/7/17.
//

#import "DetailViewController.h"
#import <Masonry/Masonry.h>
#import "WeatherCardViewController.h"

@interface DetailViewController () <UIGestureRecognizerDelegate>
@property (nonatomic, strong) WeatherCardViewController *weatherCardVC;
@property (nonatomic, strong) UIPanGestureRecognizer *pan;
@end

@implementation DetailViewController

- (void)viewDidLoad {
    [super viewDidLoad];
    [self setupBar];
    [self setupCard];
    [self setupPanGesture];
}

- (void)setupCard {
    self.view.clipsToBounds = YES;
    self.view.layer.cornerRadius = 32;
    self.weatherCardVC = [[WeatherCardViewController alloc] init];
    [self addChildViewController:self.weatherCardVC];
    [self.view addSubview:self.weatherCardVC.view];
    [self.weatherCardVC.view mas_makeConstraints:^(MASConstraintMaker *make) {
        make.edges.equalTo(self.view);
    }];
    [self.weatherCardVC didMoveToParentViewController:self];
    [self.weatherCardVC configWithModel:self.model];
}

- (void)configWithModel:(WeatherModel *)model {
    self.model = model;
}

- (void)setupBar {
    UIBarButtonItem *cancel = [[UIBarButtonItem alloc] initWithTitle:@"取消" style:UIBarButtonItemStylePlain target:self action:@selector(disMissSelf)];
    self.navigationItem.leftBarButtonItem = cancel;
}

- (void)disMissSelf {
    CGPoint trans = [self.pan translationInView:self.view];
    CGRect frame = self.view.frame;
    frame.origin.y += trans.y;
    if (frame.origin.y < 0) {
        frame.origin.y = 0;
    }
    self.view.frame = frame;
    [self.pan setTranslation:CGPointZero inView:self.view];
    if (self.pan.state == UIGestureRecognizerStateEnded || self.pan.state == UIGestureRecognizerStateCancelled) {
        CGPoint velocity = [self.pan velocityInView:self.view];
        if (velocity.y > 100 || self.view.frame.origin.y > self.view.bounds.size.height * 0.4) {
            if (self.dismissDetail) {
                self.dismissDetail();
            }
        } else {
            [UIView animateWithDuration:0.2 animations:^{
                CGRect frame = self.view.frame;
                frame.origin.y = 0;
                self.view.frame = frame;
            }];
        }
    }
}

- (void)setupPanGesture {
    UIPanGestureRecognizer *pan = [[UIPanGestureRecognizer alloc] initWithTarget:self action:@selector(disMissSelf)];
    self.pan = pan;
    pan.delegate = self;
    [self.view addGestureRecognizer:pan];
}

- (BOOL)gestureRecognizerShouldBegin:(UIGestureRecognizer *)gestureRecognizer {
    UIPanGestureRecognizer *pan = (UIPanGestureRecognizer *)gestureRecognizer;
    CGPoint velocity = [pan velocityInView:self.view];
    return (fabs(velocity.y) > fabs(velocity.x)) && velocity.y > 0;
}

@end
