//
//  HourTempSecondCell.m
//  WeatherForecast
//
//  Created by 秋雨梧桐叶落莳 on 2026/7/20.
//

#import "HourTempSecondCell.h"
#import "GlassCard.h"
#import "HourlyWeatherModel.h"
#import "HourCollectionViewCell.h"
#import <Masonry/Masonry.h>

@interface HourTempSecondCell () <UICollectionViewDelegate, UICollectionViewDataSource>
@property (nonatomic, strong) GlassCard *card;
@property (nonatomic, strong) UICollectionView *collectionView;

@property (nonatomic, strong) NSArray *Hour;
@property (nonatomic, strong) UILabel *wind;
@property (nonatomic, strong) UIView *sepa;

@property (nonatomic, strong) NSMutableArray *hourArr;
@end

@implementation HourTempSecondCell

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
    [self setupMasonry];
}

- (void)setupCard {
    [self setupCollection];
    self.wind = [[UILabel alloc] init];
    self.wind.font = [UIFont systemFontOfSize:16];
    self.wind.textColor = [UIColor whiteColor];
    [self.card.contentView addSubview:self.wind];
    
    self.sepa = [[UIView alloc] init];
    self.sepa.backgroundColor = [UIColor whiteColor];
    self.sepa.alpha = 0.8;
    [self.card.contentView addSubview:self.sepa];
}

- (void)setupMasonry {
    [self.wind mas_makeConstraints:^(MASConstraintMaker *make) {
        make.top.equalTo(self.card.contentView);
        make.left.equalTo(self.card.contentView);
    }];
    
    [self.sepa mas_makeConstraints:^(MASConstraintMaker *make) {
        make.top.equalTo(self.wind.mas_bottom).offset(8);
        make.height.mas_equalTo(0.3);
        make.left.equalTo(self.wind).offset(4);
        make.right.equalTo(self.contentView);
    }];
    
    [self.collectionView mas_makeConstraints:^(MASConstraintMaker *make) {
        make.top.equalTo(self.sepa.mas_bottom).offset(8);
        make.left.right.equalTo(self.contentView);
        make.height.mas_equalTo(80);
        make.bottom.equalTo(self.card.contentView).offset(-4);
    }];
}

- (void)setupCollection {
    UICollectionViewFlowLayout *layout = [[UICollectionViewFlowLayout alloc] init];
    layout.scrollDirection = UICollectionViewScrollDirectionHorizontal;
    layout.minimumInteritemSpacing = 18;
    layout.itemSize = CGSizeMake(50, 80);
    self.collectionView = [[UICollectionView alloc] initWithFrame:CGRectZero collectionViewLayout:layout];
    self.collectionView.delegate = self;
    self.collectionView.dataSource = self;
    self.collectionView.backgroundView = nil;
    self.collectionView.showsHorizontalScrollIndicator = NO;
    self.collectionView.backgroundColor = [UIColor clearColor];
    [self.collectionView registerClass:[HourCollectionViewCell class] forCellWithReuseIdentifier:@"cell"];
    [self.card.contentView addSubview:self.collectionView];
}

- (__kindof UICollectionViewCell *)collectionView:(UICollectionView *)collectionView cellForItemAtIndexPath:(NSIndexPath *)indexPath {
    HourCollectionViewCell *cell = [collectionView dequeueReusableCellWithReuseIdentifier:@"cell" forIndexPath:indexPath];
    [cell configWithHourModel:self.hourArr[indexPath.item]];
    if (indexPath.item == 0) {
        [cell isCurrent];
    }
    return cell;
}

- (void)collectionView:(UICollectionView *)collectionView didSelectItemAtIndexPath:(NSIndexPath *)indexPath {
    [collectionView deselectItemAtIndexPath:indexPath animated:YES];
}

- (NSInteger)collectionView:(UICollectionView *)collectionView numberOfItemsInSection:(NSInteger)section {
    return self.hourArr.count;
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
    [self judgeHour:weatherModel];
    [self checkWind];
    [self.collectionView reloadData];
}

- (void)checkWind {
    CGFloat maxSpeed = 0;
    for (HourlyWeatherModel *hourModel in self.hourArr) {
        CGFloat currSpeed = [hourModel.hourlyWindSpeed doubleValue];
        if (currSpeed > maxSpeed) {
            maxSpeed = currSpeed;
        }
    }
    maxSpeed /= 3.6;
    self.wind.text = [NSString stringWithFormat:@"近24小时阵风风速最高%.1lfm/s", maxSpeed];
}

- (void)judgeHour:(WeatherModel *)weatherModel {
    self.hourArr = [NSMutableArray array];
    NSArray *arr = weatherModel.hourly;
    
    NSString *oriStr = weatherModel.currentTime;
    NSDateFormatter *inputFmt = [[NSDateFormatter alloc] init];
    inputFmt.dateFormat = @"yyyy-MM-dd'T'HH:mm";
    NSDate *date = [inputFmt dateFromString:oriStr];
    NSInteger currTime = [[NSCalendar currentCalendar] component:NSCalendarUnitHour fromDate:date];
    BOOL flag = NO;
    for (HourlyWeatherModel *hourModel in arr) {
        NSString *oriStr = hourModel.hourlyTime;
        NSDateFormatter *inputFmt = [[NSDateFormatter alloc] init];
        inputFmt.dateFormat = @"yyyy-MM-dd'T'HH:mm";
        NSDate *date = [inputFmt dateFromString:oriStr];
        NSInteger hour = [[NSCalendar currentCalendar] component:NSCalendarUnitHour fromDate:date];
        
        if (flag == NO && hour < currTime) {
            continue;
        }
        flag = YES;
        [self.hourArr addObject:hourModel];
        if (self.hourArr.count > 23) {
            return;
        }
    }
}

- (void)awakeFromNib {
    [super awakeFromNib];
}
- (void)setSelected:(BOOL)selected animated:(BOOL)animated {
    [super setSelected:selected animated:animated];
}
@end
