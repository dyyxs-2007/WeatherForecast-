//
//  SearchResultViewController.h
//  WeatherForecast
//
//  Created by 秋雨梧桐叶落莳 on 2026/7/17.
//

#import <UIKit/UIKit.h>
#import "WeatherModel.h"

NS_ASSUME_NONNULL_BEGIN

@protocol SearchResultDelegate <NSObject>

- (void)addWeather:(WeatherModel *)weatherModel;
- (void)closeSearch;
@end

@interface SearchResultViewController : UIViewController
- (void)updataWithString:(NSString *)keyWord;
@property (nonatomic, weak) id<SearchResultDelegate> delegate;
@end

NS_ASSUME_NONNULL_END
