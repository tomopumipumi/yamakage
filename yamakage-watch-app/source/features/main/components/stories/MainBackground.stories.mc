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
                    )
                },
                {
                    :name => "Night Sky (Dark Blue)",
                    :beforeRender => new Method(
                        MainBackgroundStories,
                        :drawNightSky
                    ),
                    :render => new Method(
                        MainBackgroundStories,
                        :renderBackground
                    )
                },
                {
                    :name => "With Height Ratio Guides",
                    :beforeRender => new Method(
                        MainBackgroundStories,
                        :drawHeightGuides
                    ),
                    :render => new Method(
                        MainBackgroundStories,
                        :renderBackground
                    )
                }
            ] as Array<Dictionary>
        );
    }

    function renderBackground(dc as Graphics.Dc) as Void {
        MainBackground.render(dc, dc.getWidth(), dc.getHeight());
    }

    function drawNightSky(dc as Graphics.Dc) as Void {
        dc.setColor(0x0b1528, 0x0b1528);
        dc.clear();
    }

    function drawHeightGuides(dc as Graphics.Dc) as Void {
        var w = dc.getWidth();
        var h = dc.getHeight();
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
