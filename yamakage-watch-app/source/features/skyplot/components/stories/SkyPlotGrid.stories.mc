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
                    :render => new Method(
                        SkyPlotGridStories,
                        :renderDefaultGrid
                    )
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
                    :props => { :radiusRatio => 0.28f }
                }
            ] as Array<Dictionary>
        );
    }

    function renderDefaultGrid(dc as Graphics.Dc) as Void {
        renderGrid(dc, ({}) as Dictionary);
    }

    function renderGrid(dc as Graphics.Dc, props as Dictionary) as Void {
        var w = dc.getWidth();
        var h = dc.getHeight();
        var minDim = w < h ? w : h;
        var rawRatio = props.get(:radiusRatio);
        var radiusRatio =
            rawRatio instanceof Lang.Float ? rawRatio as Float : 0.36f;
        var font = props.hasKey(:font)
            ? props.get(:font) as Graphics.FontType
            : Graphics.FONT_XTINY;

        SkyPlotGrid.render(
            dc,
            w / 2,
            h / 2,
            (minDim * radiusRatio).toFloat(),
            font
        );
    }
}
