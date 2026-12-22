import Toybox.Graphics;
import Toybox.Lang;
import Toybox.System;
import Core.ApiSchema;
import Features.SkyPlot.Components.SkyPlotGrid;
import Features.SkyPlot.Components.SunPathChart;
import Hal.DateTime;

(:story)
module SunPathChartStories {
    var _animStartMs as Number = 0;

    function getMeta() as Dictionary {
        return {
            :title => "Features/SkyPlot/Components/SunPathChart"
        };
    }

    function getStories() as Array<Dictionary> {
        return (
            [
                {
                    :name => "Midday Peak - Animated Pulse",
                    :setup => new Method(SunPathChartStories, :setupAnimated),
                    :render => new Method(SunPathChartStories, :renderAnimated),
                    :animate => 80,
                    :props => {
                        :activeIndex => 4,
                        :empty => false
                    }
                },
                {
                    :name => "Midday Peak (Static)",
                    :render => new Method(SunPathChartStories, :renderStatic),
                    :props => {
                        :pulsePhase => 1.5708f,
                        :activeIndex => 4,
                        :empty => false
                    }
                },
                {
                    :name => "Morning Low Sun",
                    :render => new Method(SunPathChartStories, :renderStatic),
                    :props => {
                        :pulsePhase => 0.8f,
                        :activeIndex => 2,
                        :empty => false
                    }
                },
                {
                    :name => "Below Horizon (Path Only)",
                    :render => new Method(SunPathChartStories, :renderStatic),
                    :props => {
                        :pulsePhase => 0.0f,
                        :activeIndex => 0,
                        :empty => false
                    }
                },
                {
                    :name => "Empty Paths (No Draw)",
                    :render => new Method(SunPathChartStories, :renderStatic),
                    :props => {
                        :pulsePhase => 0.0f,
                        :activeIndex => 0,
                        :empty => true
                    }
                }
            ] as Array<Dictionary>
        );
    }

    function setupAnimated() as Void {
        _animStartMs = System.getTimer();
    }

    function renderAnimated(dc as Graphics.Dc, props as Dictionary) as Void {
        var elapsed = System.getTimer() - _animStartMs;
        if (elapsed < 0) {
            elapsed = 0;
        }
        var pulsePhase = (elapsed.toFloat() / 1000.0f) * 3.5f;
        drawChart(dc, props, pulsePhase);
    }

    function renderStatic(dc as Graphics.Dc, props as Dictionary) as Void {
        drawChart(dc, props, props[:pulsePhase] as Float);
    }

    function drawChart(
        dc as Graphics.Dc,
        props as Dictionary,
        pulsePhase as Float
    ) as Void {
        var w = dc.getWidth();
        var h = dc.getHeight();
        var cx = w / 2;
        var cy = h / 2;
        var minDim = w < h ? w : h;
        var radius = (minDim * 0.36f).toFloat();

        SkyPlotGrid.render(dc, cx, cy, radius, Graphics.FONT_XTINY);

        var paths = (props[:empty] as Boolean)
            ? ([] as Array<ApiSchema.PathPointTuple>) as ApiSchema.PathArray
            : createMockPaths(props[:activeIndex] as Number);

        SunPathChart.render(dc, paths, cx, cy, radius, pulsePhase);
    }

    function createMockPaths(activeIndex as Number) as ApiSchema.PathArray {
        var rawNow = DateTime.createTargetUnixTime();
        var now = rawNow instanceof Long ? rawNow.toNumber() : rawNow as Number;

        var azimuths =
            [
                75.0f, 90.0f, 120.0f, 150.0f, 180.0f, 210.0f, 240.0f, 270.0f,
                285.0f
            ] as Array<Float>;
        var altitudes =
            [-5.0f, 4.0f, 26.0f, 46.0f, 56.0f, 46.0f, 26.0f, 4.0f, -5.0f] as
            Array<Float>;

        var list = [] as Array<ApiSchema.PathPointTuple>;
        for (var i = 0; i < azimuths.size(); i++) {
            var offsetSec = (i - activeIndex) * 3600;
            list.add(
                buildPathPoint(now + offsetSec, azimuths[i], altitudes[i])
            );
        }
        return list as ApiSchema.PathArray;
    }

    function buildPathPoint(
        timeVal as Number,
        azimuth as Float,
        altitude as Float
    ) as ApiSchema.PathPointTuple {
        var maxIdx = ApiSchema.PathIndex.TIME;
        if (ApiSchema.PathIndex.AZIMUTH > maxIdx) {
            maxIdx = ApiSchema.PathIndex.AZIMUTH;
        }
        if (ApiSchema.PathIndex.ALTITUDE > maxIdx) {
            maxIdx = ApiSchema.PathIndex.ALTITUDE;
        }

        var tuple = new [maxIdx + 1];
        tuple[ApiSchema.PathIndex.TIME] = timeVal;
        tuple[ApiSchema.PathIndex.AZIMUTH] = azimuth;
        tuple[ApiSchema.PathIndex.ALTITUDE] = altitude;
        return tuple as ApiSchema.PathPointTuple;
    }
}
