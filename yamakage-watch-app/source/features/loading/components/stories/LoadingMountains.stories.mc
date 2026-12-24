import Toybox.Graphics;
import Toybox.Lang;
import Features.Loading.Components.LoadingMountains;

(:story)
module LoadingMountainsStories {
    function getMeta() as Dictionary {
        return {
            :title => "Features/Loading/Components/LoadingMountains"
        };
    }

    function getStories() as Array<Dictionary> {
        return (
            [
                {
                    :name => "Default (Black Sky)",
                    :render => new Method(
                        LoadingMountainsStories,
                        :renderMountains
                    )
                },
                {
                    :name => "Night Sky (Dark Blue)",
                    :beforeRender => new Method(
                        LoadingMountainsStories,
                        :drawNightSky
                    ),
                    :render => new Method(
                        LoadingMountainsStories,
                        :renderMountains
                    )
                },
                {
                    :name => "With Height Ratio Guides",
                    :beforeRender => new Method(
                        LoadingMountainsStories,
                        :drawHeightGuides
                    ),
                    :render => new Method(
                        LoadingMountainsStories,
                        :renderMountains
                    )
                }
            ] as Array<Dictionary>
        );
    }

    function renderMountains(dc as Graphics.Dc) as Void {
        LoadingMountains.render(dc, dc.getWidth(), dc.getHeight());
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
