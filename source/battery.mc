import Toybox.Graphics;
import Toybox.Lang;
import Toybox.WatchUi;

module ToucanUi {
    //! A custom drawable that renders a battery gauge.
    //! @since 0.0.1
    class BatteryIcon extends Toybox.WatchUi.Drawable {
        private var mPercentage as Lang.Number = 0;
        private var mStrokeWidth as Lang.Number = 1;

        //! Initialize a new BatteryIcon drawable.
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
            }
        ) {
            Drawable.initialize(options);
            var rawPercentage = options.get(:percentage);
            setPercentage(rawPercentage != null ? rawPercentage : 0);
            var rawStrokeWidth = options.get(:strokeWidth);
            setStrokeWidth(rawStrokeWidth != null ? rawStrokeWidth : 1);
        }

        //! Set the current battery percentage
        //!
        //! @param value [Lang.Numeric] percentage to set
        public function setPercentage(value as Lang.Numeric) {
            mPercentage = clampNumber(value.toNumber(), 0, 100);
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
        public function setStrokeWidth(value as Lang.Numeric) {
            mStrokeWidth = value >= 1 ? value.toNumber() : 1;
        }

        //! Get the stroke width
        //!
        //! @return [Lang.Number] current stroke width
        public function getStrokeWidth() as Lang.Number {
            return mStrokeWidth;
        }

        //! Draw an object to the device context (Dc)
        //!
        //! @param dc [Graphics.Dc] Device context to draw on.
        public function draw(dc as Graphics.Dc) as Void {
            dc.setPenWidth(mStrokeWidth);
            dc.setColor(Graphics.COLOR_LT_GRAY, Graphics.COLOR_TRANSPARENT);
            var x1 = locX;
            var x2 = (locX + 0.9 * width).toNumber();
            var x3 = (locX + width).toNumber();
            var x5 = (x2 - mStrokeWidth / 2).toNumber();

            var y1 = locY;
            var stepNotch = (0.2 * height).toNumber();
            var y2 = locY + stepNotch;
            var y4 = locY + height;
            var y3 = y4 - stepNotch;

            dc.drawLine(x1, y1, x2, y1);
            dc.drawLine(x2, y1, x2, y2);
            dc.fillRectangle(x5, y2, x3 - x5, y3 - y2);
            dc.drawLine(x2, y3, x2, y4);
            dc.drawLine(x2, y4, x1, y4);
            dc.drawLine(x1, y4, x1, y1);

            if (mPercentage < 10) {
                dc.setColor(Graphics.COLOR_RED, Graphics.COLOR_TRANSPARENT);
            } else if (mPercentage < 20) {
                dc.setColor(Graphics.COLOR_ORANGE, Graphics.COLOR_TRANSPARENT);
            } else {
                dc.setColor(Graphics.COLOR_GREEN, Graphics.COLOR_TRANSPARENT);
            }
            var hstep = (0.025 * width).toNumber();
            var vstep = (0.05 * height).toNumber();
            var x4 = locX + hstep + 1;
            var y5 = locY + vstep + 1;
            var h = height - 2 * vstep - 1;
            var w = ((x2 - x1 - 2 * hstep - 1) * (mPercentage / 100d)).toNumber();
            dc.fillRectangle(x4, y5, w, h);
        }

        // TODO: move to utils
        private function clampNumber(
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
    }
}
