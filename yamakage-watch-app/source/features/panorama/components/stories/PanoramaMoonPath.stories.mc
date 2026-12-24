import Toybox.Graphics;
import Toybox.Lang;
import Toybox.System;
import Core.ApiSchema;
import Features.Panorama.Components.PanoramaGrid;
import Features.Panorama.Components.PanoramaMoonPath;
import Hal.DateTime;

(:story)
module PanoramaMoonPathStories {
    var _animStartMs as Number = 0;

    function getMeta() as Dictionary {
        return {
            :title => "Features/Panorama/Components/PanoramaMoonPath",
            :beforeRender => new Method(
                PanoramaMoonPathStories,
                :drawGridBackdrop
            )
        };
    }

    function getStories() as Array<Dictionary> {
        return (
            [
                {
                    :name => "Full Moon - Animated Pulse",
                    :setup => new Method(
                        PanoramaMoonPathStories,
                        :setupAnimated
                    ),
                    :render => new Method(
                        PanoramaMoonPathStories,
                        :renderAnimated
                    ),
                    :animate => 80,
                    :capture => { :skip => true },
                    :props => {
                        :fraction => 1.0f,
                        :phase => 0.5f,
                        :activeIndex => 4
                    }
                },
                {
                    :name => "Full Moon - Peak (Static)",
                    :render => new Method(
                        PanoramaMoonPathStories,
                        :renderStatic
                    ),
                    :props => {
                        :fraction => 1.0f,
                        :phase => 0.5f,
                        :pulsePhase => 0.45f,
                        :activeIndex => 4
                    }
                },
                {
                    :name => "Crescent Moon (25%)",
                    :render => new Method(
                        PanoramaMoonPathStories,
                        :renderStatic
                    ),
                    :props => {
                        :fraction => 0.25f,
                        :phase => 0.2f,
                        :pulsePhase => 0.3f,
                        :activeIndex => 3
                    }
                },
                {
                    :name => "Below Horizon (No Current Icon)",
                    :render => new Method(
                        PanoramaMoonPathStories,
                        :renderStatic
                    ),
                    :props => {
                        :fraction => 0.8f,
                        :phase => 0.4f,
                        :activeIndex => 0
                    }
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
        drawMoonPath(dc, props, pulsePhase);
    }

    function renderStatic(dc as Graphics.Dc, props as Dictionary) as Void {
        var rawPulse = props.get(:pulsePhase);
        var pulsePhase =
            rawPulse instanceof Lang.Float ? rawPulse as Float : 0.0f;
        drawMoonPath(dc, props, pulsePhase);
    }

    function drawMoonPath(
        dc as Graphics.Dc,
        props as Dictionary,
        pulsePhase as Float
    ) as Void {
        var w = dc.getWidth();
        var h = dc.getHeight();
        var rawHeading = props.get(:heading);
        var heading =
            rawHeading instanceof Lang.Float ? rawHeading as Float : 180.0f;
        var fraction = props[:fraction] as Float;
        var phase = props[:phase] as Float;
        var activeIndex = props[:activeIndex] as Number;

        var paths = createMockPaths(activeIndex);
        PanoramaMoonPath.render(
            dc,
            paths,
            heading,
            w,
            h,
            fraction,
            phase,
            pulsePhase
        );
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
            [-6.0f, 6.0f, 22.0f, 38.0f, 48.0f, 38.0f, 22.0f, 6.0f, -6.0f] as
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
