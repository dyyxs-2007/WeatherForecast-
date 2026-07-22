//
//  WarningFirstCell.m
//  WeatherForecast
//
//  Created by 秋雨梧桐叶落莳 on 2026/7/20.
//

#import "WarningFirstCell.h"
#import "GlassCard.h"
#import <Masonry/Masonry.h>
#import "WeatherCodeTool.h"

@interface WarningFirstCell ()
@property (nonatomic, strong) GlassCard *card;
@property (nonatomic, strong) UILabel *warning;
@property (nonatomic, strong) UIImageView *mark;
@property (nonatomic, strong) UILabel *working;
@property (nonatomic, strong) UILabel *source;
@end

@implementation WarningFirstCell

- (instancetype)initWithStyle:(UITableViewCellStyle)style reuseIdentifier:(NSString *)reuseIdentifier {
    self = [super initWithStyle:style reuseIdentifier:reuseIdentifier];
    if (self) {
        [self setupUI];
    }
    return self;
}

- (void)setupUI {
    [self setupSelf];
    [self setupwarining];
    [self setupMasonry];
}

- (void)setupwarining {
    self.mark = [[UIImageView alloc] initWithImage:[UIImage systemImageNamed:@"exclamationmark.triangle.fill"]];
    self.mark.tintColor = [UIColor whiteColor];
    [self.card.contentView addSubview:self.mark];
    
    self.warning = [[UILabel alloc] init];
    self.warning.font = [UIFont systemFontOfSize:23 weight:UIFontWeightMedium];
    self.warning.textColor = [UIColor whiteColor];
    [self.card.contentView addSubview:self.warning];
    
    self.working = [[UILabel alloc] init];
    self.working.textColor = [UIColor whiteColor];
    self.working.font = [UIFont systemFontOfSize:16];
    self.working.text = @"警报生效中：—— ——";
    [self.card.contentView addSubview:self.working];
    
    self.source = [[UILabel alloc] init];
    self.source.textColor = [UIColor whiteColor];
    self.source.text = @"国家预警信息发布平台";
    self.source.font = [UIFont systemFontOfSize:11];
    [self.card.contentView addSubview:self.source];
}

- (void)setupMasonry {
    [self.mark mas_makeConstraints:^(MASConstraintMaker *make) {
        make.left.equalTo(self.card.contentView);
        make.top.equalTo(self.card.contentView).offset(6);
        make.height.width.mas_equalTo(23);
    }];
    
    [self.warning mas_makeConstraints:^(MASConstraintMaker *make) {
        make.left.equalTo(self.mark.mas_right);
        make.centerY.equalTo(self.mark);
    }];
    
    [self.working mas_makeConstraints:^(MASConstraintMaker *make) {
        make.left.equalTo(self.mark);
        make.top.equalTo(self.mark.mas_bottom).offset(8);
    }];
    [self.source mas_makeConstraints:^(MASConstraintMaker *make) {
        make.top.equalTo(self.working.mas_bottom).offset(4);
        make.left.equalTo(self.mark);
        make.bottom.equalTo(self.card.contentView).offset(-8);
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
    NSLog(@"%@", weatherModel);
    self.warning.text = [NSString stringWithFormat:@"天气： %@", [WeatherCodeTool weatherDescribWithCode:self.weatherModel.currentWeatherCode]];
}

- (void)awakeFromNib {
    [super awakeFromNib];
}
- (void)setSelected:(BOOL)selected animated:(BOOL)animated {
    [super setSelected:selected animated:animated];
}
@end
