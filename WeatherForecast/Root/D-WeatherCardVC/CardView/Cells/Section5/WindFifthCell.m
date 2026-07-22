//
//  WindFifthCell.m
//  WeatherForecast
//
//  Created by 秋雨梧桐叶落莳 on 2026/7/20.
//

#import "WindFifthCell.h"
#import "GlassCard.h"
#import <Masonry/Masonry.h>

@interface WindFifthCell ()
@property (nonatomic, strong) GlassCard *card;
@property (nonatomic, strong) UIImageView *img;
@property (nonatomic, strong) UILabel *titleLabel;

@property (nonatomic, strong) UILabel *windPower;
@property (nonatomic, strong) UILabel *powerLabel;

@property (nonatomic, strong) UILabel *windSpeed;
@property (nonatomic, strong) UILabel *speedLabel;

@property (nonatomic, strong) UILabel *windDirection;
@property (nonatomic, strong) UILabel *directionLabel;

@property (nonatomic, strong) UIImageView *compass;
@property (nonatomic, strong) UIImageView *arrow;

@property (nonatomic, strong) UIView *sp1;
@property (nonatomic, strong) UIView *sp2;


@end

@implementation WindFifthCell

- (instancetype)initWithStyle:(UITableViewCellStyle)style reuseIdentifier:(NSString *)reuseIdentifier {
    self = [super initWithStyle:style reuseIdentifier:reuseIdentifier];
    if (self) {
        [self setupUI];
    }
    return self;
}

- (void)setupUI {
    [self setupSelf];
    [self setupCard];
}

- (void)setupCard {
    self.img = [[UIImageView alloc] initWithImage:[UIImage systemImageNamed:@"wind"]];
    self.img.tintColor = [UIColor colorWithWhite:1 alpha:0.6];
    [self.card.contentView addSubview:self.img];
    
    self.titleLabel = [[UILabel alloc] init];
    self.titleLabel.text = @"风";
    self.titleLabel.font = [UIFont systemFontOfSize:14];
    self.titleLabel.textColor = [UIColor colorWithWhite:1 alpha:0.6];
    [self.card.contentView addSubview:self.titleLabel];
    
    self.windPower = [[UILabel alloc] init];
    self.windPower.text = @"风力";
    self.windPower.font = [UIFont systemFontOfSize:18 weight:UIFontWeightMedium];
    self.windPower.textColor = [UIColor whiteColor];
    [self.card.contentView addSubview:self.windPower];
    
    self.powerLabel = [[UILabel alloc] init];
    self.powerLabel.font = [UIFont systemFontOfSize:16 weight:UIFontWeightRegular];
    self.powerLabel.textColor = [UIColor colorWithWhite:1 alpha:0.8];
    [self.card.contentView addSubview:self.powerLabel];
    
    self.sp1 = [[UIView alloc] init];
    self.sp1.backgroundColor = [UIColor systemGray5Color];
    self.sp1.alpha = 0.6;
    [self.card.contentView addSubview:self.sp1];
    
    self.windSpeed = [[UILabel alloc] init];
    self.windSpeed.text = @"阵风";
    self.windSpeed.font = [UIFont systemFontOfSize:18 weight:UIFontWeightMedium];
    self.windSpeed.textColor = [UIColor whiteColor];
    [self.card.contentView addSubview:self.windSpeed];
    
    self.speedLabel = [[UILabel alloc] init];
    self.speedLabel.font = [UIFont systemFontOfSize:16 weight:UIFontWeightRegular];
    self.speedLabel.textColor = [UIColor colorWithWhite:1 alpha:0.8];
    [self.card.contentView addSubview:self.speedLabel];
    
    self.sp2 = [[UIView alloc] init];
    self.sp2.backgroundColor = [UIColor systemGray5Color];
    self.sp2.alpha = 0.6;
    [self.card.contentView addSubview:self.sp2];
    
    self.windDirection = [[UILabel alloc] init];
    self.windDirection.text = @"方向";
    self.windDirection.font = [UIFont systemFontOfSize:18 weight:UIFontWeightMedium];
    self.windDirection.textColor = [UIColor whiteColor];
    [self.card.contentView addSubview:self.windDirection];
    
    self.directionLabel = [[UILabel alloc] init];
    self.directionLabel.font = [UIFont systemFontOfSize:16 weight:UIFontWeightRegular];
    self.directionLabel.textColor = [UIColor colorWithWhite:1 alpha:0.8];
    [self.card.contentView addSubview:self.directionLabel];
    
    self.compass = [[UIImageView alloc] initWithImage:[[UIImage imageNamed:@"compass"] imageWithRenderingMode:UIImageRenderingModeAlwaysOriginal]];
    self.compass.alpha = 0.65;
    [self.card.contentView addSubview:self.compass];
    
    self.arrow = [[UIImageView alloc] initWithImage:[UIImage systemImageNamed:@"arrow.down"]];
    self.arrow.tintColor = [UIColor whiteColor];
    [self.compass addSubview:self.arrow];
    
    [self setupMasonry];
}

- (void)setupMasonry {
    [self.titleLabel mas_makeConstraints:^(MASConstraintMaker *make) {
        make.top.equalTo(self.card.contentView);
        make.left.equalTo(self.card.contentView).offset(24);
        make.height.mas_equalTo(18);
    }];
    [self.img mas_makeConstraints:^(MASConstraintMaker *make) {
        make.right.equalTo(self.titleLabel.mas_left).offset(-4);
        make.height.top.equalTo(self.titleLabel);
        make.width.equalTo(self.titleLabel.mas_height);
    }];
    
    [self.windPower mas_makeConstraints:^(MASConstraintMaker *make) {
        make.top.equalTo(self.titleLabel.mas_bottom).offset(20);
        make.left.equalTo(self.card.contentView);
    }];
    [self.powerLabel mas_makeConstraints:^(MASConstraintMaker *make) {
        make.centerY.equalTo(self.windPower);
        make.left.equalTo(self.windPower.mas_right).offset(120);
    }];
    
    [self.sp1 mas_makeConstraints:^(MASConstraintMaker *make) {
        make.top.equalTo(self.windPower.mas_bottom).offset(10);
        make.height.mas_equalTo(0.5);
        make.left.equalTo(self.windPower);
        make.right.equalTo(self.powerLabel);
    }];
    
    [self.windSpeed mas_makeConstraints:^(MASConstraintMaker *make) {
        make.top.equalTo(self.sp1.mas_bottom).offset(10);
        make.left.equalTo(self.card.contentView);
    }];
    [self.speedLabel mas_makeConstraints:^(MASConstraintMaker *make) {
        make.centerY.equalTo(self.windSpeed);
        make.right.equalTo(self.powerLabel);
    }];
    
    [self.sp2 mas_makeConstraints:^(MASConstraintMaker *make) {
        make.top.equalTo(self.windSpeed.mas_bottom).offset(10);
        make.height.mas_equalTo(0.5);
        make.left.equalTo(self.windPower);
        make.right.equalTo(self.speedLabel);
    }];
    
    [self.windDirection mas_makeConstraints:^(MASConstraintMaker *make) {
        make.top.equalTo(self.sp2.mas_bottom).offset(10);
        make.left.equalTo(self.card.contentView);
        make.bottom.equalTo(self.card.contentView).offset(-16);
    }];
    [self.directionLabel mas_makeConstraints:^(MASConstraintMaker *make) {
        make.centerY.equalTo(self.windDirection);
        make.right.equalTo(self.powerLabel);
    }];
    
    [self.compass mas_makeConstraints:^(MASConstraintMaker *make) {
        make.right.bottom.equalTo(self.contentView);
        make.height.width.mas_equalTo(160);
    }];
    [self.arrow mas_makeConstraints:^(MASConstraintMaker *make) {
        make.centerX.equalTo(self.compass);
        make.centerY.equalTo(self.compass).offset(-4);
        make.height.width.mas_equalTo(36);
    }];
}

- (void)setupSelf {
    self.backgroundView = nil;
    self.backgroundColor = [UIColor clearColor];
    self.card = [[GlassCard alloc] init];
    [self.card setAlphaTo:0.8];
    [self.contentView addSubview:self.card];
    [self.card mas_makeConstraints:^(MASConstraintMaker *make) {
        make.edges.equalTo(self.contentView);
    }];
}

- (void)configWithModel:(WeatherModel *)weatherModel {
    self.weatherModel = weatherModel;
    NSInteger dire = [weatherModel.currentWindDirection intValue];
    CGFloat rad = dire * M_PI / 180;
    self.arrow.transform = CGAffineTransformMakeRotation(rad);
    
    NSInteger speed = [weatherModel.currentWindSpeed doubleValue] / 3.6;
    self.speedLabel.text = [NSString stringWithFormat:@"%ld米/秒", speed];
    
    NSArray *arr = @[@"北风", @"东风", @"南风", @"西风"];
    self.directionLabel.text = [NSString stringWithFormat:@"%@%ld°", arr[(dire / 90) % 4], dire % 90];
    
    self.powerLabel.text = [NSString stringWithFormat:@"%ld级", [self windLevelFromKmPerHour:[weatherModel.currentWindSpeed doubleValue]]];
}

- (void)awakeFromNib {
    [super awakeFromNib];
}
- (void)setSelected:(BOOL)selected animated:(BOOL)animated {
    [super setSelected:selected animated:animated];
}

- (NSInteger)windLevelFromKmPerHour:(CGFloat)kmPerHour {
    CGFloat mps = kmPerHour / 3.6;
    if (mps < 0.3) return 0;
    if (mps < 1.6) return 1;
    if (mps < 3.4) return 2;
    if (mps < 5.5) return 3;
    if (mps < 8.0) return 4;
    if (mps < 10.8) return 5;
    if (mps < 13.9) return 6;
    if (mps < 17.2) return 7;
    if (mps < 20.8) return 8;
    if (mps < 24.5) return 9;
    if (mps < 28.5) return 10;
    if (mps < 32.7) return 11;
    return 12;
}
@end
