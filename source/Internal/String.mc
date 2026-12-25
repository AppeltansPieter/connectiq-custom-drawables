import Toybox.Graphics;
import Toybox.Lang;

module ToucanUi {
    module Internal {
        function drawFittedValue(
            dc as Graphics.Dc,
            x as Lang.Numeric,
            y as Lang.Numeric,
            maxWidth as Lang.Numeric,
            value as Lang.Numeric,
            font as Graphics.FontType
        ) {
            // Generate alternative fonts
            var fonts = [font];
            if (font instanceof Lang.Number) {
                for (var nextFont = font - 1; nextFont >= Graphics.FONT_SYSTEM_XTINY; nextFont--) {
                    fonts.add(nextFont);
                }
            } else {
                fonts.addAll([
                    Graphics.FONT_SYSTEM_SMALL,
                    Graphics.FONT_SYSTEM_TINY,
                    Graphics.FONT_SYSTEM_XTINY,
                ]);
            }

            // Generate alternative representations
            var formats = [];

            if (value instanceof Lang.Float || value instanceof Lang.Double) {
                formats.add(value.format("%.2f"));
                formats.add(value.format("%.1f"));
            }
            formats.add(value.format("%d"));

            if (value >= 1000) {
                formats.add((value / 1000.0).format("%.1f") + "k");
                formats.add((value / 1000).format("%d") + "k");
            }

            if (value >= 1000000) {
                formats.add((value / 1000000.0).format("%.1f") + "M");
                formats.add((value / 1000000).format("%d") + "M");
            }

            // Try each representation, in order
            var selectedText = formats[formats.size() - 1];
            var selectedFont = fonts[0];
            var found = false;
            var fontIndex = 0;

            while (!found && fontIndex < fonts.size()) {
                selectedFont = fonts[fontIndex];
                for (var i = 0; i < formats.size(); i++) {
                    if (dc.getTextWidthInPixels(formats[i], selectedFont) <= maxWidth) {
                        selectedText = formats[i];
                        found = true;
                        break;
                    }
                }
                fontIndex++;
            }

            // Draw centered text
            dc.drawText(
                x,
                y,
                selectedFont,
                selectedText,
                Graphics.TEXT_JUSTIFY_CENTER | Graphics.TEXT_JUSTIFY_VCENTER
            );
        }
    }
}
