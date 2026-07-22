//
//  EmptyTableViewCell.m
//  WeatherForecast
//
//  Created by 秋雨梧桐叶落莳 on 2026/7/21.
//

#import "EmptyTableViewCell.h"
#import <Masonry/Masonry.h>

@implementation EmptyTableViewCell

- (instancetype)initWithStyle:(UITableViewCellStyle)style reuseIdentifier:(NSString *)reuseIdentifier {
    self = [super initWithStyle:style reuseIdentifier:reuseIdentifier];
    if (self) {
        self.backgroundView = nil;
        self.backgroundColor = [UIColor clearColor];
        UIView *emp = [[UIView alloc] init];
        [self.contentView addSubview:emp];
        [emp mas_makeConstraints:^(MASConstraintMaker *make) {
            make.edges.equalTo(self.contentView);
            make.height.mas_equalTo(100);
        }];
    }
    return self;
}

- (void)awakeFromNib {
    [super awakeFromNib];
    // Initialization code
}

- (void)setSelected:(BOOL)selected animated:(BOOL)animated {
    [super setSelected:selected animated:animated];

    // Configure the view for the selected state
}

@end
