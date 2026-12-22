import Toybox.Graphics;
import Toybox.Lang;
import Toybox.System;
import Core.ApiSchema;
import Features.SkyPlot.Components.MoonPathChart;
import Features.SkyPlot.Components.SkyPlotGrid;
import Hal.DateTime;

(:story)
module MoonPathChartStories {
    var _animStartMs as Number = 0;

    function getMeta() as Dictionary {
        return {
            :title => "Features/SkyPlot/Components/MoonPathChart"
        };
    }

    function getStories() as Array<Dictionary> {
        return (
            [
                {
                    :name => "Full Moon - Animated Pulse",
                    :setup => new Method(MoonPathChartStories, :setupAnimated),
                    :render => new Method(
                        MoonPathChartStories,
                        :renderAnimated
                    ),
                    :animate => 80,
                    :props => {
                        :fraction => 1.0f,
                        :phase => 0.5f,
                        :activeIndex => 4,
                        :empty => false
                    }
                },
                {
                    :name => "Full Moon - Peak (Static)",
                    :render => new Method(MoonPathChartStories, :renderStatic),
                    :props => {
                        :fraction => 1.0f,
                        :phase => 0.5f,
                        :pulsePhase => 1.5708f,
                        :activeIndex => 4,
                        :empty => false
                    }
                },
                {
                    :name => "Crescent Moon (25%)",
                    :render => new Method(MoonPathChartStories, :renderStatic),
                    :props => {
                        :fraction => 0.25f,
                        :phase => 0.2f,
                        :pulsePhase => 0.8f,
                        :activeIndex => 2,
                        :empty => false
                    }
                },
                {
                    :name => "Empty Paths (No Draw)",
                    :render => new Method(MoonPathChartStories, :renderStatic),
                    :props => {
                        :fraction => 1.0f,
                        :phase => 0.5f,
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

        MoonPathChart.render(
            dc,
            paths,
            cx,
            cy,
            radius,
            props[:fraction] as Float,
            props[:phase] as Float,
            pulsePhase
        );
    }

    function createMockPaths(activeIndex as Number) as ApiSchema.PathArray {
        var rawNow = DateTime.createTargetUnixTime();
        var now = rawNow instanceof Long ? rawNow.toNumber() : rawNow as Number;

        var azimuths =
            [
                80.0f, 100.0f, 125.0f, 152.0f, 180.0f, 208.0f, 235.0f, 260.0f,
                280.0f
            ] as Array<Float>;
        var altitudes =
            [-6.0f, 6.0f, 24.0f, 40.0f, 48.0f, 40.0f, 24.0f, 6.0f, -6.0f] as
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
