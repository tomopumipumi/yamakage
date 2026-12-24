import Toybox.Graphics;
import Toybox.Lang;
import Toybox.System;
import Core.ApiSchema;
import Features.SkyPlot.Components.SkyPlotGrid;
import Features.SkyPlot.Components.SunPathChart;
import Hal.DateTime;

(:story)
module SunPathChartStories {
    const RADIUS_RATIO = 0.36f;

    var _animStartMs as Number = 0;

    function getMeta() as Dictionary {
        return {
            :title => "Features/SkyPlot/Components/SunPathChart",
            :beforeRender => new Method(SunPathChartStories, :drawGridBackdrop)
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
                    :capture => { :skip => true },
                    :props => { :activeIndex => 4 }
                },
                {
                    :name => "Midday Peak (Static)",
                    :render => new Method(SunPathChartStories, :renderStatic),
                    :props => {
                        :pulsePhase => 1.5708f,
                        :activeIndex => 4
                    }
                },
                {
                    :name => "Morning Low Sun",
                    :render => new Method(SunPathChartStories, :renderStatic),
                    :props => {
                        :pulsePhase => 0.8f,
                        :activeIndex => 2
                    }
                },
                {
                    :name => "Below Horizon (Path Only)",
                    :render => new Method(SunPathChartStories, :renderStatic),
                    :props => { :activeIndex => 0 }
                },
                {
                    :name => "Empty Paths (No Draw)",
                    :render => new Method(SunPathChartStories, :renderStatic),
                    :props => { :empty => true }
                }
            ] as Array<Dictionary>
        );
    }

    function setupAnimated() as Void {
        _animStartMs = System.getTimer();
    }

    function drawGridBackdrop(dc as Graphics.Dc) as Void {
        var w = dc.getWidth();
        var h = dc.getHeight();
        var minDim = w < h ? w : h;
        var radius = (minDim * RADIUS_RATIO).toFloat();

        SkyPlotGrid.render(dc, w / 2, h / 2, radius, Graphics.FONT_XTINY);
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
        var rawPulse = props.get(:pulsePhase);
        var pulsePhase =
            rawPulse instanceof Lang.Float ? rawPulse as Float : 0.0f;
        drawChart(dc, props, pulsePhase);
    }

    function drawChart(
        dc as Graphics.Dc,
        props as Dictionary,
        pulsePhase as Float
    ) as Void {
        var w = dc.getWidth();
        var h = dc.getHeight();
        var minDim = w < h ? w : h;
        var radius = (minDim * RADIUS_RATIO).toFloat();

        var rawEmpty = props.get(:empty);
        var isEmpty =
            rawEmpty instanceof Lang.Boolean ? rawEmpty as Boolean : false;
        var rawActiveIndex = props.get(:activeIndex);
        var activeIndex =
            rawActiveIndex instanceof Lang.Number
                ? rawActiveIndex as Number
                : 0;

        var paths = isEmpty
            ? ([] as Array<ApiSchema.PathPointTuple>) as ApiSchema.PathArray
            : createMockPaths(activeIndex);

        SunPathChart.render(dc, paths, w / 2, h / 2, radius, pulsePhase);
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
