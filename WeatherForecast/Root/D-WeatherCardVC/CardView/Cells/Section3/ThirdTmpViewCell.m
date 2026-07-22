//
//  ThirdTmpViewCell.m
//  WeatherForecast
//
//  Created by 秋雨梧桐叶落莳 on 2026/7/21.
//

#import "ThirdTmpViewCell.h"
#import <Masonry/Masonry.h>
#import "WeatherCodeTool.h"

@interface ThirdTmpViewCell ()
@property (nonatomic, strong) UILabel *time;
@property (nonatomic, strong) UILabel *minT;
@property (nonatomic, strong) UILabel *maxT;
@property (nonatomic, strong) UIImageView *img;
@property (nonatomic, strong) UIView *backSlide;
@property (nonatomic, strong) UIView *upSlide;

@property (nonatomic, strong) DailyWeatherModel *model;
@end

@implementation ThirdTmpViewCell

- (instancetype)initWithStyle:(UITableViewCellStyle)style reuseIdentifier:(NSString *)reuseIdentifier {
    self = [super initWithStyle:style reuseIdentifier:reuseIdentifier];
    if (self) {
        [self setupUI];
    }
    return self;
}

- (void)setupUI {
    self.backgroundView = nil;
    self.backgroundColor = [UIColor clearColor];
    [self setupCard];
    [self setupMasonry];
}

- (void)setupCard {
    self.time = [[UILabel alloc] init];
    self.time.textColor = [UIColor whiteColor];
    self.time.font = [UIFont systemFontOfSize:19 weight:UIFontWeightMedium];
    [self.contentView addSubview:self.time];
    
    self.img = [[UIImageView alloc] init];
    [self.contentView addSubview:self.img];
    
    self.minT = [[UILabel alloc] init];
    self.minT.font = [UIFont systemFontOfSize:20 weight:UIFontWeightMedium];
    self.minT.textColor = [UIColor colorWithWhite:1 alpha:0.7];
    self.minT.highlighted = YES;
    [self.contentView addSubview:self.minT];
    
    self.maxT = [[UILabel alloc] init];
    self.maxT.font = [UIFont systemFontOfSize:20 weight:UIFontWeightMedium];
    self.maxT.textColor = [UIColor whiteColor];
    [self.contentView addSubview:self.maxT];
    
    self.backSlide = [[UIView alloc] init];
    self.backSlide.alpha = 0.08;
    self.backSlide.backgroundColor = [UIColor darkGrayColor];
    self.backSlide.clipsToBounds = YES;
    self.backSlide.layer.cornerRadius = 2;
    [self.contentView addSubview:self.backSlide];
    
    self.upSlide = [[UIView alloc] init];
    self.upSlide.clipsToBounds = YES;
    self.upSlide.layer.cornerRadius = 2;
    self.upSlide.backgroundColor = [UIColor systemOrangeColor];
    [self.contentView addSubview:self.upSlide];
}

- (void)setupMasonry {
    [self.time mas_makeConstraints:^(MASConstraintMaker *make) {
        make.left.centerY.equalTo(self.contentView);
    }];
    
    [self.img mas_makeConstraints:^(MASConstraintMaker *make) {
        make.left.equalTo(self.time.mas_right).offset(36);
        make.centerY.equalTo(self.contentView);
        make.width.height.mas_equalTo(24);
    }];
    
    [self.minT mas_makeConstraints:^(MASConstraintMaker *make) {
        make.left.equalTo(self.img.mas_right).offset(36);
        make.centerY.equalTo(self.contentView);
    }];
    
    [self.maxT mas_makeConstraints:^(MASConstraintMaker *make) {
        make.right.centerY.equalTo(self.contentView);
    }];
    
    [self.backSlide mas_makeConstraints:^(MASConstraintMaker *make) {
        make.left.equalTo(self.minT.mas_right).offset(10);
        make.centerY.equalTo(self.contentView);
        make.right.equalTo(self.maxT.mas_left).offset(-10);
        make.height.mas_equalTo(4);
    }];
    
    [self.upSlide mas_makeConstraints:^(MASConstraintMaker *make) {
        make.left.right.height.centerY.equalTo(self.backSlide);
    }];
}

- (void)configWithModel:(DailyWeatherModel *)model {
    self.model = model;
    NSString *oriTime = model.dailyTime;
    NSDateFormatter *datefmt = [[NSDateFormatter alloc] init];
    datefmt.dateFormat = @"yyyy-MM-dd";
    NSDate *date = [datefmt dateFromString:oriTime];
    NSInteger calender = [[NSCalendar currentCalendar] component:NSCalendarUnitWeekday fromDate:date];
    NSArray *week = @[@"周日", @"周一", @"周二", @"周三", @"周四", @"周五", @"周六"];
    self.time.text = week[calender - 1];
    self.minT.text = [NSString stringWithFormat:@"%d°", [model.dailyTemperatureMin intValue]];
    self.maxT.text = [NSString stringWithFormat:@"%d°", [model.dailyTemperatureMax intValue]];
    
    self.img.image = [UIImage systemImageNamed:[WeatherCodeTool weatherSymbolWithCode:model.dailyWeatherCode]];
    self.img.preferredSymbolConfiguration = [UIImageSymbolConfiguration configurationPreferringMulticolor];
}

- (void)layoutSubviews {
    [super layoutSubviews];
    if (!self.model) {
        return;
    }
    CGFloat selfMin = [self.model.dailyTemperatureMin doubleValue];
    CGFloat selfMax = [self.model.dailyTemperatureMax doubleValue];
    CGFloat halfWidth = 60;
    CGFloat left = halfWidth * (selfMin - self.lowT) / 15;
    CGFloat right = halfWidth * (self.hightT - selfMax) / 15;
    [self.upSlide mas_remakeConstraints:^(MASConstraintMaker *make) {
        make.height.centerY.equalTo(self.backSlide);
        make.left.equalTo(self.backSlide.mas_left).offset(left);
        make.right.equalTo(self.backSlide.mas_right).offset(-right);
    }];
}

- (void)isToday:(BOOL)today {
    if (!today) {
        return;
    }
    self.time.text = @"今天";
}

- (void)awakeFromNib {
    [super awakeFromNib];
}
- (void)setSelected:(BOOL)selected animated:(BOOL)animated {
    [super setSelected:selected animated:animated];
}
@end
