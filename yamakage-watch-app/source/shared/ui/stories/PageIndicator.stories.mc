import Toybox.Graphics;
import Toybox.Lang;
import Shared.Core.Page;
import Shared.Ui.PageIndicator;

(:story)
module PageIndicatorStories {
    function getMeta() as Dictionary {
        return {
            :title => "Shared/Ui/PageIndicator"
        };
    }

    function getStories() as Array<Dictionary> {
        return (
            [
                {
                    :name => "Main (Page 0)",
                    :render => new Method(
                        PageIndicatorStories,
                        :renderIndicator
                    ),
                    :props => Page.MAIN
                },
                {
                    :name => "Panorama (Page 1)",
                    :render => new Method(
                        PageIndicatorStories,
                        :renderIndicator
                    ),
                    :props => Page.PANORAMA
                },
                {
                    :name => "SkyPlot (Page 2)",
                    :render => new Method(
                        PageIndicatorStories,
                        :renderIndicator
                    ),
                    :props => Page.SKYPLOT
                },
                {
                    :name => "Radar (Page 3)",
                    :render => new Method(
                        PageIndicatorStories,
                        :renderIndicator
                    ),
                    :props => Page.RADAR
                },
                {
                    :name => "Details (Page 4)",
                    :beforeRender => new Method(
                        PageIndicatorStories,
                        :drawBezelGuide
                    ),
                    :render => new Method(
                        PageIndicatorStories,
                        :renderIndicator
                    ),
                    :props => Page.DETAILS
                }
            ] as Array<Dictionary>
        );
    }

    function drawBezelGuide(dc as Graphics.Dc) as Void {
        var w = dc.getWidth();
        var h = dc.getHeight();
        var minDim = w < h ? w : h;
        dc.setColor(0x30363d, Graphics.COLOR_TRANSPARENT);
        dc.drawCircle(w / 2, h / 2, minDim / 2 - 2);
    }

    function renderIndicator(dc as Graphics.Dc, currentPage as Number) as Void {
        PageIndicator.render(
            dc,
            Shared.Core.TOTAL_PAGES,
            currentPage,
            dc.getWidth(),
            dc.getHeight()
        );
    }
}
