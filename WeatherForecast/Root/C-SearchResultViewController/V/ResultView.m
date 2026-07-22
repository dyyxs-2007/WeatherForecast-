//
//  ResultView.m
//  WeatherForecast
//
//  Created by 秋雨梧桐叶落莳 on 2026/7/17.
//

#import "ResultView.h"
#import <Masonry/Masonry.h>

@interface ResultView ()
@end

@implementation ResultView

- (instancetype)initWithFrame:(CGRect)frame
{
    self = [super initWithFrame:frame];
    if (self) {
        [self setupUI];
    }
    return self;
}

- (void)setupUI {
    self.backgroundColor = [UIColor blackColor];
    [self setupCard];
    [self setupMasonry];
}

- (void)setupCard {
    self.tableView = [[UITableView alloc] initWithFrame:CGRectZero style:UITableViewStylePlain];
    self.tableView.separatorStyle = UITableViewCellSeparatorStyleNone;
    self.tableView.backgroundColor = [UIColor clearColor];
    self.tableView.backgroundView = nil;
    self.tableView.showsVerticalScrollIndicator = NO;
    [self addSubview:self.tableView];
    
    self.nullCard = [[UIView alloc] init];
    self.nullCard.backgroundColor = [UIColor clearColor];
    self.nullCard.hidden = YES;
    [self addSubview:self.nullCard];
    
    UIImageView *glass = [[UIImageView alloc] initWithImage:[UIImage systemImageNamed:@"magnifyingglass"]];
    [self.nullCard addSubview:glass];
    glass.tintColor = [UIColor whiteColor];
    [glass mas_makeConstraints:^(MASConstraintMaker *make) {
        make.centerY.left.equalTo(self.nullCard);
        make.height.width.mas_equalTo(45);
    }];
    
    UILabel *label = [[UILabel alloc] init];
    label.text = @"未查询到搜索结果";
    label.font = [UIFont systemFontOfSize:16 weight:UIFontWeightMedium];
    label.textColor = [UIColor whiteColor];
    label.numberOfLines = 0;
    [self.nullCard addSubview:label];
    [label mas_makeConstraints:^(MASConstraintMaker *make) {
        make.centerY.right.equalTo(self.nullCard);
        make.height.mas_equalTo(self.nullCard);
        make.left.equalTo(glass.mas_right);
    }];
}

- (void)setupMasonry {
    [self.tableView mas_makeConstraints:^(MASConstraintMaker *make) {
        make.edges.equalTo(self);
    }];
    [self.nullCard mas_makeConstraints:^(MASConstraintMaker *make) {
        make.center.equalTo(self);
        make.height.mas_equalTo(60);
        make.width.mas_equalTo(130);
    }];
    
}

@end
