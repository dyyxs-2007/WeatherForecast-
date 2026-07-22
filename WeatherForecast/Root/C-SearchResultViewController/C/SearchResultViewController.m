//
//  SearchResultViewController.m
//  WeatherForecast
//
//  Created by 秋雨梧桐叶落莳 on 2026/7/17.
//

#import "SearchResultViewController.h"
#import "ResultViewTableViewCell.h"
#import "CityModel.h"
#import "NetWorkManager.h"
#import "SheetCardViewController.h"
#import "ResultView.h"
#import <Masonry/Masonry.h>
#import "WeathersInstance.h"

@interface SearchResultViewController () <UITableViewDelegate, UITableViewDataSource, SheetCardDelegate>
@property (nonatomic, strong) ResultView *resultView;
@property (nonatomic, strong) NSMutableArray *citys;
@property (nonatomic, strong) NSURLSessionTask *task;
@property (nonatomic, assign) NSInteger currID;
@end

@implementation SearchResultViewController

- (void)viewDidLoad {
    self.currID = 0;
    [super viewDidLoad];
    [self setupTableView];
}

- (void)updataWithString:(NSString *)keyWord {
    self.currID++;
    self.resultView.nullCard.hidden = YES;
    
    [self.task cancel];
    [NSObject cancelPreviousPerformRequestsWithTarget:self selector:@selector(work:) object:nil];
    
    [self performSelector:@selector(work:) withObject:keyWord afterDelay:0.2];
}

- (void)work:(NSString *)keyWord {
    [self.citys removeAllObjects];
    [self.resultView.tableView reloadData];
    __weak typeof(self) weakSelf = self;
    
    NSInteger judgeID = self.currID;
    NSString *Coded = [keyWord stringByAddingPercentEncodingWithAllowedCharacters:[NSCharacterSet URLQueryAllowedCharacterSet]];
    NSString *http = [NSString stringWithFormat:@"https://geocoding-api.open-meteo.com/v1/search?name=%@&count=10&language=zh&format=json&countryCode=CN", Coded];
    self.task = [[NetWorkManager sharedNetWork] GET:http completion:^(NSArray * _Nonnull citys, NSError * _Nonnull error) {
        if (error) {
            if (error.code == NSURLErrorCancelled) {
            }
            NSLog(@"网络请求失败");
            return;
        }
        __strong typeof(weakSelf) self = weakSelf;
        if (!self) {
            return;
        }
        if (self.currID != judgeID) {
            return;
        }
        self.citys = [citys mutableCopy];
        [self.resultView.tableView reloadData];
        if (citys.count == 0) {
            self.resultView.nullCard.hidden = NO;
        } else {
            self.resultView.nullCard.hidden = YES;
        }
    }];
}

- (void)setupTableView {
    self.resultView.tableView.delegate = self;
    self.resultView.tableView.dataSource = self;
    [self.resultView.tableView registerClass:[ResultViewTableViewCell class] forCellReuseIdentifier:@"cell"];
}

- (CGFloat)tableView:(UITableView *)tableView heightForRowAtIndexPath:(NSIndexPath *)indexPath {
    return 44;
}

- (NSInteger)tableView:(UITableView *)tableView numberOfRowsInSection:(NSInteger)section {
    return self.citys.count;
}

- (void)tableView:(UITableView *)tableView didSelectRowAtIndexPath:(NSIndexPath *)indexPath {
    [tableView deselectRowAtIndexPath:indexPath animated:YES];
    SheetCardViewController *detail = [[SheetCardViewController alloc] init];
    detail.delegate = self;
    UINavigationController *nav = [[UINavigationController alloc] initWithRootViewController:detail];
    CityModel *city = self.citys[indexPath.row];
    [detail configWithModel:city];
    UISheetPresentationController *sheet = nav.sheetPresentationController;
    if (sheet) {
        sheet.detents = @[
            [UISheetPresentationControllerDetent customDetentWithIdentifier:@"sheet" resolver:^CGFloat(id<UISheetPresentationControllerDetentResolutionContext>  _Nonnull context) {
                return context.maximumDetentValue - 10;
            }]
        ];
        sheet.selectedDetentIdentifier = UISheetPresentationControllerDetentIdentifierLarge;
        sheet.prefersGrabberVisible = YES;
    }
    [self presentViewController:nav animated:YES completion:nil];
}

- (UITableViewCell *)tableView:(UITableView *)tableView cellForRowAtIndexPath:(NSIndexPath *)indexPath {
    ResultViewTableViewCell *cell = [tableView dequeueReusableCellWithIdentifier:@"cell" forIndexPath:indexPath];
    [cell configWithModel:self.citys[indexPath.row]];
    return cell;
}

- (void)loadView {
    self.resultView = [[ResultView alloc] init];
    self.view = self.resultView;
}

- (void)addWeather:(WeatherModel *)weatherModel {
    if ([self.delegate respondsToSelector:@selector(addWeather:)]) {
        [self.delegate addWeather:weatherModel];
        [self.citys removeAllObjects];
        [self.resultView.tableView reloadData];
    }
}

- (void)closeSearch {
    if ([self.delegate respondsToSelector:@selector(closeSearch)]) {
        [self.delegate closeSearch];
    }
}
@end
