//
//  SheetCardViewController.m
//  WeatherForecast
//
//  Created by 秋雨梧桐叶落莳 on 2026/7/18.
//

#import "SheetCardViewController.h"
#import "NetWorkManager.h"
#import "WeatherCardViewController.h"
#import <Masonry/Masonry.h>
#import "WeathersInstance.h"

@interface SheetCardViewController ()
@property (nonatomic, strong) WeatherCardViewController *card;
@property (nonatomic, strong) CityModel *city;
@property (nonatomic, strong) WeatherModel *weatherModel;
@property (nonatomic, assign) NSInteger netID;
@property (nonatomic, strong) UILabel *load;
@property (nonatomic, strong) UIBarButtonItem *add;
@end

@implementation SheetCardViewController

- (void)viewDidLoad {
    [super viewDidLoad];
    [self setupBar];
}

- (void)setupCard {
    self.card = [[WeatherCardViewController alloc] init];
    [self addChildViewController:self.card];
    [self.view addSubview:self.card.view];
    [self.card.view mas_makeConstraints:^(MASConstraintMaker *make) {
        make.edges.equalTo(self.view);
    }];
    [self.card didMoveToParentViewController:self];
    
    [self.card configWithModel:self.weatherModel];
}

- (void)setupBar {
    UIBarButtonItem *cancel = [[UIBarButtonItem alloc] initWithTitle:@"取消" style:UIBarButtonItemStylePlain target:self action:@selector(dismissSelf)];
    UIBarButtonItem *add = [[UIBarButtonItem alloc] initWithTitle:@"添加" style:UIBarButtonItemStylePlain target:self action:@selector(addWeather)];
    self.add = add;
    self.navigationItem.leftBarButtonItem = cancel;
    NSMutableDictionary *city = [WeathersInstance sharedInstance].dict;
    if (!city[@(self.city.ID)]) {
        self.navigationItem.rightBarButtonItem = add;
    }
    self.view.backgroundColor = [UIColor blackColor];
    self.load = [[UILabel alloc] init];
    self.load.textColor = [UIColor whiteColor];
    self.load.text = @"加载中...";
    self.load.font = [UIFont systemFontOfSize:18];
    [self.view addSubview:self.load];
    [self.load mas_makeConstraints:^(MASConstraintMaker *make) {
        make.center.equalTo(self.view);
    }];
}

- (void)dismissSelf {
    [self dismissViewControllerAnimated:YES completion:nil];
}

- (void)addWeather {
    if (self.weatherModel == nil) {
        UIAlertController *alert = [UIAlertController alertControllerWithTitle:nil message:@"数据拉取中，请重试" preferredStyle:UIAlertControllerStyleAlert];
        [self presentViewController:alert animated:YES completion:nil];
        dispatch_after(dispatch_time(DISPATCH_TIME_NOW, (int64_t)(0.7 * NSEC_PER_SEC)), dispatch_get_main_queue(), ^{
            [self dismissViewControllerAnimated:YES completion:nil];
        });
        return;
    }
    if ([self.delegate respondsToSelector:@selector(addWeather:)]) {
        [self.delegate addWeather:self.weatherModel];
    }
    self.weatherModel = nil;
    UIAlertController *alert = [UIAlertController alertControllerWithTitle:nil message:@"已添加" preferredStyle:UIAlertControllerStyleAlert];
    [self presentViewController:alert animated:YES completion:nil];
    dispatch_after(dispatch_time(DISPATCH_TIME_NOW, (int64_t)(0.7 * NSEC_PER_SEC)), dispatch_get_main_queue(), ^{
        [self dismissViewControllerAnimated:YES completion:nil];
    });
    if ([self.delegate respondsToSelector:@selector(closeSearch)]) {
        [self.delegate closeSearch];
    }
    [self dismissViewControllerAnimated:YES completion:nil];
}

- (void)networkRequest {
    self.netID++;
    NSInteger currid = self.netID;
    NSString *oriStr = [NSString stringWithFormat:@"https://api.open-meteo.com/v1/forecast?latitude=%@&longitude=%@&daily=weather_code,temperature_2m_min,temperature_2m_max,sunrise,sunset,precipitation_probability_max,uv_index_max,wind_speed_10m_max,wind_direction_10m_dominant&hourly=temperature_2m,apparent_temperature,weather_code,precipitation_probability,relative_humidity_2m,wind_speed_10m,surface_pressure,visibility&current=temperature_2m,relative_humidity_2m,apparent_temperature,is_day,weather_code,wind_speed_10m,wind_direction_10m&timezone=auto", self.city.latitude, self.city.longitude];
    NSString *http = [oriStr stringByAddingPercentEncodingWithAllowedCharacters:[NSCharacterSet URLQueryAllowedCharacterSet]];
    [[NetWorkManager sharedNetWork] GET:http Weather:^(WeatherModel * _Nonnull model, NSError * _Nonnull error) {
        if (error) {
            return;
        }
        if (currid != self.netID) {
            return;
        }
        model.city = self.city;
        self.weatherModel = model;
        self.load.hidden = YES;
        [self setupCard];
    }];
    
}

- (void)configWithModel:(CityModel *)city {
    self.city = city;
    self.netID = 0;
    [self networkRequest];
}

@end
