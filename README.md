# ToucanUi
Custom `WatchUi.Drawable` components for Garmin Connect IQ watch faces and apps.

## Usage

### In `layout.xml`
```xml
<drawable id="BatteryIcon" class="ToucanUi.HorizontalBatteryGauge">
    <param name="locX">20</param>
    <param name="locY">90</param>
    <param name="width">201</param>
    <param name="height">101</param>
    <param name="strokeWidth">3</param>
    <param name="radius">16</param>
</drawable>
```

### In Monkey C
```monkeyc
import ToucanUi;

var batteryGauge = new HorizontalBatteryGauge(
    {:locX => 20, 
     :locY => 80, 
     :width => 201, 
     :height => 101, 
     :strokeWidth => 3,
     :radius => 16,
     });
    
batteryGauge.setPercentage(64);
```

## Provided drawables

### Horizontal battery gauge
`ToucanUi.HorizontalBatteryGauge` — renders a horizontal battery gauge with a percentage-scaled fill.

![Horizontal battery gauge](./images/horizontal_battery_gauge.png)

| Option           | Type    | Default             | Description
|------------------|---------|---------------------|-------------|
| :locX / :locY	   | Numeric |  —                  | Top-left coordinates in pixels. |
| :width / :height | Numeric |  —	               | Bounding box dimensions in pixels. |
| :percentage	   | Numeric | 0                   | Initial battery level, clamped to 0..100. |
| :strokeWidth	   | Numeric | 1                   | Border stroke width (minimum 1). |
| :radius	       | Numeric | 0                   | Corner rounding radius (0 for sharp corners). |
| :level1–:level3  | Numeric | 10, 25, 100         | Threshold percentages for color stops. |
| :color1–:color3  | Number	 | Red, Orange, Green  | Graphics.COLOR_* values for each threshold. |

#### Functions
 - `setPercentage(value as Number)`: set the current battery percentage.

### Vertical battery gauge
`ToucanUi.VerticalBatteryGauge` — renders a vertical battery gauge with a percentage-scaled fill.

![Vertical battery gauge](./images/vertical_battery_gauge.png)

| Option           | Type    | Default             | Description
|------------------|---------|---------------------|-------------|
| :locX / :locY	   | Numeric |  —                  | Top-left coordinates in pixels. |
| :width / :height | Numeric |  —	               | Bounding box dimensions in pixels. |
| :percentage	   | Numeric | 0                   | Initial battery level, clamped to 0..100. |
| :strokeWidth	   | Numeric | 1                   | Border stroke width (minimum 1). |
| :radius	       | Numeric | 0                   | Corner rounding radius (0 for sharp corners). |
| :level1–:level3  | Numeric | 10, 25, 100         | Threshold percentages for color stops. |
| :color1–:color3  | Number	 | Red, Orange, Green  | Graphics.COLOR_* values for each threshold. |

#### Functions
 - `setPercentage(value as Number)`: set the current battery percentage.

## Change log

### 0.0.2 (2026-12-22)

- Differentiate between Horizontal and Vertical Battery Gauge

### 0.0.1 (2026-12-22)

- Add interactive battery gauge

### 0.0.0 (2026-12-21)

- Setup repo