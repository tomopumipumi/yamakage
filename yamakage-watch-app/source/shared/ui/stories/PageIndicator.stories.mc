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
                    :props => {
                        :currentPage => Page.MAIN,
                        :showGuide => false
                    }
                },
                {
                    :name => "Panorama (Page 1)",
                    :render => new Method(
                        PageIndicatorStories,
                        :renderIndicator
                    ),
                    :props => {
                        :currentPage => Page.PANORAMA,
                        :showGuide => false
                    }
                },
                {
                    :name => "SkyPlot (Page 2)",
                    :render => new Method(
                        PageIndicatorStories,
                        :renderIndicator
                    ),
                    :props => {
                        :currentPage => Page.SKYPLOT,
                        :showGuide => false
                    }
                },
                {
                    :name => "Radar (Page 3)",
                    :render => new Method(
                        PageIndicatorStories,
                        :renderIndicator
                    ),
                    :props => {
                        :currentPage => Page.RADAR,
                        :showGuide => false
                    }
                },
                {
                    :name => "Details (Page 4)",
                    :render => new Method(
                        PageIndicatorStories,
                        :renderIndicator
                    ),
                    :props => {
                        :currentPage => Page.DETAILS,
                        :showGuide => true
                    }
                }
            ] as Array<Dictionary>
        );
    }

    function renderIndicator(dc as Graphics.Dc, props as Dictionary) as Void {
        var w = dc.getWidth();
        var h = dc.getHeight();
        var currentPage = props[:currentPage] as Number;

        PageIndicator.render(dc, Shared.Core.TOTAL_PAGES, currentPage, w, h);

        if (props[:showGuide] as Boolean) {
            var minDim = w < h ? w : h;
            dc.setColor(0x30363d, Graphics.COLOR_TRANSPARENT);
            dc.drawCircle(w / 2, h / 2, minDim / 2 - 2);
        }
    }
}
