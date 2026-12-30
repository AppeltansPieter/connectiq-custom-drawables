import Toybox.Graphics;
import Toybox.Lang;
import Toybox.WatchUi;
module ToucanUi {
    class AbsoluteTemperatureColorPicker {
        public function pickColor(temperature as Lang.Float) as Lang.Number {
            return Graphics.COLOR_WHITE;
        }
    }

    class ConstantTemperatureColorPicker extends AbsoluteTemperatureColorPicker {
        private var mColor;
        function initialize(color as Lang.Number) {
            setColor(color);
            AbsoluteTemperatureColorPicker.initialize();
        }

        function setColor(color as Lang.Number) {
            mColor = color;
        }

        function pickColor(temperature as Lang.Float) as Lang.Number {
            return mColor;
        }
    }

    class RelativeTemperatureColorPicker {
        public function pickColor(fraction as Lang.Float) as Lang.Number {
            return Graphics.COLOR_WHITE;
        }
    }

    class ScaledTemperatureColorPicker extends RelativeTemperatureColorPicker {
        private var mMinColor as Lang.Number = Graphics.COLOR_BLUE;
        private var mMaxColor as Lang.Number = Graphics.COLOR_RED;

        function initialize(
            options as {
                :minColor as Lang.Number?,
                :maxColor as Lang.Number?,
            }
        ) {
            var rawMinColor = options.get(:minColor);
            if (rawMinColor != null) {
                mMinColor = rawMinColor;
            }
            var rawMaxColor = options.get(:maxColor);
            if (rawMaxColor != null) {
                mMaxColor = rawMaxColor;
            }
            RelativeTemperatureColorPicker.initialize();
        }

        public function pickColor(fraction as Lang.Float) as Lang.Number {
            return ((1f - fraction) * mMinColor + fraction * mMaxColor).toNumber();
        }
    }

    class TemperatureGauge extends WatchUi.Drawable {
        private var mStrokeWidth as Lang.Number = 2;
        private var mTemperature as Lang.Float = 20.0;
        private var mMinTemperature as Lang.Float = -40.0;
        private var mMaxTemperature as Lang.Float = 50.0;
        private var mColorPicker as AbsoluteTemperatureColorPicker or RelativeTemperatureColorPicker;

        function initialize(
            options as {
                :identifier as Lang.Object,
                :locX as Lang.Numeric,
                :locY as Lang.Numeric,
                :width as Lang.Numeric,
                :height as Lang.Numeric?,
                :visible as Lang.Boolean,
                :strokeWidth as Lang.Numeric?,
                :temperature as Lang.Numeric?,
                :minTemperature as Lang.Numeric?,
                :maxTemperature as Lang.Numeric?,
            }?
        ) {
            if (options == null) {
                options = {};
            }
            var rawWidth = options.get(:width);
            if (rawWidth == null) {
                throw new Lang.InvalidOptionsException("Required argument width is missing.");
            }

            if (options.get(:height) == null) {
                options[:height] = 2 * rawWidth;
            }

            var rawStrokeWidth = options.get(:strokeWidth);
            if (rawStrokeWidth != null) {
                setStrokeWidth(rawStrokeWidth.toNumber());
            }

            var rawTemperature = options.get(:temperature);
            if (rawTemperature != null) {
                setValue(rawTemperature.toFloat());
            }

            var rawMinTemperature = options.get(:minTemperature);
            if (rawMinTemperature != null) {
                setMinTemperature(rawMinTemperature);
            }

            var rawMaxTemperature = options.get(:maxTemperature);
            if (rawMaxTemperature != null) {
                setMaxTemperature(rawMaxTemperature);
            }

            mColorPicker = new ConstantTemperatureColorPicker(Graphics.COLOR_BLUE);
            WatchUi.Drawable.initialize(options);
        }

        //! Set the stroke width of the contour.
        //!
        //! @param value [Lang.Number] The stroke width of the contour.
        public function setStrokeWidth(value as Lang.Number) as Void {
            mStrokeWidth = value >= 1 ? value : 1;
        }

        //! Set the stroke width of the contour.
        //!
        //! @return [Lang.Number] The stroke width of the contour.
        public function getStrokeWidth() as Lang.Number {
            return mStrokeWidth;
        }

        //! Set the current temperature.
        //!
        //! @param value [Lang.Float] The current temperature.
        public function setValue(value as Lang.Float) as Void {
            mTemperature = value;
        }

        //! Get the current temperature.
        //!
        //! @return [Lang.Float] The current temperature.
        public function getValue() as Lang.Float {
            return mTemperature;
        }

        //! Set the minimum temperature.
        //!
        //! @param value [Lang.Float] The minimum temperature.
        //! @throws [Lang.InvalidValueException] If the provided value is larger than or equal to the maximum temperature.
        public function setMinTemperature(value as Lang.Float) as Void {
            if (value >= getMaxTemperature()) {
                throw new Lang.InvalidValueException(
                    "Maximum temperature should be larger than minimum temperature."
                );
            }
            mMinTemperature = value;
        }

        //! Get the minimum temperature.
        //!
        //! @return [Lang.Float] The minimum temperature.
        public function getMinTemperature() as Lang.Float {
            return mMinTemperature;
        }

        //! Set the maximum temperature.
        //!
        //! @param value [Lang.Float] The maximum temperature.
        //! @throws [Lang.InvalidValueException] If the provided value is smaller than or equal to the minimum temperature.
        public function setMaxTemperature(value as Lang.Float) as Void {
            if (value <= getMinTemperature()) {
                throw new Lang.InvalidValueException(
                    "Maximum temperature should be larger than minimum temperature."
                );
            }
            mMaxTemperature = value;
        }

        //! Get the maximum temperature.
        //!
        //! @return [Lang.Float] The maximum temperature.
        public function getMaxTemperature() as Lang.Float {
            return mMaxTemperature;
        }

        //! Draw the temperature gauge to the device context (Dc).
        //!
        //! @param dc [Graphics.Dc] Device context to draw on.
        public function draw(dc as Graphics.Dc) as Void {
            var halfStrokeWidth = Math.floor(getStrokeWidth() / 2f).toNumber();

            var bulbRadius = Math.ceil(width / 2f).toNumber() - halfStrokeWidth - 1;
            var bulbCx = locX + bulbRadius + halfStrokeWidth;
            var bulbCy = locY + height - bulbRadius - halfStrokeWidth - 1;
            dc.setColor(Graphics.COLOR_WHITE, Graphics.COLOR_TRANSPARENT);
            dc.setPenWidth(getStrokeWidth());
            dc.drawArc(bulbCx, bulbCy, bulbRadius, Graphics.ARC_CLOCKWISE, 60, 120);
            var tubeRadius = Math.ceil(0.5f * bulbRadius).toNumber();
            tubeRadius = tubeRadius % 2 == 0 ? tubeRadius - 1 : tubeRadius;
            var tubeX1 = bulbCx - tubeRadius;
            var tubeX2 = bulbCx + tubeRadius + halfStrokeWidth;
            var tubeY1 = bulbCy - Math.ceil(0.866025f * bulbRadius).toNumber();
            var tubeY2 = locY + tubeRadius + halfStrokeWidth;
            var tubeHeight = tubeY1 - tubeY2;
            dc.drawLine(tubeX1, tubeY1, tubeX1, tubeY2);
            dc.drawLine(tubeX2, tubeY1, tubeX2, tubeY2);
            dc.drawArc(bulbCx, tubeY2, tubeRadius, Graphics.ARC_CLOCKWISE, 180, 0);

            var temperature = getValue();
            var fillPercentage = Internal.clampNumber(
                (temperature - getMinTemperature()) / (getMaxTemperature() - getMinTemperature()),
                0.0f,
                1.0f
            );
            var fillColor = Graphics.COLOR_WHITE;
            if (mColorPicker instanceof AbsoluteTemperatureColorPicker) {
                fillColor = mColorPicker.pickColor(temperature);
            } else {
                fillColor = mColorPicker.pickColor(fillPercentage);
            }

            var fillXOffset = Math.floor(0.3 * (tubeX2 - tubeX1)).toNumber();
            var fillWidth = tubeX2 - fillXOffset - (tubeX1 + fillXOffset);
            var fillY = tubeY2 + Math.round((1f - fillPercentage) * tubeHeight).toNumber();
            var fillHeight = bulbCy - 0.2 * bulbRadius - fillY;

            dc.setColor(fillColor, Graphics.COLOR_TRANSPARENT);
            dc.fillCircle(bulbCx, bulbCy, bulbRadius - fillXOffset);
            dc.fillRectangle(tubeX1 + fillXOffset, fillY, fillWidth, fillHeight);

            dc.setPenWidth(1);
        }
    }
}
