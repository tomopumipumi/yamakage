import Toybox.Graphics;
import Toybox.Lang;
import Toybox.Math;
import Toybox.System;
import Core.ApiSchema;
import Features.Radar;
import Features.Radar.RadarLogic;
import Hal.DateTime;
import Shared.Core.Enums.TargetMode;

(:story)
module RadarRenderStories {
    var _animStartMs as Number = 0;

    function getMeta() as Dictionary {
        return {
            :title => "Features/Radar/RadarRender"
        };
    }

    function getStories() as Array<Dictionary> {
        return (
            [
                {
                    :name => "Sun - Animated Sonar (Heading 45°)",
                    :setup => new Method(RadarRenderStories, :setupAnimated),
                    :render => new Method(RadarRenderStories, :renderAnimated),
                    :animate => 80,
                    :props => {
                        :hasData => true,
                        :mode => TargetMode.SUN,
                        :heading => 45.0f,
                        :targetAzimuth => 145.0f
                    }
                },
                {
                    :name => "Moon - Animated Sonar (Heading 210°)",
                    :setup => new Method(RadarRenderStories, :setupAnimated),
                    :render => new Method(RadarRenderStories, :renderAnimated),
                    :animate => 80,
                    :props => {
                        :hasData => true,
                        :mode => TargetMode.MOON,
                        :heading => 210.0f,
                        :targetAzimuth => 235.0f,
                        :fraction => 0.85f,
                        :phase => 0.42f
                    }
                },
                {
                    :name => "Sun - Static (Heading 135°)",
                    :render => new Method(RadarRenderStories, :renderStatic),
                    :props => {
                        :hasData => true,
                        :mode => TargetMode.SUN,
                        :heading => 135.0f,
                        :targetAzimuth => 180.0f,
                        :sweepAngle => 1.8f
                    }
                },
                {
                    :name => "Moon - Full Moon (No Heading)",
                    :render => new Method(RadarRenderStories, :renderStatic),
                    :props => {
                        :hasData => true,
                        :mode => TargetMode.MOON,
                        :heading => null,
                        :targetAzimuth => 120.0f,
                        :fraction => 1.0f,
                        :phase => 0.5f,
                        :sweepAngle => 2.6f
                    }
                },
                {
                    :name => "No Data (Empty)",
                    :render => new Method(RadarRenderStories, :renderStatic),
                    :props => {
                        :hasData => false,
                        :mode => TargetMode.SUN,
                        :sweepAngle => 0.0f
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
        var progress = (elapsed % 3000).toFloat() / 3000.0f;
        var sweepAngle = (progress * Math.PI * 2.0).toFloat();

        var renderProps = buildRadarProps(dc, props, sweepAngle);
        RadarRender.render(dc, renderProps);
    }

    function renderStatic(dc as Graphics.Dc, props as Dictionary) as Void {
        var renderProps = buildRadarProps(
            dc,
            props,
            props[:sweepAngle] as Float
        );
        RadarRender.render(dc, renderProps);
    }

    function buildRadarProps(
        dc as Graphics.Dc,
        props as Dictionary,
        sweepAngle as Float
    ) as Array {
        var w = dc.getWidth();
        var h = dc.getHeight();
        var minDim = w < h ? w : h;
        var hasData = props[:hasData] as Boolean;

        var indices =
            [
                RadarProps.W,
                RadarProps.H,
                RadarProps.HAS_DATA,
                RadarProps.CX,
                RadarProps.CY,
                RadarProps.RADIUS,
                RadarProps.N_FONT,
                RadarProps.MODE,
                RadarProps.STEP_DEG,
                RadarProps.PROFILES,
                RadarProps.PATHS,
                RadarProps.SWEEP_ANGLE,
                RadarProps.HEADING,
                RadarProps.FRACTION,
                RadarProps.PHASE
            ] as Array<Number>;

        var maxIdx = 0;
        for (var i = 0; i < indices.size(); i++) {
            if (indices[i] > maxIdx) {
                maxIdx = indices[i];
            }
        }

        var arr = new [maxIdx + 1];
        arr[RadarProps.W] = w;
        arr[RadarProps.H] = h;
        arr[RadarProps.HAS_DATA] = hasData;

        if (hasData) {
            var mode = props[:mode] as Number;
            var stepDeg = 10;
            arr[RadarProps.CX] = w / 2;
            arr[RadarProps.CY] = h / 2;
            arr[RadarProps.RADIUS] = (minDim * 0.36f).toFloat();
            arr[RadarProps.N_FONT] = Graphics.FONT_XTINY;
            arr[RadarProps.MODE] = mode;
            arr[RadarProps.STEP_DEG] = stepDeg;
            arr[RadarProps.PROFILES] = createMockProfiles(stepDeg);
            arr[RadarProps.PATHS] = createMockPaths(
                props[:targetAzimuth] as Float,
                35.0f
            );
            arr[RadarProps.SWEEP_ANGLE] = sweepAngle;
            arr[RadarProps.HEADING] = props[:heading] as Float?;

            if (mode == TargetMode.MOON) {
                arr[RadarProps.FRACTION] = props[:fraction] as Float;
                arr[RadarProps.PHASE] = props[:phase] as Float;
            }
        }

        return arr;
    }

    function createMockProfiles(
        stepDeg as Number
    ) as ApiSchema.AzimuthProfilesArray {
        var count = 360 / stepDeg;
        var maxDist = RadarLogic.MAX_DISTANCE_M.toFloat();
        var list = [] as Array<Array<Number or Float> >;

        for (var i = 0; i < count; i++) {
            var rad = (i * stepDeg * Math.PI) / 180.0;
            var ratio =
                0.55f +
                (Math.sin(rad * 2.0) * 0.22).toFloat() +
                (Math.cos(rad * 3.0) * 0.14).toFloat();
            list.add([0.0f, maxDist * ratio] as Array<Number or Float>);
        }

        return list as ApiSchema.AzimuthProfilesArray;
    }

    function createMockPaths(
        azimuth as Float,
        altitude as Float
    ) as ApiSchema.PathArray {
        var rawNow = DateTime.createTargetUnixTime();
        var now = rawNow instanceof Long ? rawNow.toNumber() : rawNow as Number;

        var maxIdx = ApiSchema.PathIndex.TIME;
        if (ApiSchema.PathIndex.AZIMUTH > maxIdx) {
            maxIdx = ApiSchema.PathIndex.AZIMUTH;
        }
        if (ApiSchema.PathIndex.ALTITUDE > maxIdx) {
            maxIdx = ApiSchema.PathIndex.ALTITUDE;
        }

        var tuple = new [maxIdx + 1];
        tuple[ApiSchema.PathIndex.TIME] = now;
        tuple[ApiSchema.PathIndex.AZIMUTH] = azimuth;
        tuple[ApiSchema.PathIndex.ALTITUDE] = altitude;

        var list =
            [tuple as ApiSchema.PathPointTuple] as
            Array<ApiSchema.PathPointTuple>;
        return list as ApiSchema.PathArray;
    }
}
