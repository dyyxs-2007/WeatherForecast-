//
//  HourCollectionViewCell.m
//  WeatherForecast
//
//  Created by 秋雨梧桐叶落莳 on 2026/7/20.
//

#import "HourCollectionViewCell.h"
#import <Masonry/Masonry.h>
#import "WeatherCodeTool.h"

@interface HourCollectionViewCell ()
@property (nonatomic, strong) UILabel *time;
@property (nonatomic, strong) UILabel *temperature;
@property (nonatomic, strong) UIImageView *img;
@end

@implementation HourCollectionViewCell

- (instancetype)initWithFrame:(CGRect)frame
{
    self = [super initWithFrame:frame];
    if (self) {
        [self setupUI];
    }
    return self;
}

- (void)setupUI {
    self.backgroundView = nil;
    self.backgroundColor = [UIColor clearColor];
    
    self.time = [[UILabel alloc] init];
    self.time.font = [UIFont systemFontOfSize:14];
    self.time.textColor = [UIColor whiteColor];
    [self.contentView addSubview:self.time];
    
    self.img = [[UIImageView alloc] init];
    self.img.tintColor = [UIColor whiteColor];
    [self.contentView addSubview:self.img];
    
    self.temperature = [[UILabel alloc] init];
    self.temperature.font = [UIFont systemFontOfSize:19];
    self.temperature.textColor = [UIColor whiteColor];
    [self.contentView addSubview:self.temperature];
    
    [self.time mas_makeConstraints:^(MASConstraintMaker *make) {
        make.top.centerX.equalTo(self.contentView);
    }];
    [self.img mas_makeConstraints:^(MASConstraintMaker *make) {
        make.top.equalTo(self.time.mas_bottom).offset(8);
        make.centerX.equalTo(self.time);
        make.width.height.mas_equalTo(24);
    }];
    [self.temperature mas_makeConstraints:^(MASConstraintMaker *make) {
        make.top.equalTo(self.img.mas_bottom).offset(8);
        make.centerX.equalTo(self.img);
    }];
}

- (void)configWithHourModel:(HourlyWeatherModel *)hourModel {
    NSString *oriStr = hourModel.hourlyTime;
    NSDateFormatter *inputFmt = [[NSDateFormatter alloc] init];
    inputFmt.dateFormat = @"yyyy-MM-dd'T'HH:mm";
    NSDate *date = [inputFmt dateFromString:oriStr];
    NSInteger hour = [[NSCalendar currentCalendar] component:NSCalendarUnitHour fromDate:date];
    
    self.time.text = [NSString stringWithFormat:@"%ld时", hour];
    self.temperature.text = [NSString stringWithFormat:@"%d°", [hourModel.hourlyTemperature intValue]];
    self.img.image = [UIImage systemImageNamed:[WeatherCodeTool weatherSymbolWithCode:hourModel.hourlyWeatherCode isDay:(hour < 20 && hour > 6)]];
    self.img.preferredSymbolConfiguration = [UIImageSymbolConfiguration configurationPreferringMulticolor];
}

- (void)isCurrent {
    self.time.text = @"现在";
}
@end
