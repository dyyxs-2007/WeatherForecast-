# WeatherForecast · iOS 天气预报客户端仿写

> 基于 **Objective-C** 与 **UIKit** 仿写的 iOS 原生风格天气应用，接入 **Open-Meteo** 实时接口，支持城市搜索、多城市切换与多维度气象展示。

![Platform](https://img.shields.io/badge/Platform-iOS%2018.0%2B-2F5D46?style=flat-square)
![Language](https://img.shields.io/badge/Language-Objective--C-8C4A6A?style=flat-square)
![API](https://img.shields.io/badge/API-Open--Meteo-575046?style=flat-square)

---

## 主要功能

- **城市列表主页**：大标题导航栏搭配顶部搜索框，展示已添加城市的实时天气概览。
- **城市搜索与添加**：输入关键词联想匹配城市，点击后以预览卡片查看详情并一键添加到主页；搜索过程做了输入防抖和过期请求过滤。
- **多城市滑屏详情**：通过 `UIPageViewController` 左右滑动切换不同城市，底部支持快速返回列表。
- **毛玻璃气象卡片**：统一封装半透明毛玻璃容器，展示天气预警、逐小时预报、多日温度区间、体感湿度、风速风向、紫外线与日出日落曲线、降水能见度及气压等信息。

## 目录结构

```text
WeatherForecast-/
├── Podfile
├── WeatherForecast.xcworkspace
└── WeatherForecast/
    ├── A-GlassCard/               # 可复用毛玻璃卡片组件
    ├── B-Tool/                    # 天气代码映射与共享数据工具
    ├── Model/                     # 城市与实时/逐小时/每日天气模型
    ├── NetWorkingInstance/        # Open-Meteo 网络请求与 JSON 解析
    └── Root/                      # 城市列表主页、实时搜索与天气详情卡片页
```

## 运行方式

1. 需要 **Xcode**（iOS 18+ SDK）与 **CocoaPods**，模拟器联网即可直接访问 Open-Meteo（免 API Key）。
2. 如需重新安装依赖，在项目根目录执行 `pod install`。
3. 使用 Xcode 打开 **`WeatherForecast.xcworkspace`**，选择模拟器后 `Cmd + R` 运行。

---

<sub>Early iOS Practice · by [@dyyxs-2007](https://github.com/dyyxs-2007)</sub>
