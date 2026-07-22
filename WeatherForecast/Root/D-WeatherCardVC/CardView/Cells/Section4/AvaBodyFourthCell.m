//
//  AvaBodyFourthCell.m
//  WeatherForecast
//
//  Created by 秋雨梧桐叶落莳 on 2026/7/20.
//

#import "AvaBodyFourthCell.h"
#import "GlassCard.h"
#import <Masonry/Masonry.h>
#import "DailyWeatherModel.h"

@interface AvaBodyFourthCell ()
@property (nonatomic, strong) UIView *card;
@property (nonatomic, strong) GlassCard *leftCard;
@property (nonatomic, strong) GlassCard *rightCard;

@property (nonatomic, strong) UIImageView *leftImg;
@property (nonatomic, strong) UILabel *leftTitle;
@property (nonatomic, strong) UILabel *moreTmp;
@property (nonatomic, strong) UILabel *desc;
@property (nonatomic, strong) UILabel *today;
@property (nonatomic, strong) UILabel *avarage;
@property (nonatomic, strong) UILabel *high;
@property (nonatomic, strong) UILabel *low;

@property (nonatomic, strong) UIImageView *rightImg;
@property (nonatomic, strong) UILabel *rightTitle;
@property (nonatomic, strong) UILabel *rightTmp;
@property (nonatomic, strong) UILabel *rightDesc;
@end

@implementation AvaBodyFourthCell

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
    self.leftImg = [[UIImageView alloc] initWithImage:[UIImage systemImageNamed:@"chart.line.uptrend.xyaxis"]];
    self.leftImg.tintColor = [UIColor colorWithWhite:1 alpha:0.6];
    [self.leftCard addSubview:self.leftImg];
    
    self.leftTitle = [[UILabel alloc] init];
    self.leftTitle.text = @"平均";
    self.leftTitle.font = [UIFont systemFontOfSize:14];
    self.leftTitle.textColor = [UIColor colorWithWhite:1 alpha:0.6];
    [self.leftCard addSubview:self.leftTitle];
    
    self.moreTmp = [[UILabel alloc] init];
    self.moreTmp.textColor = [UIColor whiteColor];
    self.moreTmp.font = [UIFont systemFontOfSize:30 weight:UIFontWeightMedium];
    [self.leftCard addSubview:self.moreTmp];
    
    self.desc = [[UILabel alloc] init];
    self.desc.textColor = [UIColor whiteColor];
    self.desc.font = [UIFont systemFontOfSize:18 weight:UIFontWeightMedium];
    [self.leftCard addSubview:self.desc];
    
    self.today = [[UILabel alloc] init];
    self.today.text = @"今天";
    self.today.textColor = [UIColor colorWithWhite:1 alpha:0.7];
    self.today.font = [UIFont systemFontOfSize:16];
    [self.leftCard addSubview:self.today];
    
    self.avarage = [[UILabel alloc] init];
    self.avarage.text = @"平均值";
    self.avarage.textColor = [UIColor colorWithWhite:1 alpha:0.7];
    self.avarage.font = [UIFont systemFontOfSize:16];
    [self.leftCard addSubview:self.avarage];
    
    self.high = [[UILabel alloc] init];
    self.high.font = [UIFont systemFontOfSize:16 weight:UIFontWeightMedium];
    self.high.textColor = [UIColor whiteColor];
    [self.leftCard addSubview:self.high];
    
    self.low = [[UILabel alloc] init];
    self.low.font = [UIFont systemFontOfSize:16 weight:UIFontWeightMedium];
    self.low.textColor = [UIColor whiteColor];
    [self.leftCard addSubview:self.low];
    
    [self leftMasonry];
}

- (void)leftMasonry {
    [self.leftTitle mas_makeConstraints:^(MASConstraintMaker *make) {
        make.top.equalTo(self.leftCard.contentView);
        make.left.equalTo(self.leftCard.contentView).offset(24);
        make.height.mas_equalTo(18);
    }];
    [self.leftImg mas_makeConstraints:^(MASConstraintMaker *make) {
        make.right.equalTo(self.leftTitle.mas_left).offset(-4);
        make.height.top.equalTo(self.leftTitle);
        make.width.equalTo(self.leftTitle.mas_height);
    }];
    [self.moreTmp mas_makeConstraints:^(MASConstraintMaker *make) {
        make.left.equalTo(self.leftCard.contentView);
        make.top.equalTo(self.leftTitle.mas_bottom).offset(16);
    }];
    [self.desc mas_makeConstraints:^(MASConstraintMaker *make) {
        make.top.equalTo(self.moreTmp.mas_bottom).offset(4);
        make.left.equalTo(self.leftCard.contentView);
    }];
    [self.avarage mas_makeConstraints:^(MASConstraintMaker *make) {
        make.left.bottom.equalTo(self.leftCard.contentView);
    }];
    [self.today mas_makeConstraints:^(MASConstraintMaker *make) {
        make.bottom.equalTo(self.avarage.mas_top).offset(-2);
        make.left.equalTo(self.leftCard.contentView);
    }];
    [self.high mas_makeConstraints:^(MASConstraintMaker *make) {
        make.centerY.equalTo(self.today);
        make.right.equalTo(self.leftCard.contentView);
    }];
    [self.low mas_makeConstraints:^(MASConstraintMaker *make) {
        make.centerY.equalTo(self.avarage);
        make.right.equalTo(self.leftCard.contentView);
    }];
}

- (void)setupRightCell {
    self.rightImg = [[UIImageView alloc] initWithImage:[UIImage systemImageNamed:@"thermometer.medium"]];
    self.rightImg.tintColor = [UIColor colorWithWhite:1 alpha:0.6];
    [self.rightCard addSubview:self.rightImg];
    
    self.rightTitle = [[UILabel alloc] init];
    self.rightTitle.text = @"体感温度";
    self.rightTitle.font = [UIFont systemFontOfSize:14];
    self.rightTitle.textColor = [UIColor colorWithWhite:1 alpha:0.6];
    [self.rightCard addSubview:self.rightTitle];
    
    self.rightTmp = [[UILabel alloc] init];
    self.rightTmp.font = [UIFont systemFontOfSize:34 weight:UIFontWeightMedium];
    self.rightTmp.textColor = [UIColor whiteColor];
    [self.rightCard addSubview:self.rightTmp];
    
    self.rightDesc = [[UILabel alloc] init];
    self.rightDesc.textColor = [UIColor whiteColor];
    self.rightDesc.font = [UIFont systemFontOfSize:18 weight:UIFontWeightRegular];
    [self.rightCard addSubview:self.rightDesc];
    
    [self rightMasonry];
}

- (void)rightMasonry {
    [self.rightTitle mas_makeConstraints:^(MASConstraintMaker *make) {
        make.top.equalTo(self.rightCard.contentView);
        make.left.equalTo(self.rightCard.contentView).offset(24);
        make.height.mas_equalTo(18);
    }];
    [self.rightImg mas_makeConstraints:^(MASConstraintMaker *make) {
        make.right.equalTo(self.rightTitle.mas_left).offset(-8);
        make.height.top.equalTo(self.rightTitle);
        make.width.mas_equalTo(self.rightTitle.mas_height).offset(-6);
    }];
    
    [self.rightTmp mas_makeConstraints:^(MASConstraintMaker *make) {
        make.left.equalTo(self.rightCard.contentView);
        make.top.equalTo(self.rightTitle.mas_bottom).offset(16);
    }];
    
    [self.rightDesc mas_makeConstraints:^(MASConstraintMaker *make) {
        make.left.bottom.equalTo(self.rightCard.contentView);
    }];
}

- (void)configWithModel:(WeatherModel *)weatherModel {
    self.weatherModel = weatherModel;
    NSArray *days = weatherModel.daily;
    NSInteger max = -100;
    NSInteger sum = 0;
    for (DailyWeatherModel *dayModel in days) {
        sum += [dayModel.dailyTemperatureMax intValue];
        max = max > [dayModel.dailyTemperatureMax intValue] ? max : [dayModel.dailyTemperatureMax intValue];
    }
    DailyWeatherModel *first = days.firstObject;
    NSInteger high = [first.dailyTemperatureMax intValue];
    NSInteger low = sum / 7;
    self.high.text = [NSString stringWithFormat:@"最高%ld°", high];
    self.low.text = [NSString stringWithFormat:@"最高%ld°", low];
    if (high > low) {
        self.moreTmp.text = [NSString stringWithFormat:@"+%ld°", high - low];
        self.desc.text = @"高于日均最高温";
    } else if (high < low) {
        self.moreTmp.text = [NSString stringWithFormat:@"-%ld°", low - high];
        self.desc.text = @"低于日均最高温";
    } else {
        self.moreTmp.text = @"+0";
        self.desc.text = @"与日均最高温相同";
    }
    
    NSInteger feltT = [weatherModel.currentApparentTemperature intValue];
    self.rightTmp.text = [NSString stringWithFormat:@"%ld°", feltT];
    self.rightDesc.text = feltT > [weatherModel.currentTemperature intValue] ? @"体感温度更高。" : @"体感温度更低。";
    if (feltT == [weatherModel.currentTemperature intValue]) {
        self.rightDesc.text = @"体感温度正常。";
    }
}

- (void)awakeFromNib {
    [super awakeFromNib];
}
- (void)setSelected:(BOOL)selected animated:(BOOL)animated {
    [super setSelected:selected animated:animated];
}
@end
