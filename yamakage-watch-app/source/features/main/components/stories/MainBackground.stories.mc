import Toybox.Graphics;
import Toybox.Lang;
import Features.Main.Components.MainBackground;

(:story)
module MainBackgroundStories {
    function getMeta() as Dictionary {
        return {
            :title => "Features/Main/Components/MainBackground"
        };
    }

    function getStories() as Array<Dictionary> {
        return (
            [
                {
                    :name => "Default (Black Sky)",
                    :render => new Method(
                        MainBackgroundStories,
                        :renderBackground
                    ),
                    :props => {
                        :skyColor => Graphics.COLOR_BLACK,
                        :showGuides => false
                    }
                },
                {
                    :name => "Night Sky (Dark Blue)",
                    :render => new Method(
                        MainBackgroundStories,
                        :renderBackground
                    ),
                    :props => {
                        :skyColor => 0x0b1528,
                        :showGuides => false
                    }
                },
                {
                    :name => "With Height Ratio Guides",
                    :render => new Method(
                        MainBackgroundStories,
                        :renderBackground
                    ),
                    :props => {
                        :skyColor => Graphics.COLOR_BLACK,
                        :showGuides => true
                    }
                }
            ] as Array<Dictionary>
        );
    }

    function renderBackground(dc as Graphics.Dc, props as Dictionary) as Void {
        var w = dc.getWidth();
        var h = dc.getHeight();
        var skyColor = props[:skyColor] as Graphics.ColorType;
        var showGuides = props[:showGuides] as Boolean;

        if (skyColor != Graphics.COLOR_BLACK) {
            dc.setColor(skyColor, skyColor);
            dc.clear();
        }

        MainBackground.render(dc, w, h);

        if (showGuides) {
            drawHeightGuides(dc, w, h);
        }
    }

    function drawHeightGuides(
        dc as Graphics.Dc,
        w as Number,
        h as Number
    ) as Void {
        var ratios = [0.45f, 0.6f, 0.75f] as Array<Float>;
        var labels = ["45%", "60%", "75%"] as Array<String>;

        for (var i = 0; i < ratios.size(); i++) {
            var y = (h * ratios[i]).toNumber();
            dc.setColor(0x38bdf8, Graphics.COLOR_TRANSPARENT);
            dc.drawLine(0, y, w, y);
            dc.drawText(
                w / 2,
                y - 2,
                Graphics.FONT_XTINY,
                labels[i],
                Graphics.TEXT_JUSTIFY_CENTER
            );
        }
    }
}
