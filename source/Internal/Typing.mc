import Toybox.Lang;

module ToucanUi {
    module Internal {
        function isNumeric(value as Lang.Object?) as Lang.Boolean {
            return value instanceof Lang.Number
                || value instanceof Lang.Float
                || value instanceof Lang.Long
                || value instanceof Lang.Double;
        }
    }
}
