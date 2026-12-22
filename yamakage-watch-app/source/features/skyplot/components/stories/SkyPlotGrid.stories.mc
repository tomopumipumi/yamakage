import Toybox.Graphics;
import Toybox.Lang;
import Features.SkyPlot.Components.SkyPlotGrid;

(:story)
module SkyPlotGridStories {
    function getMeta() as Dictionary {
        return {
            :title => "Features/SkyPlot/Components/SkyPlotGrid"
        };
    }

    function getStories() as Array<Dictionary> {
        return (
            [
                {
                    :name => "Default (FONT_XTINY)",
                    :render => new Method(SkyPlotGridStories, :renderGrid),
                    :props => {
                        :radiusRatio => 0.36f,
                        :font => Graphics.FONT_XTINY
                    }
                },
                {
                    :name => "Larger Labels (FONT_SMALL)",
                    :render => new Method(SkyPlotGridStories, :renderGrid),
                    :props => {
                        :radiusRatio => 0.34f,
                        :font => Graphics.FONT_SMALL
                    }
                },
                {
                    :name => "Compact Radius (0.28)",
                    :render => new Method(SkyPlotGridStories, :renderGrid),
                    :props => {
                        :radiusRatio => 0.28f,
                        :font => Graphics.FONT_XTINY
                    }
                }
            ] as Array<Dictionary>
        );
    }

    function renderGrid(dc as Graphics.Dc, props as Dictionary) as Void {
        var w = dc.getWidth();
        var h = dc.getHeight();
        var minDim = w < h ? w : h;
        var radius = (minDim * (props[:radiusRatio] as Float)).toFloat();
        var font = props[:font] as Graphics.FontType;

        SkyPlotGrid.render(dc, w / 2, h / 2, radius, font);
    }
}
