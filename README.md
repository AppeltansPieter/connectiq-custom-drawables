# ToucanUi
Custom `WatchUi.Drawable` components for Garmin Connect IQ watch faces and apps.

**Import:** The interface and and class names are currently unstable and might change at any moment.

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

### Ring gauge
`ToucanUi.RingGauge` — renders a ring gauge with a percentage-scaled fill.

![Ring gauge](./images/ring_gauge.png)

| Option             | Type         | Default             | Description |
|--------------------|--------------|---------------------|-------------|
| :identifier        | Object       |  —                  | Unique drawable identifier.
| :locX / :locY      | Numeric      |  —                  | Top-left coordinates in pixels. |
| :visible           | Boolean      | true                | Whether the drawable is rendered. |
| :radius            | Numeric      | 20                  | Centerline radius of the progress ring in pixels. |
| :arcWidth          | Numeric      | 5                   | Stroke thickness of the ring in pixels.
| :startAngle        | Numeric      | 90                  | Starting angle in degrees. |
| :progressDirection | ArcDirection | Graphics.ARC_CLOCKWISE | Direction in which the progress arc advances. |
| :trackColor        | Number       | Graphics.COLOR_DK_GRAY | Color of the untracked background ring (RGB/hex). |
| :progressColor     | Number       | Graphics.COLOR_ORANGE | Color of the filled progress arc (RGB/hex). |
| :value             | Numeric?     | 0                   | Current metric value; `null` when no reading is available yet. |
| :target            | Numeric      | 0                   | Goal value used to compute progress ratio (`value / target`). |
| :showValue         | Boolean      | false               | Whether to draw the numeric `:value` in the center. |
| :textFont          | FontType or Lang.ResourceId | Graphics.FONT_SYSTEM_SMALL | Font or font resource ID for the value text. |
| :textColor         | Number       |  —                  | Color of the centered value text (RGB/hex). |
| :iconText          | String       |  —                  | Glyph or character string for an icon font in the center. |
| :iconFont          | FontType or Lang.ResourceId |  —   | Font enum or font resource ID for `:iconText`. |
| :iconColor         | Number       |  —                  | Color of the centered icon glyph (RGB/hex). |

#### Functions
 - `setValue(value as Numeric)`: set the current value.
 - `setTarget(value as Numeric)`: set the target value.

 ### Clock hands
`ToucanUi.ClockHands` — renders an analog clock with an hour and a minute mark.

![Clock hands](./images/watchHands.png)

| Option             | Type         | Default | Description |
|--------------------|--------------|---------|-------------|
| :identifier        | Lang.Object  | —       | Unique drawable identifier. |
| :visible           | Lang.Boolean | `true`  | Whether the drawable is rendered. |
| :centerX           | Lang.Numeric | —       | X coordinate of the clock center pivot in pixels. |
| :centerY           | Lang.Numeric | —       | Y coordinate of the clock center pivot in pixels. |
| :hour              | Lang.Number  | —       | Hour value used to position the hour hand. |
| :hourLength        | Lang.Numeric | 60     | Length of the hour hand in pixels. |
| :hourWidth         | Lang.Numeric | 10      | Stroke thickness of the hour hand in pixels. |
| :hourColor         | Lang.Number  | `COLOR_DK_GRAY` | Color of the hour hand (RGB/hex). |
| :minute            | Lang.Number  | —       | Minute value used to position the minute hand. |
| :minuteLength      | Lang.Numeric | 100     | Length of the minute hand in pixels. |
| :minuteWidth       | Lang.Numeric | 6       | Stroke thickness of the minute hand in pixels. |
| :minuteColor       | Lang.Number  | `COLOR_LT_GRAY` | Color of the minute hand (RGB/hex). |
| :centerRadius      | Lang.Numeric | 10      | Radius of the center pivot cap in pixels. |
| :centerColor       | Lang.Number  | `COLOR_LT_GRAY` | Color of the center pivot cap (RGB/hex). |

#### Functions
- `setHour(value as Lang.Number)`: set the current hour
- `setMinute(value as Lang.Number)`: set the current minute

### Clock marks

`ToucanUi.ClockMarks` — renders a tick-mark dial for an analog clock.

![Clock marks](./images/clockMarks.png)

| Option             | Type          | Default | Description |
|--------------------|---------------|---------|-------------|
| :identifier        | Lang.Object   | —       | Unique drawable identifier. |
| :locX/locY         | Lang.Numeric? | 0/0     | Coordinate of the top-left corner. |
| :visible           | Lang.Boolean  | true    | Whether the drawable is rendered. |
| :radius            | Lang.Numeric  | —       | Radius of the dial in pixels. |
| :majorLength       | Lang.Numeric? | —       | Length of major tick marks in pixels. |
| :majorWidth        | Lang.Numeric? | —       | Stroke thickness of major tick marks in pixels. |
| :majorColor        | Lang.Number?  | —       | Color of major tick marks (RGB/hex). |
| :minorLength       | Lang.Numeric? | —       | Length of minor tick marks in pixels. |
| :minorWidth        | Lang.Numeric? | —       | Stroke thickness of minor tick marks in pixels. |
| :minorColor        | Lang.Number?  | —       | Color of minor tick marks (RGB/hex). |

### Moon phase

`ToucanUi.MoonPhase` — renders a specific moon phase.

![Moon phase drawable](./images/moonPhase.png)

| Option             | Type          | Default | Description |
|--------------------|---------------|---------|-------------|
| :identifier        | Lang.Object   | —       | Unique drawable identifier. |
| :locX/:locY        | Lang.Numeric  | —       | Coordinate of the top-left corner. |
| :visible           | Lang.Boolean  | true    | Whether the drawable is rendered. |
| :radius            | Lang.Numeric  | —       | Radius of the moon in pixels. |
| :hemisphere        | Hemisphere    | NORTHERN_HEMISPHERE | Observer hemisphere controlling illumination orientation. |
| :phase             | Lang.Numeric  | 0f      | Normalized lunar phase in `[0.0, 1.0]`. |
| :litColor          | Lang.Number   | `0xFFFFFF` | Color of the illuminated portion of the moon (RGB/hex). |
| :darkColor         | Lang.Number   | `0x000000` | Color of the shadowed portion of the moon (RGB/hex). |
| :contourColor      | Lang.Number   | `0xAAAAAA` |Color of the moon's outer border (RGB/hex). |

## Change log

### 0.0.6 (2026-12-30)

- Add temperature gauge

### 0.0.5 (2026-12-29)

- Add moon phase

### 0.0.4 (2026-12-27)

- Add clock hands and marks

### 0.0.3 (2026-12-25)

- Add ring gauge

### 0.0.2 (2026-12-22)

- Differentiate between Horizontal and Vertical Battery Gauge

### 0.0.1 (2026-12-22)

- Add interactive battery gauge

### 0.0.0 (2026-12-21)

- Setup repo