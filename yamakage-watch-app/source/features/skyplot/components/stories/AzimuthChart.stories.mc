import Toybox.Graphics;
import Toybox.Lang;
import Toybox.Math;
import Core.ApiSchema;
import Features.SkyPlot.Components.AzimuthChart;
import Features.SkyPlot.Components.SkyPlotGrid;

(:story)
module AzimuthChartStories {
    const RADIUS_RATIO = 0.36f;
    const STEP_DEG = 10;

    function getMeta() as Dictionary {
        return {
            :title => "Features/SkyPlot/Components/AzimuthChart",
            :beforeRender => new Method(AzimuthChartStories, :drawGridBackdrop)
        };
    }

    function getStories() as Array<Dictionary> {
        return (
            [
                {
                    :name => "Typical Mountain Horizon",
                    :render => new Method(AzimuthChartStories, :renderChart),
                    :props => :typical
                },
                {
                    :name => "Deep Valley (High Elevation Mask)",
                    :render => new Method(AzimuthChartStories, :renderChart),
                    :props => :valley
                },
                {
                    :name => "Open Summit (Low Horizon)",
                    :render => new Method(AzimuthChartStories, :renderChart),
                    :props => :summit
                },
                {
                    :name => "Chart Only (No Grid)",
                    :beforeRender => null,
                    :render => new Method(AzimuthChartStories, :renderChart),
                    :props => :typical
                },
                {
                    :name => "Empty Profiles (No Draw)",
                    :render => new Method(AzimuthChartStories, :renderChart),
                    :props => :empty
                }
            ] as Array<Dictionary>
        );
    }

    function drawGridBackdrop(dc as Graphics.Dc) as Void {
        var w = dc.getWidth();
        var h = dc.getHeight();
        var minDim = w < h ? w : h;
        var radius = (minDim * RADIUS_RATIO).toFloat();

        SkyPlotGrid.render(dc, w / 2, h / 2, radius, Graphics.FONT_XTINY);
    }

    function renderChart(dc as Graphics.Dc, preset as Symbol) as Void {
        var w = dc.getWidth();
        var h = dc.getHeight();
        var minDim = w < h ? w : h;
        var radius = (minDim * RADIUS_RATIO).toFloat();

        var profiles = createProfiles(preset, STEP_DEG);
        AzimuthChart.render(dc, profiles, STEP_DEG, w / 2, h / 2, radius);
    }

    function createProfiles(
        preset as Symbol,
        stepDeg as Number
    ) as ApiSchema.AzimuthProfilesArray {
        var list = [] as Array<Array<Number or Float> >;
        if (preset == :empty) {
            return list as ApiSchema.AzimuthProfilesArray;
        }

        var count = 360 / stepDeg;
        for (var i = 0; i < count; i++) {
            var rad = (i * stepDeg * Math.PI) / 180.0;
            var el = 15.0f;

            if (preset == :typical) {
                el =
                    18.0f +
                    (Math.sin(rad * 2.0) * 10.0).toFloat() +
                    (Math.cos(rad * 3.0) * 6.0).toFloat();
            } else if (preset == :valley) {
                el = 42.0f + (Math.sin(rad * 2.0) * 14.0).toFloat();
            } else if (preset == :summit) {
                el = 5.0f + (Math.cos(rad * 4.0) * 3.0).toFloat();
            }

            if (el < 0.0f) {
                el = 0.0f;
            }
            list.add([el, 10000.0f] as Array<Number or Float>);
        }

        return list as ApiSchema.AzimuthProfilesArray;
    }
}
