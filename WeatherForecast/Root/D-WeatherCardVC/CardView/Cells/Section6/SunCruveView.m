//
//  SunCruveView.m
//  WeatherForecast
//
//  Created by 秋雨梧桐叶落莳 on 2026/7/22.
//

#import "SunCruveView.h"

@interface SunCruveView ()
@property (nonatomic, strong) CAShapeLayer *cruveLayer;
@property (nonatomic, strong) CALayer *sunLayer;

@property (nonatomic, assign) CGPoint startPoint;
@property (nonatomic, assign) CGPoint point1;
@property (nonatomic, assign) CGPoint point2;
@property (nonatomic, assign) CGPoint endPoint;

@property (nonatomic, assign) CGFloat progress;

@end

@implementation SunCruveView

- (instancetype)initWithFrame:(CGRect)frame
{
    self = [super initWithFrame:frame];
    if (self) {
        [self setupCruve];
    }
    return self;
}

- (void)setupCruve {
    self.cruveLayer = [CAShapeLayer layer];
    self.cruveLayer.strokeColor = [UIColor colorWithWhite:1 alpha:0.8].CGColor;
    self.cruveLayer.fillColor = [UIColor clearColor].CGColor;
    self.cruveLayer.lineWidth = 2;
    [self.layer addSublayer:self.cruveLayer];
    
    self.sunLayer = [CALayer layer];
    self.sunLayer.bounds = CGRectMake(0, 0, 8, 8);
    self.sunLayer.cornerRadius = 4;
    self.sunLayer.borderColor = [UIColor colorWithWhite:0.6 alpha:0.08].CGColor;
    self.sunLayer.borderWidth = 1;
    self.sunLayer.backgroundColor = [UIColor whiteColor].CGColor;
    [self.layer addSublayer:self.sunLayer];
}

- (void)layoutSubviews {
    [super layoutSubviews];
    CGFloat width = self.bounds.size.width;
    CGFloat height = self.bounds.size.height;
    
    self.startPoint = CGPointMake(0, height - 20);
    self.point1 = CGPointMake(width * 0.25, 0);
    self.point2 = CGPointMake(width * 0.75, 0);
    self.endPoint = CGPointMake(width, height - 20);
    
    UIBezierPath *path = [UIBezierPath bezierPath];
    [path moveToPoint:self.startPoint];
    [path addCurveToPoint:self.endPoint controlPoint1:self.point1 controlPoint2:self.point2];
    
    self.cruveLayer.path = path.CGPath;
    [self updateSun];
}

- (void)updateSun {
    CGPoint position = [self pointAtProgress:self.progress];
    self.sunLayer.position = position;
}

- (void)updateWithStartTime:(NSString *)startTime endTime:(NSString *)endTime currTime:(NSString *)currTime {
    CGFloat start = [self getMinite:startTime];
    CGFloat end = [self getMinite:endTime];
    CGFloat curr = [self getMinite:currTime];
    CGFloat progess = (curr - start) / (end - start);
    
    progess = MAX(0, MIN(progess, 1));
    self.progress = progess;
}

- (CGPoint)pointAtProgress:(CGFloat)t {
    CGFloat x = pow(1-t,3)*self.startPoint.x + 3*pow(1-t,2)*t*self.point1.x + 3*(1-t)*pow(t,2)*self.point2.x + pow(t,3)*self.endPoint.x;
    
    CGFloat y = pow(1-t,3)*self.startPoint.y + 3*pow(1-t,2)*t*self.point1.y + 3*(1-t)*pow(t,2)*self.point2.y + pow(t,3)*self.endPoint.y;
    
    return CGPointMake(x, y);
}

- (NSInteger)getMinite:(NSString *)time {
    NSArray *arr = [time componentsSeparatedByString:@":"];
    if (arr.count != 2) {
        return 0;
    }
    NSInteger hour = [arr[0] intValue];
    NSInteger mini = [arr[1] intValue];
    return hour * 60 + mini;
}

@end
