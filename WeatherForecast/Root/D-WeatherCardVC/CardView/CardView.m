//
//  CardView.m
//  WeatherForecast
//
//  Created by 秋雨梧桐叶落莳 on 2026/7/19.
//

#import "CardView.h"
#import <Masonry/Masonry.h>
#import "WeatherCodeTool.h"

@interface CardView ()
@property (nonatomic, strong) UIImageView *img;
@property (nonatomic, strong) UIView *headeView;
@property (nonatomic, strong) UILabel *location;
@property (nonatomic, strong) UILabel *state;
@end

@implementation CardView

- (instancetype)initWithFrame:(CGRect)frame
{
    self = [super initWithFrame:frame];
    if (self) {
        [self setupUI];
    }
    return self;
}


- (void)setupUI {
    [self setupCard];
    [self setupMasonry];
}

- (void)setupCard {
    self.img = [[UIImageView alloc] init];
    self.img.userInteractionEnabled = YES;
    [self addSubview:self.img];
    [self setupHeadView];
    [self setupTableView];
}

- (void)setupMasonry {
    [self.img mas_makeConstraints:^(MASConstraintMaker *make) {
        make.edges.equalTo(self);
    }];
    
    [self.headeView mas_makeConstraints:^(MASConstraintMaker *make) {
        make.left.right.equalTo(self);
        make.top.equalTo(self.mas_safeAreaLayoutGuideTop).offset(16);
        make.height.mas_equalTo(80);
    }];
    [self.location mas_makeConstraints:^(MASConstraintMaker *make) {
        make.centerX.equalTo(self.headeView);
        make.top.equalTo(self.headeView);
    }];
    [self.state mas_makeConstraints:^(MASConstraintMaker *make) {
        make.centerX.equalTo(self.headeView);
        make.top.equalTo(self.location.mas_bottom).offset(4);
    }];
    
    [self.tableView mas_makeConstraints:^(MASConstraintMaker *make) {
        make.top.equalTo(self.headeView.mas_bottom);
        make.centerX.equalTo(self);
        make.left.equalTo(self).offset(22);
        make.bottom.equalTo(self);
    }];
}

- (void)setupHeadView {
    self.headeView = [[UIView alloc] init];
    self.headeView.backgroundColor = [UIColor clearColor];
    [self.img addSubview:self.headeView];
    
    self.location = [[UILabel alloc] init];
    self.location.font = [UIFont systemFontOfSize:34 weight:UIFontWeightMedium];
    self.location.textColor = [UIColor whiteColor];
    [self.headeView addSubview:self.location];
    
    self.state = [[UILabel alloc] init];
    self.state.font = [UIFont systemFontOfSize:19 weight:UIFontWeightMedium];
    self.state.textColor = [UIColor whiteColor];
    [self.headeView addSubview:self.state];
}

- (void)setupTableView {
    self.tableView = [[UITableView alloc] initWithFrame:CGRectZero style:UITableViewStyleGrouped];
    self.tableView.backgroundView = nil;
    self.tableView.backgroundColor = [UIColor clearColor];
    self.tableView.showsVerticalScrollIndicator = NO;
    self.tableView.clipsToBounds = YES;
    self.tableView.layer.cornerRadius = 14;
    self.tableView.bounces = YES;
    self.tableView.allowsSelection = NO;
    self.tableView.separatorStyle = UITableViewCellSeparatorStyleNone;
    [self.img addSubview:self.tableView];
}

- (void)configWithWeatherModel:(WeatherModel *)weatherModel {
    self.img.image = [UIImage imageNamed:[WeatherCodeTool weatherBackgroundViewWithCode:weatherModel.currentWeatherCode]];
    
    CityModel *city = weatherModel.city;
    if (NULL != city.admin1 && NULL != city.name) {
        self.location.text = [NSString stringWithFormat:@"%@ %@", city.admin1, city.name];
    } else if (NULL == city.admin1 && NULL != city.name) {
        self.location.text = [NSString stringWithFormat:@"%@",city.name];
    } else if (NULL == city.name && NULL != city.admin1) {
        self.location.text = [NSString stringWithFormat:@"%@", city.admin1];
    }
    self.state.text = [NSString stringWithFormat:@"%@°  |  %@", weatherModel.currentTemperature,[WeatherCodeTool weatherDescribWithCode:weatherModel.currentWeatherCode]];
}

@end
