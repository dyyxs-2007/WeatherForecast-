//
//  UVSunSetSixthCell.m
//  WeatherForecast
//
//  Created by 秋雨梧桐叶落莳 on 2026/7/20.
//

#import "UVSunSetSixthCell.h"
#import "DailyWeatherModel.h"
#import "GlassCard.h"
#import <Masonry/Masonry.h>
#import "SunCruveView.h"

@interface UVSunSetSixthCell ()
@property (nonatomic, strong) UIView *card;
@property (nonatomic, strong) GlassCard *leftCard;
@property (nonatomic, strong) GlassCard *rightCard;

@property (nonatomic, strong) UIImageView *leftImg;
@property (nonatomic, strong) UILabel *leftTitle;
@property (nonatomic, strong) UILabel *UVNumber;
@property (nonatomic, strong) UILabel *desc;
@property (nonatomic, strong) UIImageView *progress;
@property (nonatomic, strong) UILabel *care;
@property (nonatomic, strong) UIView *pointer;

@property (nonatomic, strong) UIImageView *rightImg;
@property (nonatomic, strong) UILabel *rightTitle;
@property (nonatomic, strong) UILabel *rightSunset;
@property (nonatomic, strong) UILabel *rightSunRise;

@property (nonatomic, assign) CGFloat uvPointNumber;

@property (nonatomic, strong) SunCruveView *sunCruve;
@end

@implementation UVSunSetSixthCell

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

- (void)setupRightCell {
    self.rightImg = [[UIImageView alloc] init];
    self.rightImg.tintColor = [UIColor colorWithWhite:1 alpha:0.6];
    self.rightImg.contentMode = UIViewContentModeScaleAspectFit;
    [self.rightCard addSubview:self.rightImg];
    
    self.rightTitle = [[UILabel alloc] init];
    self.rightTitle.font = [UIFont systemFontOfSize:14];
    self.rightTitle.textColor = [UIColor colorWithWhite:1 alpha:0.6];
    [self.rightCard addSubview:self.rightTitle];
    
    self.rightSunset = [[UILabel alloc] init];
    self.rightSunset.font = [UIFont systemFontOfSize:32 weight:UIFontWeightMedium];
    self.rightSunset.textColor = [UIColor whiteColor];
    [self.rightCard addSubview:self.rightSunset];
    
    self.rightSunRise = [[UILabel alloc] init];
    self.rightSunRise.textColor = [UIColor whiteColor];
    self.rightSunRise.font = [UIFont systemFontOfSize:16 weight:UIFontWeightRegular];
    [self.rightCard addSubview:self.rightSunRise];
    
    self.sunCruve = [[SunCruveView alloc] init];
    [self.rightCard addSubview:self.sunCruve];
    
    [self rightMasonry];
}

- (void)rightMasonry {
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
    
    [self.rightSunset mas_makeConstraints:^(MASConstraintMaker *make) {
        make.left.equalTo(self.rightCard.contentView);
        make.top.equalTo(self.rightTitle.mas_bottom).offset(14);
    }];
    
    [self.rightSunRise mas_makeConstraints:^(MASConstraintMaker *make) {
        make.left.bottom.equalTo(self.rightCard.contentView);
    }];
    
    [self.sunCruve mas_makeConstraints:^(MASConstraintMaker *make) {
        make.left.right.equalTo(self.rightCard.contentView);
        make.top.equalTo(self.rightSunset.mas_bottom).offset(4);
        make.bottom.equalTo(self.rightSunRise.mas_top).offset(-4);
    }];
}

- (void)setupLeftCell {
    self.leftImg = [[UIImageView alloc] initWithImage:[UIImage systemImageNamed:@"sun.max.fill"]];
    self.leftImg.tintColor = [UIColor colorWithWhite:1 alpha:0.6];
    self.leftImg.contentMode = UIViewContentModeScaleAspectFit;
    [self.leftCard addSubview:self.leftImg];
    
    self.leftTitle = [[UILabel alloc] init];
    self.leftTitle.font = [UIFont systemFontOfSize:14];
    self.leftTitle.text = @"紫外线指数";
    self.leftTitle.textColor = [UIColor colorWithWhite:1 alpha:0.6];
    [self.leftCard addSubview:self.leftTitle];
    
    self.UVNumber = [[UILabel alloc] init];
    self.UVNumber.font = [UIFont systemFontOfSize:32 weight:UIFontWeightMedium];
    self.UVNumber.textColor = [UIColor whiteColor];
    [self.leftCard addSubview:self.UVNumber];
    
    self.desc = [[UILabel alloc] init];
    self.desc.textColor = [UIColor whiteColor];
    self.desc.font = [UIFont systemFontOfSize:22 weight:UIFontWeightMedium];
    [self.leftCard addSubview:self.desc];
    
    self.progress = [[UIImageView alloc] initWithImage:[[UIImage imageNamed:@"UVSlider"] imageWithRenderingMode:UIImageRenderingModeAlwaysOriginal]];
    [self.leftCard addSubview:self.progress];
    
    self.care = [[UILabel alloc] init];
    self.care.textColor = [UIColor whiteColor];
    self.care.text = @"请注意防晒。";
    self.care.font = [UIFont systemFontOfSize:16 weight:UIFontWeightRegular];
    [self.leftCard addSubview:self.care];
    
    self.pointer = [[UIView alloc] init];
    self.pointer.clipsToBounds = YES;
    self.pointer.layer.cornerRadius = 3;
    self.pointer.backgroundColor = [UIColor whiteColor];
    [self.progress addSubview:self.pointer];
    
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
    
    [self.UVNumber mas_makeConstraints:^(MASConstraintMaker *make) {
        make.left.equalTo(self.leftCard.contentView).offset(2);
        make.top.equalTo(self.leftTitle.mas_bottom).offset(14);
    }];
    [self.desc mas_makeConstraints:^(MASConstraintMaker *make) {
        make.top.equalTo(self.UVNumber.mas_bottom);
        make.left.equalTo(self.leftCard.contentView);
    }];
    [self.progress mas_makeConstraints:^(MASConstraintMaker *make) {
        make.left.right.equalTo(self.leftCard.contentView);
        make.top.equalTo(self.desc.mas_bottom).offset(12);
        make.height.mas_equalTo(5);
    }];
    [self.care mas_makeConstraints:^(MASConstraintMaker *make) {
        make.left.bottom.equalTo(self.leftCard.contentView);
    }];
    [self.pointer mas_makeConstraints:^(MASConstraintMaker *make) {
        make.height.width.mas_equalTo(6);
        make.center.equalTo(self.progress);
    }];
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

- (void)configWithModel:(WeatherModel *)weatherModel {
    
    DailyWeatherModel *dailyModel = weatherModel.daily.firstObject;
    NSString *oriSunRise = dailyModel.dailySunrise;
    NSString *oriSunSet = dailyModel.dailySunset;
    NSDateFormatter *datefmt = [[NSDateFormatter alloc] init];
    datefmt.dateFormat = @"yyyy-MM-dd'T'HH:mm";
    NSDate *dateSunrise = [datefmt dateFromString:oriSunRise];
    NSDate *dateSunset = [datefmt dateFromString:oriSunSet];
    NSDate *currTime = [datefmt dateFromString:weatherModel.currentTime];
    NSDateFormatter *outPut = [[NSDateFormatter alloc] init];
    outPut.dateFormat = @"HH:mm";
    NSString *sunRise = [outPut stringFromDate:dateSunrise];
    NSString *sunSet = [outPut stringFromDate:dateSunset];
    NSString *curr = [outPut stringFromDate:currTime];
    
    if (weatherModel.currentIsday) {
        self.rightTitle.text = @"日落";
        self.rightImg.image = [UIImage systemImageNamed:@"sunset.fill"];
        self.rightSunRise.text = [NSString stringWithFormat:@"日出: %@", sunRise];
        self.rightSunset.text = sunSet;
        [self.sunCruve updateWithStartTime:sunRise endTime:sunSet currTime:curr];
    } else {
        self.rightTitle.text = @"日出";
        self.rightImg.image = [UIImage systemImageNamed:@"sunrise.fill"];
        self.rightSunRise.text = [NSString stringWithFormat:@"日落: %@", sunSet];
        self.rightSunset.text = sunRise;
    }
    
    CGFloat uvNumber = [dailyModel.dailyUVIndexMax doubleValue];
    self.UVNumber.text = [NSString stringWithFormat:@"%.0lf", uvNumber];
    if (uvNumber <= 2) {
        self.desc.text = @"低";
    } else if (uvNumber > 2 && uvNumber <= 5) {
        self.desc.text = @"中等";
    } else if (uvNumber > 5 && uvNumber <= 7) {
        self.desc.text = @"高";
    } else if (uvNumber > 7 && uvNumber <= 10) {
        self.desc.text = @"很高";
    } else {
        self.desc.text = @"极高";
    }
    self.uvPointNumber = uvNumber;
}

- (void)layoutSubviews {
    [super layoutSubviews];
    if (!self.uvPointNumber) {
        return;
    }
    CGFloat width = self.progress.bounds.size.width - 5;
    CGFloat offset = width * self.uvPointNumber / 11;
    [self.pointer mas_updateConstraints:^(MASConstraintMaker *make) {
        make.centerX.equalTo(self.progress.mas_left).offset(offset);
    }];
}

- (void)awakeFromNib {
    [super awakeFromNib];
}
- (void)setSelected:(BOOL)selected animated:(BOOL)animated {
    [super setSelected:selected animated:animated];
}
@end
