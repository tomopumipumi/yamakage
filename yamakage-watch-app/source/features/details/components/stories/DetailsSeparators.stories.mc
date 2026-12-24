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
                    :props => 3
                },
                {
                    :name => "4 Rows (Moon Mode)",
                    :render => new Method(
                        DetailsSeparatorsStories,
                        :renderSeparators
                    ),
                    :props => 4
                },
                {
                    :name => "4 Rows (With Row Center Guides)",
                    :render => new Method(
                        DetailsSeparatorsStories,
                        :renderSeparators
                    ),
                    :beforeRender => new Method(
                        DetailsSeparatorsStories,
                        :drawFourRowGuides
                    ),
                    :props => 4
                }
            ] as Array<Dictionary>
        );
    }

    function renderSeparators(dc as Graphics.Dc, rows as Number) as Void {
        DetailsSeparators.render(dc, dc.getWidth(), dc.getHeight(), rows);
    }

    function drawFourRowGuides(dc as Graphics.Dc) as Void {
        var w = dc.getWidth();
        var h = dc.getHeight();
        var ratios = [0.2f, 0.4f, 0.6f, 0.8f] as Array<Float>;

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
