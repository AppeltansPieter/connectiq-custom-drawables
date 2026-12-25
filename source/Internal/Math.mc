import Toybox.Lang;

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
    }
}
