//
//  ResultViewTableViewCell.m
//  WeatherForecast
//
//  Created by 秋雨梧桐叶落莳 on 2026/7/17.
//

#import "ResultViewTableViewCell.h"
#import <Masonry/Masonry.h>

@interface ResultViewTableViewCell ()
@property (nonatomic, strong) CityModel *model;
@property (nonatomic, strong) UILabel *city;
@end

@implementation ResultViewTableViewCell

- (instancetype)initWithStyle:(UITableViewCellStyle)style reuseIdentifier:(NSString *)reuseIdentifier {
    self = [super initWithStyle:style reuseIdentifier:reuseIdentifier];
    if (self) {
        [self setupUI];
    }
    return self;
}

- (void)setupUI {
    self.backgroundView = nil;
    self.backgroundColor = [UIColor clearColor];
    self.city = [[UILabel alloc] init];
    self.city.textColor = [UIColor whiteColor];
    [self.contentView addSubview:self.city];
    [self.city mas_makeConstraints:^(MASConstraintMaker *make) {
        make.centerY.equalTo(self.contentView);
        make.left.equalTo(self.contentView).offset(16);
    }];
}

- (void)configWithModel:(CityModel *)model {
    self.model = model;
    self.city.text = [NSString stringWithFormat:@"%@-%@", model.name, model.admin1];
    
    if (NULL != self.model.admin1 && NULL != self.model.name) {
        self.city.text = [NSString stringWithFormat:@"%@-%@", model.admin1, model.name];
    } else if (NULL == self.model.admin1 && NULL != model.name) {
        self.city.text = [NSString stringWithFormat:@"%@",model.name];
    } else if (NULL == self.model.name && NULL != self.model.admin1) {
        self.city.text = [NSString stringWithFormat:@"%@", model.admin1];
    }
}

- (void)awakeFromNib {
    [super awakeFromNib];
}
- (void)setSelected:(BOOL)selected animated:(BOOL)animated {
    [super setSelected:selected animated:animated];
}

@end
