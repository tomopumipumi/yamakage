import Toybox.Graphics;
import Toybox.Lang;
import Features.Details.Components.DetailsSeparators;

(:story)
module DetailsSeparatorsStories {
    function getMeta() as Dictionary {
        return {
            :title => "Features/Details/Components/DetailsSeparators"
        };
    }

    function getStories() as Array<Dictionary> {
        return (
            [
                {
                    :name => "3 Rows (Sun Mode)",
                    :render => new Method(
                        DetailsSeparatorsStories,
                        :renderSeparators
                    ),
                    :props => {
                        :rows => 3,
                        :showGuides => false
                    }
                },
                {
                    :name => "4 Rows (Moon Mode)",
                    :render => new Method(
                        DetailsSeparatorsStories,
                        :renderSeparators
                    ),
                    :props => {
                        :rows => 4,
                        :showGuides => false
                    }
                },
                {
                    :name => "4 Rows (With Row Center Guides)",
                    :render => new Method(
                        DetailsSeparatorsStories,
                        :renderSeparators
                    ),
                    :props => {
                        :rows => 4,
                        :showGuides => true
                    }
                }
            ] as Array<Dictionary>
        );
    }

    function renderSeparators(dc as Graphics.Dc, props as Dictionary) as Void {
        var w = dc.getWidth();
        var h = dc.getHeight();
        var rows = props[:rows] as Number;
        var showGuides = props[:showGuides] as Boolean;

        DetailsSeparators.render(dc, w, h, rows);

        if (showGuides) {
            drawRowGuides(dc, w, h, rows);
        }
    }

    function drawRowGuides(
        dc as Graphics.Dc,
        w as Number,
        h as Number,
        rows as Number
    ) as Void {
        var ratios =
            rows == 4
                ? [0.2f, 0.4f, 0.6f, 0.8f] as Array<Float>
                : [0.25f, 0.5f, 0.75f] as Array<Float>;

        dc.setColor(0x38bdf8, Graphics.COLOR_TRANSPARENT);
        for (var i = 0; i < ratios.size(); i++) {
            var y = (h * ratios[i]).toNumber();
            dc.drawLine((w * 0.1).toNumber(), y, (w * 0.9).toNumber(), y);
            dc.drawText(
                (w * 0.5).toNumber(),
                y - 2,
                Graphics.FONT_XTINY,
                "Row " + (i + 1).toString(),
                Graphics.TEXT_JUSTIFY_CENTER
            );
        }
    }
}
