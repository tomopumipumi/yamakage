import Toybox.Graphics;
import Toybox.Lang;
import Toybox.System;
import Core.ApiSchema;
import Features.Panorama.Components.PanoramaGrid;
import Features.Panorama.Components.PanoramaSunPath;
import Hal.DateTime;

(:story)
module PanoramaSunPathStories {
    var _animStartMs as Number = 0;

    function getMeta() as Dictionary {
        return {
            :title => "Features/Panorama/Components/PanoramaSunPath",
            :beforeRender => new Method(
                PanoramaSunPathStories,
                :drawGridBackdrop
            )
        };
    }

    function getStories() as Array<Dictionary> {
        return (
            [
                {
                    :name => "Midday Peak - Animated Pulse",
                    :setup => new Method(
                        PanoramaSunPathStories,
                        :setupAnimated
                    ),
                    :render => new Method(
                        PanoramaSunPathStories,
                        :renderAnimated
                    ),
                    :animate => 80,
                    :capture => { :skip => true },
                    :props => { :activeIndex => 4 }
                },
                {
                    :name => "Midday Peak (Static)",
                    :render => new Method(
                        PanoramaSunPathStories,
                        :renderStatic
                    ),
                    :props => {
                        :pulsePhase => 0.45f,
                        :activeIndex => 4
                    }
                },
                {
                    :name => "Morning Low Sun (Heading 145°)",
                    :render => new Method(
                        PanoramaSunPathStories,
                        :renderStatic
                    ),
                    :props => {
                        :heading => 145.0f,
                        :pulsePhase => 0.3f,
                        :activeIndex => 2
                    }
                },
                {
                    :name => "Below Horizon (Night / Path Only)",
                    :render => new Method(
                        PanoramaSunPathStories,
                        :renderStatic
                    ),
                    :props => { :activeIndex => 0 }
                }
            ] as Array<Dictionary>
        );
    }

    function setupAnimated() as Void {
        _animStartMs = System.getTimer();
    }

    function drawGridBackdrop(dc as Graphics.Dc) as Void {
        PanoramaGrid.render(dc, dc.getWidth(), dc.getHeight());
    }

    function renderAnimated(dc as Graphics.Dc, props as Dictionary) as Void {
        var elapsed = System.getTimer() - _animStartMs;
        if (elapsed < 0) {
            elapsed = 0;
        }
        var pulsePhase = (elapsed % 2000).toFloat() / 2000.0f;
        drawSunPath(dc, props, pulsePhase);
    }

    function renderStatic(dc as Graphics.Dc, props as Dictionary) as Void {
        var rawPulse = props.get(:pulsePhase);
        var pulsePhase =
            rawPulse instanceof Lang.Float ? rawPulse as Float : 0.0f;
        drawSunPath(dc, props, pulsePhase);
    }

    function drawSunPath(
        dc as Graphics.Dc,
        props as Dictionary,
        pulsePhase as Float
    ) as Void {
        var w = dc.getWidth();
        var h = dc.getHeight();
        var rawHeading = props.get(:heading);
        var heading =
            rawHeading instanceof Lang.Float ? rawHeading as Float : 180.0f;
        var activeIndex = props[:activeIndex] as Number;

        var paths = createMockPaths(activeIndex);
        PanoramaSunPath.render(dc, paths, heading, w, h, pulsePhase);
    }

    function createMockPaths(activeIndex as Number) as ApiSchema.PathArray {
        var rawNow = DateTime.createTargetUnixTime();
        var now = rawNow instanceof Long ? rawNow.toNumber() : rawNow as Number;

        var azimuths =
            [
                110.0f, 125.0f, 145.0f, 162.0f, 180.0f, 198.0f, 215.0f, 235.0f,
                250.0f
            ] as Array<Float>;
        var altitudes =
            [-6.0f, 8.0f, 26.0f, 44.0f, 56.0f, 44.0f, 26.0f, 8.0f, -6.0f] as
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
