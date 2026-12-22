import Toybox.Graphics;
import Toybox.Lang;
import Toybox.Math;
import Toybox.WatchUi;

module ToucanUi {
    //! @internal
    module Internal {
        function parseColorOptions(options) as Array<[Number, Number]> {
            if (options == null) {
                options = {};
            }
            var level1 = options.get(:level1);
            if (level1 == null) {
                level1 = 10;
            }
            var color1 = options.get(:color1);
            if (color1 == null) {
                color1 = Graphics.COLOR_RED;
            }
            var level2 = options.get(:level2);
            if (level2 == null) {
                level2 = 25;
            }
            var color2 = options.get(:color2);
            if (color2 == null) {
                color2 = Graphics.COLOR_ORANGE;
            }
            var level3 = options.get(:level3);
            if (level3 == null) {
                level3 = 100;
            }
            var color3 = options.get(:color3);
            if (color3 == null) {
                color3 = Graphics.COLOR_GREEN;
            }
            return [[level1, color1], [level2, color2], [level3, color3]];
        }

        function clampNumber(
            value as Lang.Number,
            minVal as Lang.Number,
            maxVal as Lang.Number
        ) as Lang.Number {
            if (value < minVal) {
                return minVal;
            }
            if (value > maxVal) {
                return maxVal;
            }
            return value;
        }

        class SimpleColorPicker {
            private var mLevels as Array<[Number, Number]>;

            class LevelComparator {
                function compare(a as [Number, Number], b as [Number, Number]) {
                    if (a[0] < b[0]) {
                        return -1;
                    } else if (a[0] > b[0]) {
                        return 1;
                    }
                    return 0;
                }
            }

            private function sortLevels(levels as Array<[Number, Number]>) as Void {
                if (levels.size() <= 1) {
                    return;
                }
                if (levels has :sort) {
                    levels.sort(new LevelComparator() as Lang.Comparator);
                } else {
                    var n = levels.size();
                    for (var i = 0; i < n - 1; i++) {
                        for (var j = 0; j < n - i - 1; j++) {
                            if (levels[j][0] > levels[j + 1][0]) {
                                var tmp = levels[j];
                                levels[j] = levels[j + 1];
                                levels[j + 1] = tmp;
                            }
                        }
                    }
                }
            }

            public function initialize(levels as Array<[Number, Number]>) {
                mLevels = levels;
                sortLevels(mLevels);
            }

            public function pickColor(percentage as Number) as Number {
                if (mLevels.size() == 0) {
                    return Graphics.COLOR_GREEN;
                }
                for (var i = 0; i < mLevels.size() - 1; i++) {
                    if (percentage < mLevels[i][0]) {
                        return mLevels[i][1];
                    }
                }
                return mLevels[mLevels.size() - 1][1];
            }
        }
    }

    //! A base class for drawing battery gauges.
    //! @since 0.0.2
    class BaseBatteryGauge extends Toybox.WatchUi.Drawable {
        private var mPercentage as Lang.Number = 0;
        private var mStrokeWidth as Lang.Number = 1;
        private var mRadius as Number = 0;

        //! Initialize a new BaseBatteryGauge drawable.
        //!
        //! @param options [Lang.Dictionary] Configuration options passed from code or layout XML.
        //! @option options [Lang.Object] :identifier Unique drawable identifier.
        //! @option options [Lang.Numeric] :locX X coordinate of the top-left corner.
        //! @option options [Lang.Numeric] :locY Y coordinate of the top-left corner.
        //! @option options [Lang.Numeric] :width Width of the bounding box in pixels.
        //! @option options [Lang.Numeric] :height Height of the bounding box in pixels.
        //! @option options [Lang.Boolean] :visible Whether the drawable is rendered.
        //! @option options [Lang.Numeric] :percentage Initial battery level (clamped to 0..100).
        //! @option options [Lang.Numeric] :strokeWidth Stroke width of the border in pixels.
        //! @option options [Lang.Numeric] :radius Radius of the rounding.
        function initialize(
            options as {
                :identifier as Lang.Object,
                :locX as Lang.Numeric,
                :locY as Lang.Numeric,
                :width as Lang.Numeric,
                :height as Lang.Numeric,
                :visible as Lang.Boolean,
                :percentage as Lang.Numeric,
                :strokeWidth as Lang.Numeric,
                :radius as Lang.Numeric?,
            }
        ) {
            Drawable.initialize(options);
            var rawPercentage = options.get(:percentage);
            setPercentage(rawPercentage != null ? rawPercentage : 0);
            var rawStrokeWidth = options.get(:strokeWidth);
            setStrokeWidth(rawStrokeWidth != null ? rawStrokeWidth : 1);
            var rawRadius = options.get(:radius);
            setRadius(rawRadius != null ? rawRadius : 0);
        }

        //! Set the current battery percentage
        //!
        //! @param value [Lang.Numeric] percentage to set
        public function setPercentage(value as Lang.Numeric) as Void {
            mPercentage = Internal.clampNumber(value.toNumber(), 0, 100);
        }

        //! Get the current battery percentage
        //!
        //! @return [Lang.Number] current battery percentage
        public function getPercentage() as Lang.Number {
            return mPercentage;
        }

        //! Set the stroke width
        //!
        //! @param value [Lang.Number] stroke width to set
        public function setStrokeWidth(value as Lang.Numeric) as Void {
            mStrokeWidth = value >= 1 ? value.toNumber() : 1;
        }

        //! Get the stroke width
        //!
        //! @return [Lang.Number] current stroke width
        public function getStrokeWidth() as Lang.Number {
            return mStrokeWidth;
        }

        //! Set the rounding radius
        //!
        //! @param value [Lang.Numeric] rounding radius to set
        public function setRadius(value as Lang.Numeric) as Void {
            mRadius = value >= 0 ? value.toNumber() : 0;
        }

        //! Get the rounding radius
        //!
        //! @return Return the rounding radius
        public function getRadius() as Lang.Number {
            return mRadius;
        }

        //! Draw an object to the device context (Dc)
        //!
        //! @param dc [Graphics.Dc] Device context to draw on.
        public function draw(dc as Graphics.Dc) as Void {
            var fillColor = pickFillColor();
            render(dc, fillColor);
        }

        //! Pick the appropriate fill based on the percentage.
        //!
        //! @return [Lang.Number] Selected fill color.
        protected function pickFillColor() as Lang.Number {
            return Graphics.COLOR_GREEN;
        }

        //! Render the battery gauge.
        //!
        //! @param dc [Graphics.Dc] Device context to draw on.
        //! @param fillColor [Lang.Number] Fill color to use.
        protected function render(dc as Graphics.Dc, fillColor as Number) as Void {}
    }

    //! A custom drawable that renders a horizontal battery gauge.
    //! @since 0.0.2
    class HorizontalBatteryGauge extends BaseBatteryGauge {
        private var mColorPicker as Internal.SimpleColorPicker;

        //! Initialize a new BaseBatteryGauge drawable.
        //!
        //! @param options [Lang.Dictionary] Configuration options passed from code or layout XML.
        //! @option options [Lang.Object] :identifier Unique drawable identifier.
        //! @option options [Lang.Numeric] :locX X coordinate of the top-left corner.
        //! @option options [Lang.Numeric] :locY Y coordinate of the top-left corner.
        //! @option options [Lang.Numeric] :width Width of the bounding box in pixels.
        //! @option options [Lang.Numeric] :height Height of the bounding box in pixels.
        //! @option options [Lang.Boolean] :visible Whether the drawable is rendered.
        //! @option options [Lang.Numeric] :percentage Initial battery level (clamped to 0..100).
        //! @option options [Lang.Numeric] :strokeWidth Stroke width of the border in pixels.
        //! @option options [Lang.Numeric] :radius Radius of the rounding.
        //! @option options [Lang.Numeric] :level1 Upper bound for the low battery range.
        //! @option options [Lang.Number]  :color1 Fill color for the lowest battery percentages.
        //! @option options [Lang.Numeric] :level2 Upper bound for the middle battery range.
        //! @option options [Lang.Number]  :color2 Fill color for the middle battery percentages.
        //! @option options [Lang.Number]  :color3 Fill color for the highest battery percentages.
        function initialize(
            options as {
                :identifier as Lang.Object,
                :locX as Lang.Numeric,
                :locY as Lang.Numeric,
                :width as Lang.Numeric,
                :height as Lang.Numeric,
                :visible as Lang.Boolean,
                :percentage as Lang.Numeric,
                :strokeWidth as Lang.Numeric,
                :radius as Lang.Numeric,
                :level1 as Lang.Numeric,
                :color1 as Lang.Number,
                :level2 as Lang.Numeric,
                :color2 as Lang.Number,
                :color3 as Lang.Number,
            }
        ) {
            mColorPicker = new Internal.SimpleColorPicker(Internal.parseColorOptions(options));
            BaseBatteryGauge.initialize(options);
        }

        //! Pick the appropriate fill based on the percentage.
        //!
        //! @return [Lang.Number] Selected fill color.
        protected function pickFillColor() as Number {
            return mColorPicker.pickColor(getPercentage());
        }

        //! Render the battery gauge.
        //!
        //! @param dc [Graphics.Dc] Device context to draw on.
        //! @param fillColor [Lang.Number] Fill color to use.
        protected function render(dc as Graphics.Dc, fillColor as Number) as Void {
            dc.setPenWidth(getStrokeWidth());
            dc.setColor(Graphics.COLOR_LT_GRAY, Graphics.COLOR_TRANSPARENT);
            var x1 = locX;
            var x2 = (locX + 0.9 * width).toNumber();
            var x3 = (locX + width).toNumber();
            var x4 = (x2 - getStrokeWidth() / 2).toNumber();

            var y1 = locY;
            var stepNotch = (0.2 * height).toNumber();
            var y2 = locY + stepNotch;
            var y4 = locY + height;
            var y3 = y4 - stepNotch;

            var radius = getRadius();

            if (radius > 0) {
                dc.fillRoundedRectangle(x4, y2, x3 - x4, y3 - y2, radius);
                dc.fillRectangle(x2, y2, radius, y3 - y2);
            } else {
                dc.fillRectangle(x4, y2, x3 - x4, y3 - y2);
            }
            dc.drawLine(x1 + radius, y1, x2 - radius, y1);
            dc.drawLine(x1 + radius, y4, x2 - radius, y4);
            dc.drawLine(x2, y1 + radius, x2, y4 - radius);
            dc.drawLine(x1, y1 + radius, x1, y4 - radius);
            if (radius > 0) {
                dc.drawArc(x1 + radius, y1 + radius, radius, Graphics.ARC_COUNTER_CLOCKWISE, 90, 180);
                dc.drawArc(x1 + radius, y4 - radius, radius, Graphics.ARC_COUNTER_CLOCKWISE, 180, 270);
                dc.drawArc(x2 - radius, y1 + radius, radius, Graphics.ARC_COUNTER_CLOCKWISE, 0, 90);
                dc.drawArc(x2 - radius, y4 - radius, radius, Graphics.ARC_CLOCKWISE, 0, 270);
            }

            var hstep = (0.025 * width + getStrokeWidth() / 2).toNumber();
            var vstep = (0.05 * height + getStrokeWidth() / 2).toNumber();
            var x5 = locX + hstep + 1;
            var y5 = locY + vstep + 1;
            var h = height - 2 * vstep - 1;
            var w = ((x2 - x1 - 2 * hstep - 1) * (getPercentage() / 100d)).toNumber();
            dc.setColor(fillColor, Graphics.COLOR_TRANSPARENT);
            if (radius > 0) {
                dc.fillRoundedRectangle(x5, y5, w, h, radius);
            } else {
                dc.fillRectangle(x5, y5, w, h);
            }
        }
    }

    //! A custom drawable that renders a vertical battery gauge.
    //! @since 0.0.2
    class VerticalBatteryGauge extends BaseBatteryGauge {
        private var mColorPicker as Internal.SimpleColorPicker;

        //! Initialize a new BaseBatteryGauge drawable.
        //!
        //! @param options [Lang.Dictionary] Configuration options passed from code or layout XML.
        //! @option options [Lang.Object] :identifier Unique drawable identifier.
        //! @option options [Lang.Numeric] :locX X coordinate of the top-left corner.
        //! @option options [Lang.Numeric] :locY Y coordinate of the top-left corner.
        //! @option options [Lang.Numeric] :width Width of the bounding box in pixels.
        //! @option options [Lang.Numeric] :height Height of the bounding box in pixels.
        //! @option options [Lang.Boolean] :visible Whether the drawable is rendered.
        //! @option options [Lang.Numeric] :percentage Initial battery level (clamped to 0..100).
        //! @option options [Lang.Numeric] :strokeWidth Stroke width of the border in pixels.
        //! @option options [Lang.Numeric] :radius Radius of the rounding.
        //! @option options [Lang.Numeric] :level1 Upper bound for the low battery range.
        //! @option options [Lang.Number]  :color1 Fill color for the lowest battery percentages.
        //! @option options [Lang.Numeric] :level2 Upper bound for the middle battery range.
        //! @option options [Lang.Number]  :color2 Fill color for the middle battery percentages.
        //! @option options [Lang.Number]  :color3 Fill color for the highest battery percentages.
        function initialize(
            options as {
                :identifier as Lang.Object,
                :locX as Lang.Numeric,
                :locY as Lang.Numeric,
                :width as Lang.Numeric,
                :height as Lang.Numeric,
                :visible as Lang.Boolean,
                :percentage as Lang.Numeric,
                :strokeWidth as Lang.Numeric,
                :radius as Lang.Numeric,
                :level1 as Lang.Numeric,
                :color1 as Lang.Number,
                :level2 as Lang.Numeric,
                :color2 as Lang.Number,
                :color3 as Lang.Number,
            }
        ) {
            mColorPicker = new Internal.SimpleColorPicker(Internal.parseColorOptions(options));
            BaseBatteryGauge.initialize(options);
        }

        //! Pick the appropriate fill based on the percentage.
        //!
        //! @return [Lang.Number] Selected fill color.
        protected function pickFillColor() as Number {
            return mColorPicker.pickColor(getPercentage());
        }

        //! Render the battery gauge.
        //!
        //! @param dc [Graphics.Dc] Device context to draw on.
        //! @param fillColor [Lang.Number] Fill color to use.
        protected function render(dc as Graphics.Dc, fillColor as Number) as Void {
            dc.setPenWidth(getStrokeWidth());
            dc.setColor(Graphics.COLOR_LT_GRAY, Graphics.COLOR_TRANSPARENT);
            var x1 = locX;
            var x2 = (locX + 0.2 * width).toNumber();
            var x4 = (locX + width).toNumber();
            var x3 = (x4 - 0.2 * width).toNumber();

            var y1 = locY;
            var y2 = (locY + 0.1 * height).toNumber();
            var y3 = locY + height;
            var y4 = (y2 - getStrokeWidth() / 2).toNumber();

            var radius = getRadius();

            if (radius > 0) {
                dc.fillRoundedRectangle(x2, y1, x3 - x2, y4 - y1, radius);
                dc.fillRectangle(x2, y2 - radius, x3 - x2, radius);
            } else {
                dc.fillRectangle(x2, y1, x3 - x2, y4 - y1);
            }

            dc.drawLine(x1 + radius, y3, x4 - radius, y3);
            dc.drawLine(x1, y2 + radius, x1, y3 - radius);
            dc.drawLine(x4, y2 + radius, x4, y3 - radius);
            dc.drawLine(x1 + radius, y2, x4 - radius, y2);

            if (radius > 0) {
                dc.drawArc(x1 + radius, y2 + radius, radius, Graphics.ARC_COUNTER_CLOCKWISE, 90, 180);
                dc.drawArc(x1 + radius, y3 - radius, radius, Graphics.ARC_COUNTER_CLOCKWISE, 180, 270);
                dc.drawArc(x4 - radius, y2 + radius, radius, Graphics.ARC_COUNTER_CLOCKWISE, 0, 90);
                dc.drawArc(x4 - radius, y3 - radius, radius, Graphics.ARC_CLOCKWISE, 0, 270);
            }

            var hstep = (0.05 * width + getStrokeWidth() / 2).toNumber();
            var vstep = (0.025 * height + getStrokeWidth() / 2).toNumber();
            var x5 = locX + hstep + 1;
            var y5 = locY + height - (vstep + 1);
            var h = ((y3 - y2 - 2 * vstep - 1) * (getPercentage() / 100d)).toNumber();
            var w = width - 2 * hstep - 1;
            dc.setColor(fillColor, Graphics.COLOR_TRANSPARENT);
            if (radius > 0) {
                dc.fillRoundedRectangle(x5, y5 - h, w, h, radius);
            } else {
                dc.fillRectangle(x5, y5 - h, w, h);
            }
        }
    }
}
