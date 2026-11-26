//
//  WeatherRootViewController.m
//  WeatherForecast
//
//  Created by 秋雨梧桐叶落莳 on 2026/7/17.
//

#import "WeatherRootViewController.h"
#import "BottomCardView.h"
#import "WeathersInstance.h"
#import "DetailViewController.h"
#import "RootTableViewCell.h"
#import "SearchResultViewController.h"
#import "RootView.h"
#import "NetWorkManager.h"
#import <Masonry/Masonry.h>

@interface WeatherRootViewController () <UITableViewDelegate, UITableViewDataSource, UIPageViewControllerDelegate, UIPageViewControllerDataSource, UISearchControllerDelegate, UISearchResultsUpdating, UISearchBarDelegate, SearchResultDelegate>
@property (nonatomic, strong) UISearchController *searchCntroller;
@property (nonatomic, strong) RootView *rootView;
@property (nonatomic, strong) UIPageViewController *pageViewController;
@property (nonatomic, strong) SearchResultViewController *searchResult;

@property (nonatomic, strong) NSMutableArray *section;
@property (nonatomic, strong) BottomCardView *bottom;

@property (nonatomic, strong) DetailViewController *nextVC;
@property (nonatomic, strong) UIBarButtonItem *item;

@property (nonatomic, strong) UIViewController *VC;
@end

@implementation WeatherRootViewController

- (void)viewDidLoad {
    [super viewDidLoad];
    self.view.backgroundColor = [UIColor blackColor];
    [self setupNavigationBar];
    [self setupUI];
}

- (void)setupUI {
    self.section = [NSMutableArray array];
    [self setupTableView];
}

//                                                              SearchResultViewController
- (void)updateSearchResultsForSearchController:(UISearchController *)searchController {
    NSString *currStr = searchController.searchBar.text;
    if (currStr.length != 0) {
        [self.searchResult updataWithString:currStr];
    }
}

- (void)addWeather:(WeatherModel *)weatherModel {
    CityModel *cityModel = weatherModel.city;
    [[WeathersInstance sharedInstance].dict setObject:@1 forKey:@(cityModel.ID)];
    for (WeatherModel *wea in self.section) {
        CityModel *judCity = wea.city;
        if (cityModel.ID == judCity.ID) {
            return;
        }
    }
    NSLog(@"加入后%@", self.section);
    [self.section addObject:weatherModel];
    [self.rootView.tableView reloadData];
}

- (void)closeSearch {
    self.searchCntroller.active = NO;
}
//                                                              SearchResultViewController  END

//                                                              pageViewController
- (UIViewController *)pageViewController:(UIPageViewController *)pageViewController viewControllerBeforeViewController:(UIViewController *)viewController {
    DetailViewController *detailVC = (DetailViewController *)viewController;
    __weak typeof(self) weakSelf = self;
    detailVC.dismissDetail = ^{
        [weakSelf removePageVC];
    };
    WeatherModel *currModel = detailVC.model;
    NSInteger index = [self.section indexOfObject:currModel];
    if (index == 0) {
        return nil;
    }//
    DetailViewController *prevVC = [[DetailViewController alloc] init];
    [prevVC configWithModel:self.section[index - 1]];
    return prevVC;
}

- (UIViewController *)pageViewController:(UIPageViewController *)pageViewController viewControllerAfterViewController:(UIViewController *)viewController {
    DetailViewController *detailVC = (DetailViewController *)viewController;
    __weak typeof(self) weakSelf = self;
    detailVC.dismissDetail = ^{
        [weakSelf removePageVC];
    };
    WeatherModel *currModel = detailVC.model;
    NSInteger index = [self.section indexOfObject:currModel];
    if (index == self.section.count - 1) {
        return nil;
    }//
    DetailViewController *prevVC = [[DetailViewController alloc] init];
    [prevVC configWithModel:self.section[index + 1]];
    return prevVC;
}

- (void)setupPageVC:(NSInteger)index {
    self.pageViewController = [[UIPageViewController alloc] initWithTransitionStyle:UIPageViewControllerTransitionStyleScroll navigationOrientation:UIPageViewControllerNavigationOrientationHorizontal options:nil];
    self.pageViewController.view.backgroundColor = [UIColor blackColor];
    WeatherModel *currModel = self.section[index];
    DetailViewController *detail = [[DetailViewController alloc] init];
    [detail configWithModel:currModel];
    detail.dismissDetail = ^{
        [self removePageVC];
    };
    [self.pageViewController setViewControllers:@[detail] direction:UIPageViewControllerNavigationDirectionForward animated:NO completion:nil];
    self.pageViewController.dataSource = self;
    self.pageViewController.delegate = self;
    [self addChildViewController:self.pageViewController];
    [self.rootView addSubview:self.pageViewController.view];
    [self.pageViewController didMoveToParentViewController:self];
    
    self.bottom = [[BottomCardView alloc] init];
    __weak typeof(self) weakSelf = self;
    self.bottom.tappedDisMiss = ^{
        [weakSelf removePageVC];
    };
    [self.bottom configWithIndex:index total:self.section.count];
    [self.pageViewController.view addSubview:self.bottom];
    [self.bottom mas_makeConstraints:^(MASConstraintMaker *make) {
        make.bottom.left.right.equalTo(self.pageViewController.view);
    }];
}

- (void)removePageVC {
    [self.pageViewController willMoveToParentViewController:nil];
    [self.pageViewController.view removeFromSuperview];
    [self.pageViewController removeFromParentViewController];
    
    self.pageViewController = nil;
    self.navigationController.navigationBarHidden = NO;
}


- (void)pageViewController:(UIPageViewController *)pageViewController willTransitionToViewControllers:(NSArray<UIViewController *> *)pendingViewControllers {
    //
//    if (pendingViewControllers.firstObject ==  nil) {
//        dispatch_after(dispatch_time(DISPATCH_TIME_NOW, (int64_t)(0.2 * NSEC_PER_SEC)), dispatch_get_main_queue(), ^{
//            [self removePageVC];
//        });
//        return;
//    }
    //
    DetailViewController *nextVC = (DetailViewController *)pendingViewControllers.firstObject;
    [self.bottom configWithIndex:[self.section indexOfObject:nextVC.model] total:self.section.count];
}


//                                                              pageViewController END

//                                                                  tableView
- (void)setupTableView {
    self.rootView.tableView.delegate = self;
    self.rootView.tableView.dataSource = self;
    [self.rootView.tableView registerClass:[RootTableViewCell class] forCellReuseIdentifier:@"root"];
}

- (NSInteger)tableView:(UITableView *)tableView numberOfRowsInSection:(NSInteger)section {
    return self.section.count;
}

- (UITableViewCell *)tableView:(UITableView *)tableView cellForRowAtIndexPath:(NSIndexPath *)indexPath {
    RootTableViewCell *cell = [tableView dequeueReusableCellWithIdentifier:@"root" forIndexPath:indexPath];
    [cell configWithModel:self.section[indexPath.row]];
    return cell;
}

- (CGFloat)tableView:(UITableView *)tableView heightForRowAtIndexPath:(NSIndexPath *)indexPath {
    return 120;
}

- (void)tableView:(UITableView *)tableView didSelectRowAtIndexPath:(NSIndexPath *)indexPath {
    [tableView deselectRowAtIndexPath:indexPath animated:NO];
    self.navigationController.navigationBarHidden = YES;
    [self setupPageVC:indexPath.row];
}

//                                                                  tableView  END

- (void)setupNavigationBar {
    self.VC = [[UIViewController alloc] init];
    self.navigationItem.title = @"天气";
    self.navigationController.navigationBar.prefersLargeTitles = YES;
    self.navigationItem.largeTitleDisplayMode = UINavigationItemLargeTitleDisplayModeAlways;
    
    UINavigationBarAppearance *apperance = [[UINavigationBarAppearance alloc] init];
    apperance.largeTitleTextAttributes = @{
        NSForegroundColorAttributeName : [UIColor whiteColor]
    };
    apperance.backgroundColor = [UIColor blackColor];
    self.navigationItem.standardAppearance = apperance;
    self.navigationItem.scrollEdgeAppearance = apperance;
    
    self.searchResult = [[SearchResultViewController alloc] init];
    self.searchResult.delegate = self;
    self.searchCntroller = [[UISearchController alloc] initWithSearchResultsController:self.searchResult];
    UITextField *textfield = self.searchCntroller.searchBar.searchTextField;
    textfield.backgroundColor = [UIColor colorWithWhite:0.12 alpha:1];
    textfield.tintColor = [UIColor whiteColor];
    textfield.layer.cornerRadius = 6;
    textfield.clipsToBounds = YES;
    textfield.attributedPlaceholder = [[NSAttributedString alloc] initWithString:@"搜索城市或机场" attributes:@{
        NSForegroundColorAttributeName :
        [UIColor colorWithWhite:0.65 alpha:1]
     }];
    UIImageView *icon = [textfield valueForKey:@"leftView"];
    icon.tintColor = [UIColor lightGrayColor];
    textfield.rightView = [[UIImageView alloc] initWithImage:[[UIImage systemImageNamed:@"microphone.fill"] imageWithRenderingMode:UIImageRenderingModeAlwaysOriginal]];
    
    self.searchCntroller.obscuresBackgroundDuringPresentation = YES;
    self.searchCntroller.hidesNavigationBarDuringPresentation = YES;
    self.searchCntroller.delegate = self;
    self.searchCntroller.searchResultsUpdater = self;
    self.searchCntroller.searchBar.delegate = self;
    self.navigationItem.searchController = self.searchCntroller;
    self.navigationItem.hidesSearchBarWhenScrolling = NO;
    
    UIBarButtonItem *more = [[UIBarButtonItem alloc] initWithImage:[UIImage systemImageNamed:@"ellipsis.circle"] style:UIBarButtonItemStylePlain target:self action:@selector(tapped)];
    self.item = more;
    more.tintColor = [UIColor whiteColor];
    self.navigationItem.rightBarButtonItem = more;
}

- (void)tapped {
    [self.rootView.tableView setEditing:YES animated:YES];
    self.navigationItem.rightBarButtonItem = [[UIBarButtonItem alloc] initWithTitle:@"完成" style:UIBarButtonItemStylePlain target:self action:@selector(checkoutOri)];
}

- (UITableViewCellEditingStyle)tableView:(UITableView *)tableView editingStyleForRowAtIndexPath:(NSIndexPath *)indexPath {
    return UITableViewCellEditingStyleDelete;
}

- (void)tableView:(UITableView *)tableView commitEditingStyle:(UITableViewCellEditingStyle)editingStyle forRowAtIndexPath:(NSIndexPath *)indexPath {
    if (editingStyle == UITableViewCellEditingStyleDelete) {
        WeatherModel *weather = self.section[indexPath.row];
        CityModel *city = weather.city;
        [[WeathersInstance sharedInstance].dict removeObjectForKey:@(city.ID)];
        [self.section removeObjectAtIndex:indexPath.row];
        [self.rootView.tableView reloadData];
    }
}

- (BOOL)tableView:(UITableView *)tableView canMoveRowAtIndexPath:(NSIndexPath *)indexPath {
    return YES;
}

- (void)tableView:(UITableView *)tableView moveRowAtIndexPath:(NSIndexPath *)sourceIndexPath toIndexPath:(NSIndexPath *)destinationIndexPath {
    id temp = self.section[sourceIndexPath.row];
    self.section[sourceIndexPath.row] = self.section[destinationIndexPath.row];
    self.section[destinationIndexPath.row] = temp;
}

- (void)checkoutOri {
    [self.rootView.tableView setEditing:NO animated:YES];
    self.navigationItem.rightBarButtonItem = self.item;
}

- (void)viewDidAppear:(BOOL)animated {
    [super viewDidAppear:animated];
    UISearchTextField *textField = self.searchCntroller.searchBar.searchTextField;
    textField.textColor = UIColor.whiteColor;
}

- (void)loadView {
    self.rootView = [[RootView alloc] init];
    self.view = self.rootView;
}

- (void)viewWillAppear:(BOOL)animated {
    CityModel *XianCityModel = [[CityModel alloc] init];
    XianCityModel.latitude = @(34.25833);
    XianCityModel.longitude = @(108.92861);
    XianCityModel.name = @"西安市";
    XianCityModel.admin1 = @"陕西";
    XianCityModel.ID = 1790630;
    [[WeathersInstance sharedInstance].dict setObject:@1 forKey:@(XianCityModel.ID)];
    NSString *oriStr = [NSString stringWithFormat:@"https://api.open-meteo.com/v1/forecast?latitude=%@&longitude=%@&daily=weather_code,temperature_2m_min,temperature_2m_max,sunrise,sunset,precipitation_probability_max,uv_index_max,wind_speed_10m_max,wind_direction_10m_dominant&hourly=temperature_2m,apparent_temperature,weather_code,precipitation_probability,relative_humidity_2m,wind_speed_10m,surface_pressure,visibility&current=temperature_2m,relative_humidity_2m,apparent_temperature,is_day,weather_code,wind_speed_10m,wind_direction_10m&timezone=auto", @(34.25833), @(108.92861)];
    NSString *http = [oriStr stringByAddingPercentEncodingWithAllowedCharacters:[NSCharacterSet URLQueryAllowedCharacterSet]];
    [[NetWorkManager sharedNetWork] GET:http Weather:^(WeatherModel * _Nonnull model, NSError * _Nonnull error) {
        if (error) {
            return;
        }
        model.city = XianCityModel;
        [self.section addObject:model];
        [self.rootView.tableView reloadData];
    }];
}

@end
