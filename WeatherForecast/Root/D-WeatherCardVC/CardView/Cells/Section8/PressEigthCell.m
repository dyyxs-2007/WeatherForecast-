//
//  PressEigthCell.m
//  WeatherForecast
//
//  Created by 秋雨梧桐叶落莳 on 2026/7/20.
//

#import "PressEigthCell.h"
#import "GlassCard.h"
#import <Masonry/Masonry.h>

@interface PressEigthCell ()
@property (nonatomic, strong) GlassCard *card;
@end

@implementation PressEigthCell

- (instancetype)initWithStyle:(UITableViewCellStyle)style reuseIdentifier:(NSString *)reuseIdentifier {
    self = [super initWithStyle:style reuseIdentifier:reuseIdentifier];
    if (self) {
        [self setupUI];
    }
    return self;
}

- (void)setupUI {
    [self setupSelf];
    UIImageView *img = [[UIImageView alloc] initWithImage:[UIImage systemImageNamed:@"message.badge"]];
    img.tintColor = [UIColor whiteColor];
    img.alpha = 0.7;
    img.contentMode = UIViewContentModeScaleAspectFit;
    [self.card.contentView addSubview:img];
    
    UILabel *titleLabel = [[UILabel alloc] init];
    titleLabel.text = @"报告问题";
    titleLabel.font = [UIFont systemFontOfSize:18 weight:UIFontWeightMedium];
    titleLabel.textColor = [UIColor whiteColor];
    [self.card.contentView addSubview:titleLabel];
    
    UILabel *desc = [[UILabel alloc] init];
    desc.text = @"你可以描述所在位置当前天气状况，协助改进天气预报";
    desc.textColor = [UIColor colorWithWhite:1 alpha:0.7];
    desc.numberOfLines = 0;
    desc.font = [UIFont systemFontOfSize:16 weight:UIFontWeightRegular];
    [self.card.contentView addSubview:desc];
    
    [img mas_makeConstraints:^(MASConstraintMaker *make) {
        make.left.top.equalTo(self.card.contentView);
        make.height.width.mas_equalTo(48);
    }];
    
    [titleLabel mas_makeConstraints:^(MASConstraintMaker *make) {
        make.top.equalTo(self.card.contentView);
        make.left.equalTo(img.mas_right).offset(4);
    }];
    [desc mas_makeConstraints:^(MASConstraintMaker *make) {
        make.top.equalTo(titleLabel.mas_bottom).offset(4);
        make.left.equalTo(titleLabel);
        make.right.equalTo(self.card.contentView);
        make.bottom.equalTo(self.card.contentView).offset(-4);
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
}

- (void)awakeFromNib {
    [super awakeFromNib];
}
- (void)setSelected:(BOOL)selected animated:(BOOL)animated {
    [super setSelected:selected animated:animated];
}
@end
