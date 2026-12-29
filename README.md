# WeatherForecast · iOS 原生天气预报客户端仿写

> 基于 **Objective-C + UIKit** 纯代码仿写的 **iOS 18.6 风格原生天气应用**。  
> 接入 **Open-Meteo** 实时地理编码与多维度气象接口，融合搜索防抖与异步竞态控制、可复用毛玻璃卡片容器、父子控制器 `UIPageViewController` 横向翻页及多类型气象数据可视化卡片。

![Platform](https://img.shields.io/badge/Platform-iOS%2018.0%2B-2F5D46?style=flat-square)
![Language](https://img.shields.io/badge/Language-Objective--C-8C4A6A?style=flat-square)
![API](https://img.shields.io/badge/API-Open--Meteo%20REST-575046?style=flat-square)
![Layout](https://img.shields.io/badge/Layout-UIKit%20%2B%20Masonry-4A5568?style=flat-square)

---

## 功能概览

- **城市列表主页**：仿原生大标题导航栏（`prefersLargeTitles`）与顶部内嵌 `UISearchController`，展示已添加城市的实时天气概览卡片。
- **实时城市搜索与预览添加**：
  - 输入中文/拼音关键词调用 Open-Meteo Geocoding API 实时联想匹配中国区城市；
  - 点击候选城市以模态卡片（`SheetCardViewController`）预览实时天气详情，支持一键「添加」同步回主页列表。
- **多城市横向滑屏详情**：采用 `UIPageViewController` 左右滑动切换已收藏城市，底部配备自定义页码指示栏 `BottomCardView` 一键返回城市列表。
- **8 组原生风格气象毛玻璃卡片**：
  1. 天气概况与预警提示（`WarningFirstCell`）
  2. 24 小时逐小时预报横向滚动条（`HourTempSecondCell`）
  3. 多日温度区间预报列表（`DayTempThirdCell`）
  4. 体感温度与湿度指标（`AvaBodyFourthCell`）
  5. 风速与风向展示（`WindFifthCell`）
  6. 紫外线指数与**自定义日出/日落曲线**（`UVSunSetSixthCell` + `SunCruveView`）
  7. 降水概率与能见度（`RainSeeSeventhCell`）
  8. 气压指标卡片（`PressEigthCell`）

---

## 核心架构与技术亮点

- **搜索防抖 + 异步请求竞态防护（`SearchResultViewController`）**
  - 使用 `cancelPreviousPerformRequestsWithTarget:` 配合 `performSelector:withObject:afterDelay:0.2` 实现输入防抖；
  - 新输入到来时主动 `cancel` 上一个未完成的 `NSURLSessionTask`；
  - 通过递增请求序号 `currID` 与回调 Block 捕获的 `judgeID` 比对，彻底防止旧慢请求覆盖新快结果的竞态错乱。
- **统一毛玻璃卡片组件封装（`GlassCard`）**
  - 封装 `UIVisualEffectView`（`UIBlurEffectStyleRegular`）、半透明高光遮罩层 `overLay`、极细描边及只读 `contentView` 画布，全页面气象卡片统一复用。
- **轻量级网络单例与数据建模（`NetWorkManager`）**
  - 基于原生 `NSURLSession` 单例封装地理编码查询与 `current / hourly / daily` 三层天气 JSON 解析，统一回切主线程（`dispatch_get_main_queue()`）安全回调刷新 UI。
  - 通过 `WeatherCodeTool` 将 WMO 天气代码映射为中文天气描述与对应图标/视觉状态。
- **父子控制器容器管理**：在 `WeatherRootViewController` 中通过标准容器生命周期（`addChildViewController:` / `didMoveToParentViewController:` 与对称移除）嵌入 `UIPageViewController`，支持自定义展开与退出交互。

---

## 目录结构

```text
WeatherForecast-/
├── Podfile
├── WeatherForecast.xcworkspace
└── WeatherForecast/
    ├── SceneDelegate.{h,m}
    ├── A-GlassCard/                   # GlassCard 可复用毛玻璃容器组件
    ├── B-Tool/                        # WeatherCodeTool 天气码映射 & WeathersInstance 共享数据
    ├── Model/
    │   ├── CityModel/                 # 城市经纬度与行政区划模型
    │   └── WeatherModel/              # WeatherModel / HourlyWeatherModel / DailyWeatherModel
    ├── NetWorkingInstance/            # NetWorkManager（Open-Meteo 地理编码与气象请求单例）
    └── Root/
        ├── A-Controller & A-View/     # 城市列表主页、搜索栏配置与底部翻页条
        ├── B-WeatherDetailVC/         # 详情页手势包装容器
        ├── C-SearchResultVC/          # 实时防抖城市搜索与预览添加 Sheet
        └── D-WeatherCardVC/           # 核心天气详情页与 8 组气象毛玻璃 Cell（含 SunCruveView）
```

---

## 运行方式

1. 确保已安装 **Xcode**（Deployment Target 为 iOS 18.6）与 **CocoaPods**，且模拟器可访问外网（Open-Meteo API 免费免 Key）。
2. 如需重新安装依赖，在项目根目录执行：
   ```bash
   pod install
   ```
3. 使用 Xcode 打开 **`WeatherForecast.xcworkspace`**（请勿打开 `.xcodeproj`），选择 iOS 18+ 模拟器按 `Cmd + R` 运行。

---

<sub>Early iOS Networking & UIKit Practice · by [@dyyxs-2007](https://github.com/dyyxs-2007)</sub>
