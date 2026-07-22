//
//  WeatherCardViewController.m
//  WeatherForecast
//
//  Created by 秋雨梧桐叶落莳 on 2026/7/19.
//

#import "WeatherCardViewController.h"
#import "WarningFirstCell.h"
#import "HourTempSecondCell.h"
#import "DayTempThirdCell.h"
#import "AvaBodyFourthCell.h"
#import "WindFifthCell.h"
#import "UVSunSetSixthCell.h"
#import "RainSeeSeventhCell.h"
#import "PressEigthCell.h"
#import "EmptyTableViewCell.h"

@interface WeatherCardViewController () <UITableViewDelegate, UITableViewDataSource>
@property (nonatomic, strong) WeatherModel *weatherModel;
@property (nonatomic, strong) NSArray *dailyWeather;
@property (nonatomic, strong) NSArray *hourlyWeather;

@property (nonatomic, strong) NSMutableArray *cells;
@end

@implementation WeatherCardViewController

- (void)viewDidLoad {
    [super viewDidLoad];
    [self setupTableView];
}

- (void)setupTableView {
    self.cardView.tableView.delegate = self;
    self.cardView.tableView.dataSource = self;
    
    [self.cardView.tableView registerClass:[WarningFirstCell class] forCellReuseIdentifier:@"first"];
    [self.cardView.tableView registerClass:[HourTempSecondCell class] forCellReuseIdentifier:@"second"];
    [self.cardView.tableView registerClass:[DayTempThirdCell class] forCellReuseIdentifier:@"third"];
    [self.cardView.tableView registerClass:[AvaBodyFourthCell class] forCellReuseIdentifier:@"fourth"];
    [self.cardView.tableView registerClass:[WindFifthCell class] forCellReuseIdentifier:@"fifth"];
    [self.cardView.tableView registerClass:[UVSunSetSixthCell class] forCellReuseIdentifier:@"sixth"];
    [self.cardView.tableView registerClass:[RainSeeSeventhCell class] forCellReuseIdentifier:@"seventh"];
    [self.cardView.tableView registerClass:[PressEigthCell class] forCellReuseIdentifier:@"eigth"];
    [self.cardView.tableView registerClass:[EmptyTableViewCell class] forCellReuseIdentifier:@"empty"];
    
}

- (UITableViewCell *)tableView:(UITableView *)tableView cellForRowAtIndexPath:(NSIndexPath *)indexPath {
    return self.cells[indexPath.section];
}

- (void)setupCells {
    self.cells = [NSMutableArray array];
    WarningFirstCell *cell1 = [[WarningFirstCell alloc] init];
    [cell1 configWithModel:self.weatherModel];
    [self.cells addObject:cell1];
    
    HourTempSecondCell *cell2 = [[HourTempSecondCell alloc] init];
    [cell2 configWithModel:self.weatherModel];
    [self.cells addObject:cell2];
    
    DayTempThirdCell *cell3 = [[DayTempThirdCell alloc] init];
    [cell3 configWithModel:self.weatherModel];
    [self.cells addObject:cell3];
    
    AvaBodyFourthCell *cell4 = [[AvaBodyFourthCell alloc] init];
    [cell4 configWithModel:self.weatherModel];
    [self.cells addObject:cell4];
    
    WindFifthCell *cell5 = [[WindFifthCell alloc] init];
    [cell5 configWithModel:self.weatherModel];
    [self.cells addObject:cell5];
    
    UVSunSetSixthCell *cell6 = [[UVSunSetSixthCell alloc] init];
    [cell6 configWithModel:self.weatherModel];
    [self.cells addObject:cell6];
    
    RainSeeSeventhCell *cell7 = [[RainSeeSeventhCell alloc] init];
    [cell7 configWithModel:self.weatherModel];
    [self.cells addObject:cell7];
    
    PressEigthCell *cell8 = [[PressEigthCell alloc] init];
    [cell8 configWithModel:self.weatherModel];
    [self.cells addObject:cell8];
    
    EmptyTableViewCell *cell = [[EmptyTableViewCell alloc] init];
    [self.cells addObject:cell];
}

- (NSInteger)numberOfSectionsInTableView:(UITableView *)tableView {
    return self.cells.count;
}

- (NSInteger)tableView:(UITableView *)tableView numberOfRowsInSection:(NSInteger)section {
    return 1;
}

- (CGFloat)tableView:(UITableView *)tableView heightForFooterInSection:(NSInteger)section {
    return 8;
}

- (UIView *)tableView:(UITableView *)tableView viewForFooterInSection:(NSInteger)section {
    return [[UIView alloc] init];
}

- (CGFloat)tableView:(UITableView *)tableView heightForHeaderInSection:(NSInteger)section {
    return 8;
}

- (UIView *)tableView:(UITableView *)tableView viewForHeaderInSection:(NSInteger)section {
    return [[UIView alloc] init];
}

- (void)tableView:(UITableView *)tableView didSelectRowAtIndexPath:(NSIndexPath *)indexPath {
    [tableView deselectRowAtIndexPath:indexPath animated:YES];
}

- (void)configWithModel:(WeatherModel *)weatherModel {
    self.weatherModel = weatherModel;
    [self setupCells];
    [self.cardView configWithWeatherModel:weatherModel];
    [self.cardView.tableView reloadData];
}

- (void)loadView {
    self.cardView = [[CardView alloc] init];
    self.view = self.cardView;
}

@end
