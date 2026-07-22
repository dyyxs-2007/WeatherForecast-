//
//  RainSeeSeventhCell.m
//  WeatherForecast
//
//  Created by 秋雨梧桐叶落莳 on 2026/7/20.
//

#import "RainSeeSeventhCell.h"
#import "GlassCard.h"
#import "HourlyWeatherModel.h"
#import <Masonry/Masonry.h>

@interface RainSeeSeventhCell ()
@property (nonatomic, strong) UIView *card;
@property (nonatomic, strong) GlassCard *leftCard;
@property (nonatomic, strong) GlassCard *rightCard;

@property (nonatomic, strong) UIImageView *leftImg;
@property (nonatomic, strong) UILabel *leftTitle;
@property (nonatomic, strong) UILabel *humidty;
@property (nonatomic, strong) UILabel *desc;

@property (nonatomic, strong) UIImageView *rightImg;
@property (nonatomic, strong) UILabel *rightTitle;
@property (nonatomic, strong) UILabel *seeLength;
@property (nonatomic, strong) UILabel *rightDesc;

@end

@implementation RainSeeSeventhCell

- (instancetype)initWithStyle:(UITableViewCellStyle)style reuseIdentifier:(NSString *)reuseIdentifier {
    self = [super initWithStyle:style reuseIdentifier:reuseIdentifier];
    if (self) {
        [self setupUI];
    }
    return self;
}

- (void)setupUI {
    [self setupSelf];
    [self setupLeftCell];
    [self setupRightCell];
}

- (void)setupSelf {
    self.backgroundView = nil;
    self.backgroundColor = [UIColor clearColor];
    
    self.card = [[UIView alloc] init];
    [self.contentView addSubview:self.card];
    [self.card mas_makeConstraints:^(MASConstraintMaker *make) {
        make.edges.equalTo(self.contentView);
    }];
    
    self.leftCard = [[GlassCard alloc] init];
    [self.leftCard setAlphaTo:0.9];
    [self.card addSubview:self.leftCard];
    [self.leftCard mas_makeConstraints:^(MASConstraintMaker *make) {
        make.left.equalTo(self.card);
        make.width.height.mas_equalTo(168);
        make.top.bottom.equalTo(self.card);
    }];
    
    self.rightCard = [[GlassCard alloc] init];
    [self.rightCard setAlphaTo:0.9];
    [self.card addSubview:self.rightCard];
    [self.rightCard mas_makeConstraints:^(MASConstraintMaker *make) {
        make.right.equalTo(self.card);
        make.width.height.mas_equalTo(168);
        make.top.bottom.equalTo(self.card);
    }];
}

- (void)setupLeftCell {
    self.leftImg = [[UIImageView alloc] initWithImage:[UIImage systemImageNamed:@"humidity.fill"]];
    self.leftImg.tintColor = [UIColor colorWithWhite:1 alpha:0.6];
    self.leftImg.contentMode = UIViewContentModeScaleAspectFit;
    [self.leftCard addSubview:self.leftImg];
    
    self.leftTitle = [[UILabel alloc] init];
    self.leftTitle.font = [UIFont systemFontOfSize:14];
    self.leftTitle.text = @"湿度";
    self.leftTitle.textColor = [UIColor colorWithWhite:1 alpha:0.6];
    [self.leftCard addSubview:self.leftTitle];
    
    self.humidty = [[UILabel alloc] init];
    self.humidty.font = [UIFont systemFontOfSize:34 weight:UIFontWeightMedium];
    self.humidty.textColor = [UIColor whiteColor];
    [self.leftCard addSubview:self.humidty];
    
    self.desc = [[UILabel alloc] init];
    self.desc.textColor = [UIColor whiteColor];
    self.desc.numberOfLines = 0;
    self.desc.font = [UIFont systemFontOfSize:16 weight:UIFontWeightRegular];
    [self.leftCard addSubview:self.desc];
    
    [self setupLeftMasonry];
}

- (void)setupLeftMasonry {
    [self.leftTitle mas_makeConstraints:^(MASConstraintMaker *make) {
        make.top.equalTo(self.leftCard.contentView);
        make.left.equalTo(self.leftCard.contentView).offset(24);
        make.height.mas_equalTo(18);
    }];
    [self.leftImg mas_makeConstraints:^(MASConstraintMaker *make) {
        make.right.equalTo(self.leftTitle.mas_left).offset(-4);
        make.top.equalTo(self.leftTitle);
        make.width.height.mas_equalTo(self.leftTitle.mas_height);
    }];
    
    [self.humidty mas_makeConstraints:^(MASConstraintMaker *make) {
        make.left.equalTo(self.leftCard.contentView).offset(2);
        make.top.equalTo(self.leftTitle.mas_bottom).offset(14);
    }];
    
    [self.desc mas_makeConstraints:^(MASConstraintMaker *make) {
        make.bottom.equalTo(self.leftCard.contentView);
        make.left.equalTo(self.leftCard.contentView);
        make.right.equalTo(self.leftCard.contentView);
    }];
}

- (void)setupRightCell {
    self.rightImg = [[UIImageView alloc] initWithImage:[UIImage systemImageNamed:@"eye.fill"]];
    self.rightImg.tintColor = [UIColor colorWithWhite:1 alpha:0.6];
    self.rightImg.contentMode = UIViewContentModeScaleAspectFit;
    [self.rightCard addSubview:self.rightImg];
    
    self.rightTitle = [[UILabel alloc] init];
    self.rightTitle.font = [UIFont systemFontOfSize:14];
    self.rightTitle.text = @"能见度";
    self.rightTitle.textColor = [UIColor colorWithWhite:1 alpha:0.6];
    [self.rightCard addSubview:self.rightTitle];
    
    self.seeLength = [[UILabel alloc] init];
    self.seeLength.font = [UIFont systemFontOfSize:34 weight:UIFontWeightMedium];
    self.seeLength.textColor = [UIColor whiteColor];
    [self.rightCard addSubview:self.seeLength];
    
    self.rightDesc = [[UILabel alloc] init];
    self.rightDesc.textColor = [UIColor whiteColor];
    self.rightDesc.numberOfLines = 0;
    self.rightDesc.font = [UIFont systemFontOfSize:16 weight:UIFontWeightRegular];
    [self.rightCard addSubview:self.rightDesc];
    [self setupRightMasonry];
}

- (void)setupRightMasonry {
    [self.rightTitle mas_makeConstraints:^(MASConstraintMaker *make) {
        make.top.equalTo(self.rightCard.contentView);
        make.left.equalTo(self.rightCard.contentView).offset(24);
        make.height.mas_equalTo(18);
    }];
    [self.rightImg mas_makeConstraints:^(MASConstraintMaker *make) {
        make.right.equalTo(self.rightTitle.mas_left).offset(-4);
        make.top.equalTo(self.rightTitle);
        make.width.height.mas_equalTo(self.rightTitle.mas_height);
    }];
    
    [self.seeLength mas_makeConstraints:^(MASConstraintMaker *make) {
        make.left.equalTo(self.rightCard.contentView).offset(2);
        make.top.equalTo(self.rightTitle.mas_bottom).offset(14);
    }];
    
    [self.rightDesc mas_makeConstraints:^(MASConstraintMaker *make) {
        make.bottom.equalTo(self.rightCard.contentView).offset(-4);
        make.left.equalTo(self.rightCard.contentView);
        make.right.equalTo(self.rightCard.contentView);
    }];
}

- (void)configWithModel:(WeatherModel *)weatherModel {
    self.weatherModel = weatherModel;
    CGFloat currTmp = [weatherModel.currentTemperature doubleValue];
    NSInteger humidty = [weatherModel.currentRelativeHumidity intValue];
    self.humidty.text = [NSString stringWithFormat:@"%ld%%", humidty];
    self.desc.text = [NSString stringWithFormat:@"目前露点温度为%.0lf°。", [self dewPointWithTemperature:currTmp relativeHumidity:humidty]];
    
    NSArray *hours = weatherModel.hourly;
    
    CGFloat sum = 0;
    for (int i = 0; i < 24; i++) {
        HourlyWeatherModel *hourModel = hours[i];
        sum += ([hourModel.hourlyVisibility doubleValue] / 1000);
    }
    sum /= 24;
    self.seeLength.text = [NSString stringWithFormat:@"%.0lf公里", sum];
    NSString *describ;
    if (sum < 0.5) {
        describ = @"视野极差。";
    } else if (sum >= 0.5 && sum < 0.9) {
        describ = @"视野很差。";
    } else if (sum >= 1 && sum < 1.9) {
        describ = @"能见度不佳。";
    } else if (sum >= 2 && sum < 3.9) {
        describ = @"视野一般。";
    } else if (sum >= 4 && sum < 9.9) {
        describ = @"视野尚可。";
    } else if (sum >= 10 && sum < 19.9) {
        describ = @"视野很好。";
    } else {
        describ = @"视野非常好。";
    }
    self.rightDesc.text = describ;
}

- (double)dewPointWithTemperature:(double)temp relativeHumidity:(double)rh{
    rh /= 100.0;
    double a = 17.27;
    double b = 237.3;
    double es = 0.61078 * exp( (a * temp) / (temp + b) );
    double e = rh * es;
    double lnE = log(e / 0.61078);
    double dew = (b * lnE) / (a - lnE);
    return dew;
}

- (void)awakeFromNib {
    [super awakeFromNib];
}
- (void)setSelected:(BOOL)selected animated:(BOOL)animated {
    [super setSelected:selected animated:animated];
}
@end
