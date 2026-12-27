import Toybox.Lang;
import Toybox.Math;

module ToucanUi {
    module Internal {
        function clampNumber(
            value as Lang.Numeric,
            minVal as Lang.Numeric,
            maxVal as Lang.Numeric
        ) as Lang.Numeric {
            if (value < minVal) {
                return minVal;
            }
            if (value > maxVal) {
                return maxVal;
            }
            return value;
        }

        function max(a as Lang.Numeric, b as Lang.Numeric) as Lang.Numeric {
            if (Toybox.Math has :max) {
                return Math.max(a, b);
            }
            return a > b ? a : b;
        }
    }
}
