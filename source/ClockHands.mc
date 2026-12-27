import Toybox.Graphics;
import Toybox.Lang;
import Toybox.System;
import Toybox.WatchUi;

module ToucanUi {
    //! Analog clock with hour and minute hands.
    //!
    //! Example:
    //! ```xml
    //! <drawable id="watchHands" class="ToucanUi.ClockHands">
    //!     <param name="centerX">dc.getWidth()/2</param>
    //!     <param name="centerY">dc.getHeight()/2</param>
    //!     <param name="hourLength">0.2 * dc.getHeight()</param>
    //!     <param name="hourWidth">0.04 * dc.getHeight()</param>
    //!     <param name="hourColor">Graphics.COLOR_DK_GRAY</param>
    //!     <param name="minuteLength">0.4 * dc.getHeight()</param>
    //!     <param name="minuteWidth">0.02 * dc.getHeight()</param>
    //!     <param name="minuteColor">Graphics.COLOR_LT_GRAY</param>
    //!     <param name="centerRadius">0.03 * dc.getHeight()</param>
    //!     <param name="centerColor">Graphics.COLOR_LT_GRAY</param>
    //! </drawable>
    //! ```
    //!
    //! @since 0.0.4
    class ClockHands extends WatchUi.Drawable {
        private var mCenterX as Lang.Number = 120;
        private var mCenterY as Lang.Number = 120;
        private var mHour as Lang.Number = 12;
        private var mHourLength as Lang.Number = 60;
        private var mHourWidth as Lang.Number = 10;
        private var mHourColor as Lang.Number = Graphics.COLOR_DK_GRAY;
        private var mMinute as Lang.Number = 15;
        private var mMinuteLength as Lang.Number = 100;
        private var mMinuteWidth as Lang.Number = 6;
        private var mMinuteColor as Lang.Number = Graphics.COLOR_LT_GRAY;
        private var mCenterRadius as Lang.Number = 10;
        private var mCenterColor as Lang.Number = Graphics.COLOR_LT_GRAY;

        //! Initializes an analog clock drawable with hour and minute hands.
        //!
        //! @param options Configuration options passed from code or layout XML.
        //! @option options [Lang.Object] :identifier Unique drawable identifier.
        //! @option options [Lang.Boolean] :visible Whether the drawable is rendered.
        //! @option options [Lang.Numeric] :centerX X coordinate of the clock center pivot in pixels.
        //! @option options [Lang.Numeric] :centerY Y coordinate of the clock center pivot in pixels.
        //! @option options [Lang.Number] :hour Hour value used to position the hour hand.
        //! @option options [Lang.Numeric] :hourLength Length of the hour hand in pixels.
        //! @option options [Lang.Numeric] :hourWidth Stroke thickness of the hour hand in pixels.
        //! @option options [Lang.Number] :hourColor Color of the hour hand (RGB/hex).
        //! @option options [Lang.Number] :minute Minute value used to position the minute hand.
        //! @option options [Lang.Numeric] :minuteLength Length of the minute hand in pixels.
        //! @option options [Lang.Numeric] :minuteWidth Stroke thickness of the minute hand in pixels.
        //! @option options [Lang.Number] :minuteColor Color of the minute hand (RGB/hex).
        //! @option options [Lang.Numeric] :centerRadius Radius of the center pivot cap in pixels.
        //! @option options [Lang.Number] :centerColor Color of the center pivot cap (RGB/hex).
        function initialize(
            options as {
                :identifier as Lang.Object,
                :visible as Lang.Boolean,
                :centerX as Lang.Numeric,
                :centerY as Lang.Numeric,
                :hour as Lang.Number,
                :hourLength as Lang.Numeric,
                :hourWidth as Lang.Numeric,
                :hourColor as Lang.Number,
                :minute as Lang.Number,
                :minuteLength as Lang.Numeric,
                :minuteWidth as Lang.Numeric,
                :minuteColor as Lang.Number,
                :centerRadius as Lang.Numeric,
                :centerColor as Lang.Number,
            }
        ) {
            if (options == null) {
                options = {};
            }
            var rawCenterX = options.get(:centerX);
            if (rawCenterX != null) { // Throw exception if null?
                setCenterX(rawCenterX);
            }

            var rawCenterY = options.get(:centerY);
            if (rawCenterY != null) { // Throw exception if null?
                setCenterY(rawCenterY);
            }

            var rawHour = options.get(:hour);
            if (rawHour != null) {
                setHour(rawHour.toNumber());
            }

            var rawHourLength = options.get(:hourLength);
            if (rawHourLength != null) {
                setHourLength(rawHourLength);
            }

            var rawHourWidth = options.get(:hourWidth);
            if (rawHourWidth != null) {
                setHourWidth(rawHourWidth);
            }

            var rawHourColor = options.get(:hourColor);
            if (rawHourColor != null) {
                setHourColor(rawHourColor);
            }

            var rawMinute = options.get(:minute);
            if (rawMinute != null) {
                setMinute(rawMinute);
            }

            var rawMinuteLength = options.get(:minuteLength);
            if (rawMinuteLength != null) {
                setMinuteLength(rawMinuteLength);
            }

            var rawMinuteWidth = options.get(:minuteWidth);
            if (rawMinuteWidth != null) {
                setMinuteWidth(rawMinuteWidth);
            }

            var rawMinuteColor = options.get(:minuteColor);
            if (rawMinuteColor != null) {
                setMinuteColor(rawMinuteColor);
            }

            var rawCenterRadius = options.get(:centerRadius);
            if (rawCenterRadius != null) {
                setCenterRadius(rawCenterRadius);
            }

            var rawCenterColor = options.get(:centerColor);
            if (rawCenterColor != null) {
                setCenterColor(rawCenterColor);
            }

            var offset = Internal.max(getHourLength(), getMinuteLength());
            options[:width] = 2 * offset;
            options[:height] = 2 * offset;
            options[:locX] = getCenterX() - offset;
            options[:locY] = getCenterY() - offset;

            Drawable.initialize(options);
        }

        //! Set the x coordinate of the center.
        //!
        //! @param value [Lang.Number] The x coordinate of the center.
        public function setCenterX(value as Lang.Number) as Void {
            mCenterX = value;
        }

        //! Get the x coordinate of the center.
        //!
        //! @return [Lang.Number] The x coordinate of the center.
        public function getCenterX() as Lang.Number {
            return mCenterX;
        }

        //! Set the y coordinate of the center.
        //!
        //! @param value [Lang.Number] The y coordinate of the center.
        public function setCenterY(value as Lang.Number) as Void {
            mCenterY = value;
        }

        //! Get the y coordinate of the center.
        //!
        //! @return [Lang.Number] The y coordinate of the center.
        public function getCenterY() as Lang.Number {
            return mCenterY;
        }

        //! Set the hour.
        //!
        //! @param value [Lang.Number] The hour to set.
        public function setHour(value as Lang.Number) as Void {
            mHour = Internal.clampNumber(value, 0, 23);
        }

        //! Get the hour.
        //!
        //! @return [Lang.Number] The current hour.
        public function getHour() as Lang.Number {
            return mHour;
        }

        //! Set the length of the hour hand.
        //!
        //! @param value [Lang.Number] The length of the hour hand.
        public function setHourLength(value as Lang.Number) as Void {
            mHourLength = value >= 1 ? value : 1;
        }

        //! Get the length of the hour hand.
        //!
        //! @return [Lang.Number] The length of the hour hand.
        public function getHourLength() as Lang.Number {
            return mHourLength;
        }

        //! Set the width of the hour hand.
        //!
        //! @param value [Lang.Number] The width of the hour hand.
        public function setHourWidth(value as Lang.Number) as Void {
            mHourWidth = value >= 1 ? value : 1;
        }

        //! Get the width of the hour hand.
        //!
        //! @return [Lang.Number] The width of the hour hand.
        public function getHourWidth() as Lang.Number {
            return mHourWidth;
        }

        //! Set the color of the hour hand.
        //!
        //! @param value [Lang.Number] The color of the hour hand.
        public function setHourColor(value as Lang.Number) as Void {
            mHourColor = value;
        }

        //! Get the color of the hour hand.
        //!
        //! @return [Lang.Number] The color of the hour hand.
        public function getHourColor() as Lang.Number {
            return mHourColor;
        }

        //! Set the current minute.
        //!
        //! @param value [Lang.Number] The current minute.
        public function setMinute(value as Lang.Number) as Void {
            mMinute = Internal.clampNumber(value, 0, 59);
        }

        //! Get the current minute.
        //!
        //! @return [Lang.Number] The current minute.
        public function getMinute() as Lang.Number {
            return mMinute;
        }

        //! Set the length of the minute hand.
        //!
        //! @param value [Lang.Number] The length of the minute hand.
        public function setMinuteLength(value as Lang.Number) as Void {
            mMinuteLength = value >= 1 ? value : 1;
        }

        //! Get the length of the minute hand.
        //!
        //! @return [Lang.Number] The length of the minute hand.
        public function getMinuteLength() as Lang.Number {
            return mMinuteLength;
        }

        //! Set the width of the minute hand.
        //!
        //! @param value [Lang.Number] The width of the minute hand.
        public function setMinuteWidth(value as Lang.Number) as Void {
            mMinuteWidth = value >= 1 ? value : 1;
        }

        //! Get the width of the minute hand.
        //!
        //! @return [Lang.Number] The width of the minute hand.
        public function getMinuteWidth() as Lang.Number {
            return mMinuteWidth;
        }

        //! Set the color of the minute hand.
        //!
        //! @param value [Lang.Number] The color of the minute hand.
        public function setMinuteColor(value as Lang.Number) as Void {
            mMinuteColor = value;
        }

        //! Get the color of the minute hand.
        //!
        //! @return [Lang.Number] The color of the minute hand.
        public function getMinuteColor() as Lang.Number {
            return mMinuteColor;
        }

        //! Set the center radius.
        //!
        //! @param value [Lang.Number] The center radius.
        public function setCenterRadius(value as Lang.Number) as Void {
            mCenterRadius = value >= 1 ? value : 1;
        }

        //! Get the center radius.
        //!
        //! @return [Lang.Number] The center radius.
        public function getCenterRadius() as Lang.Number {
            return mCenterRadius;
        }

        //! Set the center color.
        //!
        //! @param value [Lang.Number] The center color.
        public function setCenterColor(value as Lang.Number) as Void {
            mCenterColor = value;
        }

        //! Get the center color.
        //!
        //! @return [Lang.Number] The center color.
        public function getCenterColor() as Lang.Number {
            return mCenterColor;
        }

        private function calculateTip(
            centerX as Lang.Number,
            centerY as Lang.Number,
            angle as Lang.Float,
            length as Lang.Numeric
        ) as Graphics.Point2D {
            var lengthOffsetX = Math.cos(angle) * length;
            var lengthOffsetY = Math.sin(angle) * length;
            return [centerX + lengthOffsetX, centerY - lengthOffsetY];
        }

        private function calculateVertices(
            centerX as Lang.Number,
            centerY as Lang.Number,
            angle as Lang.Float,
            length as Lang.Numeric,
            width as Lang.Numeric
        ) as Lang.Array<Graphics.Point2D> {
            var widthOffsetX = 0.5f * Math.sin(angle) * width;
            var widthOffsetY = 0.5f * Math.cos(angle) * width;
            var tipCoordinates = calculateTip(centerX, centerY, angle, length);

            var xh1 = centerX - widthOffsetX;
            var yh1 = centerY - widthOffsetY;
            var xh2 = tipCoordinates[0] - widthOffsetX;
            var yh2 = tipCoordinates[1] - widthOffsetY;
            var xh3 = tipCoordinates[0] + widthOffsetX;
            var yh3 = tipCoordinates[1] + widthOffsetY;
            var xh4 = centerX + widthOffsetX;
            var yh4 = centerY + widthOffsetY;

            return [[xh1, yh1], [xh2, yh2], [xh3, yh3], [xh4, yh4]];
        }

        //! Draw an object to the device context (Dc)
        //!
        //! @param dc [Graphics.Dc] Device context to draw on.
        public function draw(dc as Graphics.Dc) as Void {
            dc.setColor(getHourColor(), Graphics.COLOR_TRANSPARENT);
            var hourAngle = Math.PI / 2f
                - ((getHour().toFloat() + getMinute().toFloat() / 60f) / 6f) * Math.PI;
            dc.fillPolygon(
                calculateVertices(
                    getCenterX(),
                    getCenterY(),
                    hourAngle,
                    getHourLength() - getHourWidth() / 2f,
                    getHourWidth()
                )
            );
            var hourTipCoordinates = calculateTip(
                getCenterX(),
                getCenterY(),
                hourAngle,
                getHourLength() - getHourWidth() / 2f
            );
            dc.fillCircle(hourTipCoordinates[0], hourTipCoordinates[1], getHourWidth() / 2f);

            dc.setColor(getMinuteColor(), Graphics.COLOR_TRANSPARENT);
            var minuteAngle = Math.PI / 2f - (getMinute().toFloat() / 30f) * Math.PI;
            dc.fillPolygon(
                calculateVertices(
                    getCenterX(),
                    getCenterY(),
                    minuteAngle,
                    getMinuteLength() - getMinuteWidth() / 2f,
                    getMinuteWidth()
                )
            );
            var minuteTipCoordinates = calculateTip(
                getCenterX(),
                getCenterY(),
                minuteAngle,
                getMinuteLength() - getMinuteWidth() / 2f
            );
            dc.fillCircle(minuteTipCoordinates[0], minuteTipCoordinates[1], getMinuteWidth() / 2f);

            dc.setColor(getCenterColor(), Graphics.COLOR_TRANSPARENT);
            dc.fillCircle(getCenterX(), getCenterY(), getCenterRadius());

            dc.setColor(Graphics.COLOR_BLACK, Graphics.COLOR_TRANSPARENT);
            dc.fillCircle(getCenterX(), getCenterY(), getCenterRadius() / 3f);
        }
    }
}
