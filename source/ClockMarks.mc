import Toybox.Graphics;
import Toybox.Lang;
import Toybox.WatchUi;

import ToucanUi.Internal;

module ToucanUi {
    class ClockMarks extends WatchUi.Drawable {
        private var mRadius as Lang.Number = 1;
        private var mMajorLength as Lang.Number = 20;
        private var mMajorWidth as Lang.Number = 5;
        private var mMajorColor as Lang.Number = Graphics.COLOR_DK_BLUE;
        private var mMinorLength as Lang.Number = 10;
        private var mMinorWidth as Lang.Number = 3;
        private var mMinorColor as Lang.Number = Graphics.COLOR_LT_GRAY;

        //! Initializes a tick-mark dial drawable with configurable major and minor ticks.
        //!
        //! @param options Configuration options passed from code or layout XML.
        //! @option options [Lang.Object] :identifier Unique drawable identifier.
        //! @option options [Lang.Numeric?] :locX X coordinate of the top-left corner; defaults to `0`.
        //! @option options [Lang.Numeric?] :locY Y coordinate of the top-left corner; defaults to `0`.
        //! @option options [Lang.Boolean] :visible Whether the drawable is rendered.
        //! @option options [Lang.Numeric] :radius Radius of the dial in pixels.
        //! @option options [Lang.Numeric?] :majorLength Length of major tick marks in pixels.
        //! @option options [Lang.Numeric?] :majorWidth Stroke thickness of major tick marks in pixels.
        //! @option options [Lang.Number?] :majorColor Color of major tick marks (RGB/hex).
        //! @option options [Lang.Numeric?] :minorLength Length of minor tick marks in pixels.
        //! @option options [Lang.Numeric?] :minorWidth Stroke thickness of minor tick marks in pixels.
        //! @option options [Lang.Number?] :minorColor Color of minor tick marks (RGB/hex).
        //!
        //! @throws Lang.InvalidOptionsException If `:radius` is not numeric or is less than `1`.
        function initialize(
            options as {
                :identifier as Lang.Object,
                :locX as Lang.Numeric?,
                :locY as Lang.Numeric?,
                :visible as Lang.Boolean,
                :radius as Lang.Numeric,
                :majorLength as Lang.Numeric?,
                :majorWidth as Lang.Numeric?,
                :majorColor as Lang.Number?,
                :minorLength as Lang.Numeric?,
                :minorWidth as Lang.Numeric?,
                :minorColor as Lang.Number?,
            }
        ) {
            if (options == null) {
                options = {};
            }
            if (!options.hasKey(:locX)) {
                options[:locX] = 0;
            }
            if (!options.hasKey(:locY)) {
                options[:locY] = 0;
            }
            var rawRadius = options.get(:radius);
            if (!Internal.isNumeric(rawRadius)) {
                throw new Lang.InvalidOptionsException("Radius should be numeric.");
            }
            if (rawRadius.toNumber() < 1) {
                throw new Lang.InvalidOptionsException("Radius should be at least 1.");
            }
            setRadius(rawRadius.toNumber());

            var rawMajorLength = options.get(:majorLength);
            if (rawMajorLength != null) {
                setMajorLength(rawMajorLength);
            }
            var rawMajorWidth = options.get(:majorWidth);
            if (rawMajorWidth != null) {
                setMajorWidth(rawMajorWidth);
            }
            var rawMajorColor = options.get(:majorColor);
            if (rawMajorColor != null) {
                setMajorColor(rawMajorColor);
            }

            var rawMinorLength = options.get(:minorLength);
            if (rawMinorLength != null) {
                setMinorLength(rawMinorLength);
            }
            var rawMinorWidth = options.get(:minorWidth);
            if (rawMinorWidth != null) {
                setMinorWidth(rawMinorWidth);
            }
            var rawMinorColor = options.get(:minorColor);
            if (rawMinorColor != null) {
                setMinorColor(rawMinorColor);
            }

            options[:width] = 2 * getRadius();
            options[:height] = 2 * getRadius();
            Drawable.initialize(options);
        }

        //! Set the radius of the watch face to draw the marks on.
        //!
        //! @param value [Lang.Number] The radius of the watch face in pixels.
        public function setRadius(value as Lang.Number) as Void {
            mRadius = value >= 1 ? value : 1;
        }

        //! Get the radius of the watch face to draw the marks on.
        //!
        //! @return [Lang.Number] The radius of the watch face in pixels.
        public function getRadius() as Lang.Number {
            return mRadius;
        }

        //! Set the length of the major marks (12h, 3h, 6h, 9h).
        //!
        //! @param value [Lang.Number] The length of the major marks in pixels.
        public function setMajorLength(value as Lang.Number) as Void {
            mMajorLength = value >= 1 ? value : 1;
        }

        //! Get the length of the major marks (12h, 3h, 6h, 9h).
        //!
        //! @return [Lang.Number] The length of the major marks in pixels.
        public function getMajorLength() as Lang.Number {
            return mMajorLength;
        }

        //! Set the width of the major marks (12h, 3h, 6h, 9h)
        //!
        //! @param value [Lang.Number] The width of the major marks in pixels.
        public function setMajorWidth(value as Lang.Number) as Void {
            mMajorWidth = value >= 1 ? value : 1;
        }

        //! Get the width of the major marks (12h, 3h, 6h, 9h)
        //!
        //! @return [Lang.Number] The width of the major marks in pixels.
        public function getMajorWidth() as Lang.Number {
            return mMajorWidth;
        }

        //! Set the color of the major marks (12h, 3h, 6h, 9h)
        //!
        //! @param value [Lang.Number] The color of the major marks.
        public function setMajorColor(value as Lang.Number) as Void {
            mMajorColor = value;
        }

        //! Get the color of the major marks (12h, 3h, 6h, 9h)
        //!
        //! @return [Lang.Number] The color of the major marks.
        public function getMajorColor() as Lang.Number {
            return mMajorColor;
        }

        //! Set the length of the minor marks.
        //!
        //! @param value [Lang.Number] The length of the minor marks in pixels.
        public function setMinorLength(value as Lang.Number) as Void {
            mMinorLength = value >= 1 ? value : 1;
        }

        //! Get the length of the minor marks.
        //!
        //! @return [Lang.Number] The length of the minor marks in pixels.
        public function getMinorLength() as Lang.Number {
            return mMinorLength;
        }

        //! Set the width of the minor marks.
        //!
        //! @param value [Lang.Number] The width of the minor marks in pixels.
        public function setMinorWidth(value as Lang.Number) as Void {
            mMinorWidth = value >= 1 ? value : 1;
        }

        //! Get the width of the minor marks.
        //!
        //! @return [Lang.Number] The width of the minor marks in pixels.
        public function getMinorWidth() as Lang.Number {
            return mMinorWidth;
        }

        //! Set the color of the minor marks.
        //!
        //! @param value [Lang.Number] The color of the minor marks.
        public function setMinorColor(value as Lang.Number) as Void {
            mMinorColor = value;
        }

        //! Get the color of the minor marks.
        //!
        //! @return [Lang.Number] The color of the minor marks.
        public function getMinorColor() as Lang.Number {
            return mMinorColor;
        }

        //! Draw an object to the device context (Dc)
        //!
        //! @param dc [Graphics.Dc] Device context to draw on.
        public function draw(dc as Graphics.Dc) as Void {
            for (var index = 0; index < 12; index++) {
                var length = 0;
                if (index % 3 == 0) {
                    // Major mark
                    dc.setPenWidth(getMajorWidth());
                    dc.setColor(getMajorColor(), Graphics.COLOR_TRANSPARENT);
                    length = getMajorLength();
                } else {
                    dc.setPenWidth(getMinorWidth());
                    dc.setColor(getMinorColor(), Graphics.COLOR_TRANSPARENT);
                    length = getMinorLength();
                }
                var r1 = getRadius();
                var r2 = r1 - length;
                var centerX = locX + r1;
                var centerY = locY + r1;

                var angle = (index * Math.PI) / 6;
                var c = Math.cos(angle);
                var s = Math.sin(angle);

                dc.drawLine(centerX + r1 * c, centerY + r1 * s, centerX + r2 * c, centerX + r2 * s);
            }
        }
    }
}
