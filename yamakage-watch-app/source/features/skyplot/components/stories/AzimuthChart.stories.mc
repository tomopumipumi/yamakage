import Toybox.Graphics;
import Toybox.Lang;
import Toybox.Math;
import Core.ApiSchema;
import Features.SkyPlot.Components.AzimuthChart;
import Features.SkyPlot.Components.SkyPlotGrid;

(:story)
module AzimuthChartStories {
    function getMeta() as Dictionary {
        return {
            :title => "Features/SkyPlot/Components/AzimuthChart"
        };
    }

    function getStories() as Array<Dictionary> {
        return (
            [
                {
                    :name => "Typical Mountain Horizon",
                    :render => new Method(AzimuthChartStories, :renderChart),
                    :props => {
                        :preset => :typical,
                        :showGrid => true
                    }
                },
                {
                    :name => "Deep Valley (High Elevation Mask)",
                    :render => new Method(AzimuthChartStories, :renderChart),
                    :props => {
                        :preset => :valley,
                        :showGrid => true
                    }
                },
                {
                    :name => "Open Summit (Low Horizon)",
                    :render => new Method(AzimuthChartStories, :renderChart),
                    :props => {
                        :preset => :summit,
                        :showGrid => true
                    }
                },
                {
                    :name => "Chart Only (No Grid)",
                    :render => new Method(AzimuthChartStories, :renderChart),
                    :props => {
                        :preset => :typical,
                        :showGrid => false
                    }
                },
                {
                    :name => "Empty Profiles (No Draw)",
                    :render => new Method(AzimuthChartStories, :renderChart),
                    :props => {
                        :preset => :empty,
                        :showGrid => true
                    }
                }
            ] as Array<Dictionary>
        );
    }

    function renderChart(dc as Graphics.Dc, props as Dictionary) as Void {
        var w = dc.getWidth();
        var h = dc.getHeight();
        var cx = w / 2;
        var cy = h / 2;
        var minDim = w < h ? w : h;
        var radius = (minDim * 0.36f).toFloat();
        var stepDeg = 10;

        if (props[:showGrid] as Boolean) {
            SkyPlotGrid.render(dc, cx, cy, radius, Graphics.FONT_XTINY);
        }

        var profiles = createProfiles(props[:preset] as Symbol, stepDeg);
        AzimuthChart.render(dc, profiles, stepDeg, cx, cy, radius);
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
