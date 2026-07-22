//
//  RootTableViewCell.m
//  WeatherForecast
//
//  Created by 秋雨梧桐叶落莳 on 2026/7/17.
//

#import "RootTableViewCell.h"
#import <Masonry/Masonry.h>
#import "DailyWeatherModel.h"
#import "WeatherCodeTool.h"
#import "GlassCard.h"

@interface RootTableViewCell ()
@property (nonatomic, strong) GlassCard *card;
@property (nonatomic, strong) WeatherModel *model;

@property (nonatomic, strong) UILabel *location;
@property (nonatomic, strong) UILabel *time;
@property (nonatomic, strong) UIImageView *mark;
@property (nonatomic, strong) UILabel *warning;

@property (nonatomic, strong) UILabel *curr;
@property (nonatomic, strong) UILabel *high;
@property (nonatomic, strong) UILabel *low;

@property (nonatomic, strong) UILabel *max;
@property (nonatomic, strong) UILabel *min;

@property (nonatomic, strong) UIImageView *backGroundImage;
@end

@implementation RootTableViewCell

- (instancetype)initWithStyle:(UITableViewCellStyle)style reuseIdentifier:(NSString *)reuseIdentifier {
    self = [super initWithStyle:style reuseIdentifier:reuseIdentifier];
    if (self) {
        [self setupUI];
    }
    return self;
}

- (void)setupUI {
    [self setupGlass];
    [self setupCard];
    [self setupMasonry];
}

- (void)setupCard {
    self.selectionStyle = UITableViewCellSelectionStyleNone;
    
    self.contentView.backgroundColor = [UIColor clearColor];
    self.backgroundView.backgroundColor = [UIColor clearColor];
    self.backgroundColor = [UIColor clearColor];
    UIColor *blueLight = [UIColor colorWithRed:170 green:220 blue:240 alpha:0.85];
    
    self.location = [[UILabel alloc] init];
    self.location.font = [UIFont systemFontOfSize:23 weight:UIFontWeightHeavy];
    self.location.textColor = [UIColor whiteColor];
    [self.card.contentView addSubview:self.location];
    
    self.time = [[UILabel alloc] init];
    self.time.font = [UIFont systemFontOfSize:14];
    self.time.textColor = blueLight;
    [self.card.contentView addSubview:self.time];
    
    self.mark = [[UIImageView alloc] initWithImage:[UIImage systemImageNamed:@"exclamationmark.triangle.fill"]];
    self.mark.tintColor = blueLight;
    [self.card.contentView addSubview:self.mark];
    
    self.warning = [[UILabel alloc] init];
    self.warning.font = [UIFont systemFontOfSize:12];
    self.warning.textColor = blueLight;
    [self.card.contentView addSubview:self.warning];
    
    self.curr = [[UILabel alloc] init];
    self.curr.textColor = [UIColor whiteColor];
    self.curr.font = [UIFont systemFontOfSize:44 weight:UIFontWeightLight];
    [self.card.contentView addSubview:self.curr];
    
    self.high = [[UILabel alloc] init];
    self.high.textColor = [UIColor whiteColor];
    self.high.font = [UIFont systemFontOfSize:27 weight:UIFontWeightLight];
    [self.card.contentView addSubview:self.high];
    
    self.low = [[UILabel alloc] init];
    self.low.textColor = [UIColor whiteColor];
    self.low.font = [UIFont systemFontOfSize:27 weight:UIFontWeightLight];
    [self.card.contentView addSubview:self.low];
    
    self.max = [[UILabel alloc] init];
    self.max.textColor = [UIColor whiteColor];
    self.max.font = [UIFont systemFontOfSize:10];
    self.max.text = @"最高";
    self.max.numberOfLines = 0;
    [self.card.contentView addSubview:self.max];
    
    self.min = [[UILabel alloc] init];
    self.min.textColor = [UIColor whiteColor];
    self.min.font = [UIFont systemFontOfSize:10];
    self.min.text = @"最低";
    self.min.numberOfLines = 0;
    [self.card.contentView addSubview:self.min];
}

- (void)setupMasonry {
    
    [self.location mas_makeConstraints:^(MASConstraintMaker *make) {
        make.top.equalTo(self.card.contentView);
        make.left.equalTo(self.card.contentView);
    }];
    
    [self.time mas_makeConstraints:^(MASConstraintMaker *make) {
        make.top.equalTo(self.location.mas_bottom);
        make.left.equalTo(self.card.contentView);
    }];
    
    [self.warning mas_makeConstraints:^(MASConstraintMaker *make) {
        make.bottom.left.equalTo(self.card.contentView);
    }];
    [self.mark mas_makeConstraints:^(MASConstraintMaker *make) {
        make.bottom.equalTo(self.warning.mas_top).offset(-4);
        make.left.equalTo(self.location);
        make.height.width.mas_equalTo(14);
    }];
    
    [self.curr mas_makeConstraints:^(MASConstraintMaker *make) {
        make.right.equalTo(self.card.contentView).offset(-12);
        make.top.equalTo(self.card.contentView);
    }];
    
    [self.low mas_makeConstraints:^(MASConstraintMaker *make) {
        make.right.bottom.equalTo(self.card.contentView);
    }];
    
    [self.high mas_makeConstraints:^(MASConstraintMaker *make) {
        make.bottom.equalTo(self.card.contentView);
        make.right.equalTo(self.low.mas_left).offset(-12);
    }];
    
    [self.max mas_makeConstraints:^(MASConstraintMaker *make) {
        make.right.equalTo(self.high.mas_left);
        make.top.bottom.equalTo(self.high);
        make.width.mas_equalTo(12);
    }];
    
    [self.min mas_makeConstraints:^(MASConstraintMaker *make) {
        make.right.equalTo(self.low.mas_left);
        make.top.bottom.equalTo(self.low);
        make.width.mas_equalTo(12);
    }];
}

- (void)setupGlass {
    self.card = [[GlassCard alloc] init];
    [self.contentView addSubview:self.card];
    [self.card mas_makeConstraints:^(MASConstraintMaker *make) {
        make.left.right.equalTo(self.contentView);
        make.top.equalTo(self.contentView).offset(4);
        make.centerY.equalTo(self.contentView);
    }];
}

- (void)awakeFromNib {
    [super awakeFromNib];
}
- (void)setSelected:(BOOL)selected animated:(BOOL)animated {
    [super setSelected:selected animated:animated];
}

- (void)configWithModel:(WeatherModel *)model {
    self.model = model;
    CityModel *city = model.city;
    if (NULL != city.admin1 && NULL != city.name) {
        self.location.text = [NSString stringWithFormat:@"%@ %@", city.admin1, city.name];
    } else if (NULL == city.admin1 && NULL != city.name) {
        self.location.text = [NSString stringWithFormat:@"%@",city.name];
    } else if (NULL == city.name && NULL != city.admin1) {
        self.location.text = [NSString stringWithFormat:@"%@", city.admin1];
    }
    self.warning.text = [WeatherCodeTool weatherDescribWithCode:model.currentWeatherCode];
    [self.card setupImage:[UIImage imageNamed:[WeatherCodeTool weatherImageWithCode:model.currentWeatherCode]]];
    
    NSDate *now = [NSDate date];
    NSDateFormatter *fmt = [[NSDateFormatter alloc] init];
    fmt.dateFormat = @"HH:mm";
    
    DailyWeatherModel *day = model.daily[0];
    
    self.time.text = [fmt stringFromDate:now];
    self.curr.text = [NSString stringWithFormat:@"%d°", [model.currentTemperature intValue]];
    self.high.text = [NSString stringWithFormat:@"%d°", [day.dailyTemperatureMax intValue] ];
    self.low.text = [NSString stringWithFormat:@"%d°", [day.dailyTemperatureMin intValue]];
}

@end
