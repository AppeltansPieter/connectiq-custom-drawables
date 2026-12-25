import Toybox.Graphics;
import Toybox.Lang;
import Toybox.WatchUi;

module ToucanUi {
    //! A ring gauge showing progress toward a target value.
    //!
    //! Example in layout.xml:
    //! ```xml
    //! <drawable id="StepsProgress" class="ToucanUi.RingGauge">
    //!     <param name="locX">80</param>
    //!     <param name="locY">180</param>
    //!     <param name="radius">21</param>
    //!     <param name="arcWidth">3</param>
    //!     <param name="target">50</param>
    //!     <param name="value">16</param>
    //!     <param name="backgroundColor">Graphics.COLOR_DK_GRAY</param>
    //!     <param name="progressColor">0xff0000</param>
    //!     <param name="iconText">"y"</param>
    //!     <param name="iconFont">Rez.Fonts.icons</param>
    //! </drawable>
    //! ```
    //!
    //! @since 0.0.3
    class RingGauge extends WatchUi.Drawable {
        private var mRadius as Lang.Number = 20;
        private var mArcWidth as Lang.Number = 5;
        private var mStartAngle as Lang.Number = 90;
        private var mProgressDirection as Graphics.ArcDirection = Graphics.ARC_CLOCKWISE;
        private var mTrackColor as Lang.Number = Graphics.COLOR_DK_GRAY;
        private var mProgressColor as Lang.Number = Graphics.COLOR_ORANGE;
        private var mValue as Lang.Numeric = 0.0;
        private var mTarget as Lang.Numeric = 0.0;
        private var mShowValue as Lang.Boolean = false;
        private var mTextFont as Graphics.FontType = Graphics.FONT_SYSTEM_SMALL;
        private var mTextColor as Lang.Number?;
        private var mIconText as Lang.String = "";
        private var mIconFont as Graphics.FontType?;
        private var mIconColor as Lang.Number?;

        //! Initializes a ring gauge drawable with optional value and icon rendering.
        //!
        //! @param options Configuration options passed from code or layout XML.
        //! @option options [Lang.Object] :identifier Unique drawable identifier.
        //! @option options [Lang.Numeric] :locX X coordinate of the top-left corner.
        //! @option options [Lang.Numeric] :locY Y coordinate of the top-left corner.
        //! @option options [Lang.Boolean] :visible Whether the drawable is rendered.
        //! @option options [Lang.Numeric] :radius Centerline radius of the progress ring in pixels.
        //! @option options [Lang.Numeric] :arcWidth Stroke thickness of the ring in pixels.
        //! @option options [Lang.Numeric] :startAngle Starting angle in degrees.
        //! @option options [Graphics.ArcDirection] :progressDirection Direction in which the progress arc advances.
        //! @option options [Lang.Number] :trackColor Color of the untracked background ring (RGB/hex).
        //! @option options [Lang.Number] :progressColor Color of the filled progress arc (RGB/hex).
        //! @option options [Lang.Numeric?] :value Current metric value; `null` when no reading is available yet.
        //! @option options [Lang.Numeric] :target Goal value used to compute progress ratio (`value / target`).
        //! @option options [Lang.Boolean] :showValue Whether to draw the numeric `:value` in the center.
        //! @option options [Graphics.FontType or Lang.ResourceId] :textFont Font or font resource ID for the value text.
        //! @option options [Lang.Number] :textColor Color of the centered value text (RGB/hex).
        //! @option options [Lang.String] :iconText Glyph or character string for an icon font in the center.
        //! @option options [Graphics.FontType or Lang.ResourceId] :iconFont Font enum or font resource ID for `:iconText`.
        //! @option options [Lang.Number] :iconColor Color of the centered icon glyph (RGB/hex).
        function initialize(
            options as {
                :identifier as Lang.Object,
                :locX as Lang.Numeric,
                :locY as Lang.Numeric,
                :visible as Lang.Boolean,
                :radius as Lang.Numeric,
                :arcWidth as Lang.Numeric,
                :startAngle as Lang.Numeric,
                :progressDirection as Graphics.ArcDirection,
                :trackColor as Lang.Number,
                :progressColor as Lang.Number,
                :value as Lang.Numeric?,
                :target as Lang.Numeric,
                :showValue as Lang.Boolean,
                :textFont as Graphics.FontType or Lang.ResourceId,
                :textColor as Lang.Number,
                :iconText as Lang.String,
                :iconFont as Graphics.FontType or Lang.ResourceId,
                :iconColor as Lang.Number,
            }
        ) {
            if (options == null) {
                options = {};
            }
            var rawRadius = options.get(:radius);
            if (rawRadius != null) {
                setRadius(rawRadius);
            }
            options[:width] = 2 * getRadius();
            options[:height] = 2 * getRadius();
            var rawArcWidth = options.get(:arcWidth);
            if (rawArcWidth != null) {
                setArcWidth(rawArcWidth);
            }
            var rawStartAngle = options.get(:startAngle);
            if (rawStartAngle != null) {
                setStartAngle(rawStartAngle);
            }
            var rawProgressDirection = options.get(:progressDirection);
            if (rawProgressDirection != null) {
                setProgressDirection(rawProgressDirection);
            }
            var rawTrackColor = options.get(:trackColor);
            if (rawTrackColor != null) {
                setTrackColor(rawTrackColor);
            }
            var rawProgressColor = options.get(:progressColor);
            if (rawProgressColor != null) {
                setProgressColor(rawProgressColor);
            }
            var rawValue = options.get(:value);
            if (rawValue != null) {
                setValue(rawValue);
            }
            var rawTarget = options.get(:target);
            if (rawTarget != null) {
                setTarget(rawTarget);
            }
            var rawShowValue = options.get(:showValue);
            if (rawShowValue != null) {
                setShowValue(rawShowValue);
            }
            var rawTextFont = options.get(:textFont);
            if (rawTextFont != null) {
                if (rawTextFont instanceof ResourceId) {
                    setTextFont(WatchUi.loadResource(rawTextFont) as FontResource);
                } else {
                    setTextFont(rawTextFont);
                }
            }
            setTextColor(options.get(:textColor));

            var rawIconText = options.get(:iconText);
            if (rawIconText != null) {
                setIconText(rawIconText);
            }
            var rawIconFont = options.get(:iconFont);
            if (rawIconFont != null) {
                if (rawIconFont instanceof ResourceId) {
                    setIconFont(WatchUi.loadResource(rawIconFont) as FontResource);
                } else {
                    setIconFont(rawIconFont);
                }
            }
            setIconColor(options.get(:iconColor));
            Drawable.initialize(options);
        }

        //! Set the radius of the ring.
        //!
        //! @param value [Lang.Numeric] The radius to set.
        public function setRadius(value as Lang.Numeric) as Void {
            mRadius = value >= 1 ? value.toNumber() : 1;
        }

        //! Get the radius of the ring.
        //!
        //! @return [Lang.Number] The radius of the ring.
        public function getRadius() as Lang.Number {
            return mRadius;
        }

        //! Set the arc width.
        //!
        //! @param value [Lang.Number] The arc width to set.
        public function setArcWidth(value as Lang.Numeric) as Void {
            mArcWidth = value >= 1 ? value.toNumber() : 1;
        }

        //! Get the arc width.
        //!
        //! @return [Lang.Number] The arc width of the ring.
        public function getArcWidth() as Lang.Number {
            return mArcWidth;
        }

        //! Set the start angle of the progress arc by degrees.
        //!
        //! @param value [Lang.Numeric] The start angle by degrees.
        public function setStartAngle(value as Lang.Numeric) as Void {
            mStartAngle = Internal.clampNumber(value.toNumber(), 0, 360);
        }

        //! Get the start angle of the progress arc by degrees.
        //!
        //! @return [Lang.Number] The start angle by degrees.
        public function getStartAngle() as Lang.Number {
            return mStartAngle;
        }

        //! Set the progress direction (ARC_COUNTER_CLOCKWISE or ARC_CLOCKWISE)
        //!
        //! @param value [Graphics.ArcDirection] The progress direction.
        public function setProgressDirection(value as Graphics.ArcDirection) as Void {
            mProgressDirection = value;
        }

        //! Get the progress direction (ARC_COUNTER_CLOCKWISE or ARC_CLOCKWISE)
        //!
        //! @return [Graphics.ArcDirection] The progress direction.
        public function getProgressDirection() as Graphics.ArcDirection {
            return mProgressDirection;
        }

        //! Set the track color.
        //!
        //! @param value [Lang.Number] The track color to set.
        public function setTrackColor(value as Lang.Number) as Void {
            mTrackColor = value;
        }

        //! Get the track color.
        //!
        //! @return [Lang.Number] The track color.
        public function getTrackColor() as Lang.Number {
            return mTrackColor;
        }

        //! Set the progress color.
        //!
        //! @param value [Lang.Number] Progress color to set.
        public function setProgressColor(value as Lang.Number) as Void {
            mProgressColor = value;
        }

        //! Get the progress color.
        //!
        //! @return [Lang.Number] Progress color.
        public function getProgressColor() as Lang.Number {
            return mProgressColor;
        }

        //! Set the value.
        //!
        //! @param value [Lang.Numeric] The current value.
        public function setValue(value as Lang.Numeric) as Void {
            mValue = value >= 0 ? value : 0;
        }

        //! Get the value.
        //!
        //! @return [Lang.Numeric] The current value.
        public function getValue() as Lang.Numeric {
            return mValue;
        }

        //! Set the target value.
        //!
        //! @param value [Lang.Numeric] The target value.
        public function setTarget(value as Lang.Numeric) as Void {
            mTarget = value >= 0d ? value : 0d;
        }

        //! Get the target value.
        //!
        //! @return [Lang.Numeric] The target value.
        public function getTarget() as Lang.Numeric {
            return mTarget;
        }

        //! Set whether the value should be shown.
        //!
        //! @param value [Lang.Boolean] Indicate whether the value should be shown.
        public function setShowValue(value as Lang.Boolean) as Void {
            mShowValue = value;
        }

        //! Get whether the value is shown.
        //!
        //! @return [Lang.Boolean] Visibility of the value.
        public function getShowValue() as Lang.Boolean {
            return mShowValue;
        }

        //! Set the text font.
        //!
        //! @param value [Graphics.FontType] The font used for displaying the value.
        public function setTextFont(value as Graphics.FontType) as Void {
            mTextFont = value;
        }

        //! Get the text font.
        //!
        //! @return [Graphics.FontType] The font used for displaying the value.
        public function getTextFont() as Graphics.FontType {
            return mTextFont;
        }

        //! Set the text color.
        //!
        //! @param value [Lang.Number] The text color.
        public function setTextColor(value as Lang.Number) as Void {
            mTextColor = value;
        }

        //! Get the text color.
        //!
        //! @return [Lang.Number] The text color.
        public function getTextColor() as Lang.Number? {
            return mTextColor;
        }

        //! Set the icon text.
        //!
        //! @param value [Lang.String] The icon text to set.
        public function setIconText(value as Lang.String) as Void {
            mIconText = value;
        }

        //! Get the icon text.
        //!
        //! @return [Lang.String] The icon text.
        public function getIconText() as Lang.String {
            return mIconText;
        }

        //! Set the icon font.
        //!
        //! @param value [Graphics.FontType] The icon font to set.
        public function setIconFont(value as Graphics.FontType) as Void {
            mIconFont = value;
        }

        //! Get the icon font.
        //!
        //! @return [Graphics.FontType] The icon font.
        public function getIconFont() as Graphics.FontType {
            return mIconFont;
        }

        //! Set the icon color.
        //!
        //! @param value [Lang.Number] The icon color to set.
        public function setIconColor(value as Lang.Number) as Void {
            mIconColor = value;
        }

        //! Get the icon color.
        //!
        //! @return [Lang.Number] The icon color.
        public function getIconColor() as Lang.Number {
            return mIconColor;
        }

        //! Whether the icon should be drawn.
        //!
        //! @return [Lang.Boolean] Whether the icon should be drawn
        public function getShowIcon() as Lang.Boolean {
            return mIconFont != null && mIconText.length() != 0;
        }

        //! Draw an object to the device context (Dc)
        //!
        //! @param dc [Graphics.Dc] Device context to draw on.
        public function draw(dc as Graphics.Dc) {
            dc.setPenWidth(getArcWidth());
            var r = getRadius();
            var x1 = locX + r;
            var y1 = locY + r;

            // Draw background arc
            dc.setColor(getTrackColor(), Graphics.COLOR_TRANSPARENT);
            dc.drawCircle(x1, y1, r);

            // Draw progress arc
            dc.setColor(getProgressColor(), Graphics.COLOR_TRANSPARENT);
            var progressFraction = Internal.clampNumber(getValue().toFloat() / getTarget().toFloat(), 0d, 1d);
            var startAngle = getStartAngle();
            var endAngle = (startAngle
                + (getProgressDirection() == Graphics.ARC_CLOCKWISE ? -1 : 1)
                * progressFraction
                * 360d).toNumber();

            if (progressFraction >= 1 || startAngle != endAngle) {
                dc.drawArc(x1, y1, r, getProgressDirection(), startAngle, endAngle);
            }
            if (getShowValue() && getShowIcon()) {
                if (getTextColor() != null) {
                    dc.setColor(getTextColor(), Graphics.COLOR_TRANSPARENT);
                }
                var offset = 0.5 * dc.getTextDimensions("9", getTextFont())[1];

                var maxTextWidth = (r - getArcWidth() / 2) * 1.2;
                Internal.drawFittedValue(dc, x1, y1 + offset, maxTextWidth, getValue(), getTextFont());

                if (getIconColor() != null) {
                    dc.setColor(getIconColor(), Graphics.COLOR_TRANSPARENT);
                } else {
                    dc.setColor(getProgressColor(), Graphics.COLOR_TRANSPARENT);
                }

                dc.drawText(
                    x1,
                    y1 - offset,
                    getIconFont(),
                    getIconText(),
                    Graphics.TEXT_JUSTIFY_CENTER | Graphics.TEXT_JUSTIFY_VCENTER
                );
            } else if (getShowValue()) {
                if (getTextColor() != null) {
                    dc.setColor(getTextColor(), Graphics.COLOR_TRANSPARENT);
                }

                // Available width inside the ring
                var maxTextWidth = (r - getArcWidth() / 2) * 1.8;

                dc.fillCircle(x1, y1, 1); // TODO: remove helper
                Internal.drawFittedValue(dc, x1, y1, maxTextWidth, getValue(), getTextFont());
            } else if (getShowIcon()) {
                if (getIconColor() != null) {
                    dc.setColor(getIconColor(), Graphics.COLOR_TRANSPARENT);
                }
                dc.drawText(
                    x1,
                    y1,
                    getIconFont(),
                    getIconText(),
                    Graphics.TEXT_JUSTIFY_CENTER | Graphics.TEXT_JUSTIFY_VCENTER
                );
            }
        }
    }
}
