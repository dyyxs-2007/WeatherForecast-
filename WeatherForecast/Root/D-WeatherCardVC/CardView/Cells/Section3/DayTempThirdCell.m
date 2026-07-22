//
//  DayTempThirdCell.m
//  WeatherForecast
//
//  Created by 秋雨梧桐叶落莳 on 2026/7/20.
//

#import "DayTempThirdCell.h"
#import "GlassCard.h"
#import "ThirdTmpViewCell.h"
#import "DailyWeatherModel.h"
#import <Masonry/Masonry.h>

@interface DayTempThirdCell () <UITableViewDelegate, UITableViewDataSource>
@property (nonatomic, strong) GlassCard *card;
@property (nonatomic, strong) NSArray *days;
@property (nonatomic, strong) UITableView *tableView;
@property (nonatomic, strong) UIView *upper;
@end

@implementation DayTempThirdCell

- (instancetype)initWithStyle:(UITableViewCellStyle)style reuseIdentifier:(NSString *)reuseIdentifier {
    self = [super initWithStyle:style reuseIdentifier:reuseIdentifier];
    if (self) {
        [self setupUI];
    }
    return self;
}

- (void)setupUI {
    [self setupSelf];
    [self setupUpper];
    [self setupTableView];
    [self setupMasonry];
}

- (void)setupUpper {
    self.upper = [[UIView alloc] init];
    self.upper.backgroundColor = [UIColor clearColor];
    [self.card.contentView addSubview:self.upper];
    
    UIImageView *img = [[UIImageView alloc] initWithImage:[UIImage systemImageNamed:@"calendar"]];
    img.tintColor = [UIColor colorWithWhite:1 alpha:0.6];
    [self.upper addSubview:img];
    UILabel *label = [[UILabel alloc] init];
    label.font = [UIFont systemFontOfSize:14];
    label.textColor = [UIColor colorWithWhite:1 alpha:0.6];
    label.text = @"7日天气预报";
    [self.upper addSubview:label];
    
    [label mas_makeConstraints:^(MASConstraintMaker *make) {
        make.top.equalTo(self.upper);
        make.left.equalTo(self.upper).offset(12);
        make.height.mas_equalTo(12);
        make.right.equalTo(self.upper);
        make.bottom.equalTo(self.upper).offset(-6);
    }];
    [img mas_makeConstraints:^(MASConstraintMaker *make) {
        make.right.equalTo(label.mas_left).offset(-4);
        make.height.top.equalTo(label);
        make.width.equalTo(label.mas_height);
    }];
}

- (void)setupTableView {
    self.tableView = [[UITableView alloc] initWithFrame:CGRectZero style:UITableViewStylePlain];
    self.tableView.showsVerticalScrollIndicator = NO;
    self.tableView.bounces = NO;
    self.tableView.backgroundView = nil;
    self.tableView.backgroundColor = [UIColor clearColor];
    self.tableView.dataSource = self;
    self.tableView.delegate = self;
    self.tableView.userInteractionEnabled = NO;
    [self.tableView registerClass:[ThirdTmpViewCell class] forCellReuseIdentifier:@"thirdcell"];
    [self.card.contentView addSubview:self.tableView];
}

- (NSInteger)tableView:(UITableView *)tableView numberOfRowsInSection:(NSInteger)section {
    return self.days.count;
}

- (void)tableView:(UITableView *)tableView didSelectRowAtIndexPath:(NSIndexPath *)indexPath {
    [tableView deselectRowAtIndexPath:indexPath animated:YES];
}

- (CGFloat)tableView:(UITableView *)tableView heightForRowAtIndexPath:(NSIndexPath *)indexPath {
    return 60;
}

- (UITableViewCell *)tableView:(UITableView *)tableView cellForRowAtIndexPath:(NSIndexPath *)indexPath {
    ThirdTmpViewCell *third = [tableView dequeueReusableCellWithIdentifier:@"thirdcell" forIndexPath:indexPath];
    CGFloat low = 100;
    CGFloat high = -100;
    for (DailyWeatherModel *model in self.days) {
        low = low < [model.dailyTemperatureMin doubleValue] ? low : [model.dailyTemperatureMin doubleValue];
        high = high > [model.dailyTemperatureMax doubleValue] ? high : [model.dailyTemperatureMax doubleValue];
    }
    third.hightT = high;
    third.lowT = low;
    [third configWithModel:self.days[indexPath.row]];
    if (indexPath.row == 0) {
        [third isToday:YES];
    }
    return third;
}


- (void)setupMasonry {
    [self.upper mas_makeConstraints:^(MASConstraintMaker *make) {
        make.top.left.right.equalTo(self.card.contentView);
    }];
    [self.tableView mas_makeConstraints:^(MASConstraintMaker *make) {
        make.top.equalTo(self.upper.mas_bottom);
        make.height.mas_equalTo(410);
        make.left.bottom.right.equalTo(self.card.contentView);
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
    self.days = weatherModel.daily;
    [self.tableView reloadData];
}

- (void)awakeFromNib {
    [super awakeFromNib];
}
- (void)setSelected:(BOOL)selected animated:(BOOL)animated {
    [super setSelected:selected animated:animated];
}
@end
