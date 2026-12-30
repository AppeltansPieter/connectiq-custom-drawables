import Toybox.Graphics;
import Toybox.Lang;
import Toybox.WatchUi;

module ToucanUi {
    enum Hemisphere {
        NORTHERN_HEMISPHERE,
        SOUTHERN_HEMISPHERE,
    }

    //! Moon phases
    //!
    //! @since 0.0.5
    class MoonPhase extends WatchUi.Drawable {
        private var mRadius as Lang.Number = 20;
        private var mHemisphere as Hemisphere = NORTHERN_HEMISPHERE;
        private var mPhase as Lang.Float = 0.0;
        private var mLitColor as Lang.Number = Graphics.COLOR_WHITE;
        private var mDarkColor as Lang.Number = Graphics.COLOR_BLACK;
        private var mContourColor as Lang.Number = Graphics.COLOR_LT_GRAY;

        //! Initializes a moon phase drawable with configurable hemisphere, illumination phase, and colors.
        //!
        //! @param options Configuration options passed from code or layout XML.
        //! @option options [Lang.Object] :identifier Unique drawable identifier.
        //! @option options [Lang.Boolean] :visible Whether the drawable is rendered.
        //! @option options [Lang.Numeric] :locX X coordinate of the top-left corner in pixels.
        //! @option options [Lang.Numeric] :locY Y coordinate of the top-left corner in pixels.
        //! @option options [Lang.Numeric] :radius Radius of the moon in pixels.
        //! @option options [Hemisphere] :hemisphere Observer hemisphere controlling illumination orientation.
        //! @option options [Lang.Numeric] :phase Normalized lunar phase in `[0.0, 1.0]` (`0f` = new moon, `0.25f` = first quarter, `0.5f` = full moon, `0.75f` = last quarter, `1f` = new moon).
        //! @option options [Lang.Number] :litColor Color of the illuminated portion of the moon (RGB/hex).
        //! @option options [Lang.Number] :darkColor Color of the shadowed portion of the moon (RGB/hex).
        //! @option options [Lang.Number] :contourColor Color of the moon's outer border
        function initialize(
            options as {
                :identifier as Lang.Object,
                :visible as Lang.Boolean,
                :locX as Lang.Numeric,
                :locY as Lang.Numeric,
                :radius as Lang.Numeric,
                :hemisphere as Hemisphere,
                :phase as Lang.Numeric,
                :litColor as Lang.Number,
                :darkColor as Lang.Number,
                :contourColor as Lang.Number,
            }
        ) {
            if (options == null) {
                options = {};
            }

            var rawRadius = options.get(:radius);
            if (rawRadius != null) {
                setRadius(rawRadius);
            }

            var rawHemisphere = options.get(:hemisphere);
            if (rawHemisphere != null) {
                setHemisphere(rawHemisphere);
            }

            var rawPhase = options.get(:phase);
            if (rawPhase != null) {
                setPhase(rawPhase);
            }

            var rawLitColor = options.get(:litColor);
            if (rawLitColor != null) {
                setLitColor(rawLitColor);
            }

            var rawDarkColor = options.get(:darkColor);
            if (rawDarkColor != null) {
                setDarkColor(rawDarkColor);
            }

            var rawContourColor = options.get(:contourColor);
            if (rawContourColor != null) {
                setContourColor(rawContourColor);
            }

            options[:width] = 2 * getRadius();
            options[:height] = 2 * getRadius();

            Drawable.initialize(options);
        }

        //! Set the radius of the moon phase drawable.
        //!
        //! @param value [Lang.Number] The radius of the moon phase drawable.
        public function setRadius(value as Lang.Number) as Void {
            mRadius = value >= 1 ? value.toNumber() : 1;
        }

        //! Get the radius of the moon phase drawable.
        //!
        //! @return [Lang.Number] The radius of the moon phase drawable.
        public function getRadius() as Lang.Number {
            return mRadius;
        }

        //! Set the hemisphere.
        //!
        //! @param value [Hemisphere] The hemisphere.
        public function setHemisphere(value as Hemisphere) as Void {
            mHemisphere = value;
        }

        //! Get the hemisphere.
        //!
        //! @return [Hemisphere] The hemisphere.
        public function getHemisphere() as Hemisphere {
            return mHemisphere;
        }

        //! Set the phase (with 0f = new moon, 0.25f = first quarter, 0.5f = full moon, 0.75f = last quarter, 1f = new moon).
        //!
        //! @param value [Lang.Float] The lunar phase (between 0..1).
        public function setPhase(value as Lang.Float) as Void {
            mPhase = Internal.clampNumber(value, 0f, 1f);
        }

        //! Get the phase (with 0f = new moon, 0.25f = first quarter, 0.5f = full moon, 0.75f = last quarter, 1f = new moon).
        //!
        //! @return [Lang.Float] The lunar phase (between 0..1).
        public function getPhase() as Lang.Float {
            return mPhase;
        }

        //! Set the color of the illuminated part of the moon.
        //!
        //! @param value [Lang.Number] The color of the illuminated part of the moon.
        public function setLitColor(value as Lang.Number) as Void {
            mLitColor = value;
        }

        //! Get the color of the illuminated part of the moon.
        //!
        //! @return [Lang.Number] The color of the illuminated part of the moon.
        public function getLitColor() as Lang.Number {
            return mLitColor;
        }

        //! Set the color of the shadowed part of the moon.
        //!
        //! @param value [Lang.Number] The color of the shadowed part of the moon.
        public function setDarkColor(value as Lang.Number) as Void {
            mDarkColor = value;
        }

        //! Get the color of the shadowed part of the moon.
        //!
        //! @return [Lang.Number] The color of the shadowed part of the moon.
        public function getDarkColor() as Lang.Number {
            return mDarkColor;
        }

        //! Set the color of the outline of the moon.
        //!
        //! @param value [Lang.Number] The color of the outline of the moon.
        public function setContourColor(value as Lang.Number) as Void {
            mContourColor = value;
        }

        //! Get the color of the outline of the moon.
        //!
        //! @return [Lang.Number] The color of the outline of the moon.
        public function getContourColor() as Lang.Number {
            return mContourColor;
        }

        //! Draw the moon phase drawable to the device context (Dc).
        //!
        //! @param dc [Graphics.Dc] Device context to draw on.
        public function draw(dc as Graphics.Dc) as Void {
            var r = getRadius();
            var cx = locX + r;
            var cy = locY + r;
            var phase = getHemisphere() == NORTHERN_HEMISPHERE ? getPhase() : 1 - getPhase(); // Southern hemisphere phase opposite of northern.
            var side = phase < 0.5 ? Graphics.ARC_CLOCKWISE : Graphics.ARC_COUNTER_CLOCKWISE;

            // 1. Fill background circle
            dc.setColor(getDarkColor(), Graphics.COLOR_TRANSPARENT);
            dc.fillCircle(cx, cy, r);

            // 2. Outer circle (outline)
            dc.setPenWidth(1);
            dc.setColor(getContourColor(), Graphics.COLOR_TRANSPARENT);
            dc.drawCircle(cx, cy, r + 1);

            dc.setColor(getLitColor(), Graphics.COLOR_TRANSPARENT);

            // 3. Draw half circle
            dc.setPenWidth(r);
            dc.drawArc(cx, cy, r / 2, side, 90, 270);

            // 4. Terminator ellipse
            var p = (Math.cos(phase * Math.PI * 2) * r).abs();                       // terminator width
            var col = phase < 0.25 || phase > 0.75 ? getDarkColor() : getLitColor(); // terminator removes/adds
            dc.setColor(col, Graphics.COLOR_TRANSPARENT);
            dc.fillEllipse(cx, cy, p.toNumber(), r);
        }
    }
}
