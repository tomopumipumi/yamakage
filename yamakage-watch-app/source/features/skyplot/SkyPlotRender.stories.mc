import Toybox.Graphics;
import Toybox.Lang;
import Toybox.Math;
import Toybox.System;
import Core.ApiSchema;
import Features.SkyPlot;
import Hal.DateTime;
import Shared.Core.Enums.TargetMode;

(:story)
module SkyPlotRenderStories {
    var _animStartMs as Number = 0;
    var _cloudBuffer as Array<Number or Float>?;
    var _starBuffer as Array<Number or Float>?;

    function getMeta() as Dictionary {
        return {
            :title => "Features/SkyPlot/SkyPlotRender"
        };
    }

    function getStories() as Array<Dictionary> {
        return (
            [
                {
                    :name => "Sun - Animated Pulse (Heading 135°)",
                    :setup => new Method(SkyPlotRenderStories, :setupAnimated),
                    :render => new Method(
                        SkyPlotRenderStories,
                        :renderAnimated
                    ),
                    :teardown => new Method(
                        SkyPlotRenderStories,
                        :teardownAnimated
                    ),
                    :animate => 80,
                    :props => {
                        :hasData => true,
                        :mode => TargetMode.SUN,
                        :heading => 135.0f
                    }
                },
                {
                    :name => "Moon - Animated Pulse (Heading 220°)",
                    :setup => new Method(SkyPlotRenderStories, :setupAnimated),
                    :render => new Method(
                        SkyPlotRenderStories,
                        :renderAnimated
                    ),
                    :teardown => new Method(
                        SkyPlotRenderStories,
                        :teardownAnimated
                    ),
                    :animate => 80,
                    :props => {
                        :hasData => true,
                        :mode => TargetMode.MOON,
                        :heading => 220.0f,
                        :fraction => 0.85f,
                        :phase => 0.42f
                    }
                },
                {
                    :name => "Sun - Static (Heading 180°)",
                    :render => new Method(SkyPlotRenderStories, :renderStatic),
                    :props => {
                        :hasData => true,
                        :mode => TargetMode.SUN,
                        :heading => 180.0f,
                        :pulsePhase => 1.5708f
                    }
                },
                {
                    :name => "Moon - Full Moon (No Heading)",
                    :render => new Method(SkyPlotRenderStories, :renderStatic),
                    :props => {
                        :hasData => true,
                        :mode => TargetMode.MOON,
                        :heading => null,
                        :fraction => 1.0f,
                        :phase => 0.5f,
                        :pulsePhase => 1.5708f
                    }
                },
                {
                    :name => "No Data (Background Only)",
                    :render => new Method(SkyPlotRenderStories, :renderStatic),
                    :props => {
                        :hasData => false,
                        :mode => TargetMode.SUN,
                        :pulsePhase => 0.0f
                    }
                }
            ] as Array<Dictionary>
        );
    }

    function setupAnimated() as Void {
        _animStartMs = System.getTimer();
        _cloudBuffer = null;
        _starBuffer = null;
    }

    function teardownAnimated() as Void {
        _cloudBuffer = null;
        _starBuffer = null;
    }

    function renderAnimated(dc as Graphics.Dc, props as Dictionary) as Void {
        var w = dc.getWidth();
        var h = dc.getHeight();
        if (_cloudBuffer == null) {
            _cloudBuffer = createMockCloudBuffer(w, h);
        }
        if (_starBuffer == null) {
            _starBuffer = createMockStarBuffer(w, h);
        }

        var elapsed = System.getTimer() - _animStartMs;
        if (elapsed < 0) {
            elapsed = 0;
        }
        var pulsePhase = (elapsed.toFloat() / 1000.0f) * 3.5f;

        var renderProps = buildSkyPlotProps(
            dc,
            props,
            pulsePhase,
            _cloudBuffer,
            _starBuffer
        );
        SkyPlotRender.render(dc, renderProps);
    }

    function renderStatic(dc as Graphics.Dc, props as Dictionary) as Void {
        var w = dc.getWidth();
        var h = dc.getHeight();
        var renderProps = buildSkyPlotProps(
            dc,
            props,
            props[:pulsePhase] as Float,
            createMockCloudBuffer(w, h),
            createMockStarBuffer(w, h)
        );
        SkyPlotRender.render(dc, renderProps);
    }

    function buildSkyPlotProps(
        dc as Graphics.Dc,
        props as Dictionary,
        pulsePhase as Float,
        cloudBuffer as Array?,
        starBuffer as Array?
    ) as Array {
        var w = dc.getWidth();
        var h = dc.getHeight();
        var cx = w / 2;
        var cy = h / 2;
        var minDim = w < h ? w : h;
        var mode = props[:mode] as Number;
        var hasData = props[:hasData] as Boolean;

        var indices =
            [
                SkyPlotProps.W,
                SkyPlotProps.H,
                SkyPlotProps.CX,
                SkyPlotProps.CY,
                SkyPlotProps.MODE,
                SkyPlotProps.CLOUD_BUFFER,
                SkyPlotProps.STAR_BUFFER,
                SkyPlotProps.HAS_DATA,
                SkyPlotProps.RADIUS,
                SkyPlotProps.N_FONT,
                SkyPlotProps.ICON_FONT,
                SkyPlotProps.STEP_DEG,
                SkyPlotProps.PROFILES,
                SkyPlotProps.PATHS,
                SkyPlotProps.PULSE_PHASE,
                SkyPlotProps.HEADING,
                SkyPlotProps.FRACTION,
                SkyPlotProps.PHASE
            ] as Array<Number>;

        var maxIdx = 0;
        for (var i = 0; i < indices.size(); i++) {
            if (indices[i] > maxIdx) {
                maxIdx = indices[i];
            }
        }

        var arr = new [maxIdx + 1];
        arr[SkyPlotProps.W] = w;
        arr[SkyPlotProps.H] = h;
        arr[SkyPlotProps.CX] = cx;
        arr[SkyPlotProps.CY] = cy;
        arr[SkyPlotProps.MODE] = mode;
        arr[SkyPlotProps.CLOUD_BUFFER] = cloudBuffer;
        arr[SkyPlotProps.STAR_BUFFER] = starBuffer;
        arr[SkyPlotProps.HAS_DATA] = hasData;

        if (hasData) {
            var stepDeg = 10;
            // iconFont は実プロジェクトのカスタムフォント (WatchUi.loadResource(Rez.Fonts.xxx)) に差し替えてください
            arr[SkyPlotProps.RADIUS] = (minDim * 0.36f).toFloat();
            arr[SkyPlotProps.N_FONT] = Graphics.FONT_XTINY;
            arr[SkyPlotProps.ICON_FONT] = Graphics.FONT_MEDIUM;
            arr[SkyPlotProps.STEP_DEG] = stepDeg;
            arr[SkyPlotProps.PROFILES] = createMockProfiles(stepDeg);
            arr[SkyPlotProps.PATHS] = createMockPaths();
            arr[SkyPlotProps.PULSE_PHASE] = pulsePhase;
            arr[SkyPlotProps.HEADING] = props[:heading] as Float?;

            if (mode == TargetMode.MOON) {
                arr[SkyPlotProps.FRACTION] = props[:fraction] as Float;
                arr[SkyPlotProps.PHASE] = props[:phase] as Float;
            }
        }

        return arr;
    }

    function createMockProfiles(
        stepDeg as Number
    ) as ApiSchema.AzimuthProfilesArray {
        var count = 360 / stepDeg;
        var list = [] as Array<Array<Number or Float> >;

        for (var i = 0; i < count; i++) {
            var rad = (i * stepDeg * Math.PI) / 180.0;
            var el =
                18.0f +
                (Math.sin(rad * 2.0) * 10.0).toFloat() +
                (Math.cos(rad * 3.0) * 6.0).toFloat();
            if (el < 2.0f) {
                el = 2.0f;
            }
            list.add([el, 15000.0f] as Array<Number or Float>);
        }

        return list as ApiSchema.AzimuthProfilesArray;
    }

    function createMockPaths() as ApiSchema.PathArray {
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
            var offsetSec = (i - 4) * 3600;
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

    function createMockCloudBuffer(
        w as Number,
        h as Number
    ) as Array<Number or Float> {
        return (
            [
                (w * 0.28).toNumber(),
                (h * 0.26).toNumber(),
                0.3f,
                7,
                (w * 0.68).toNumber(),
                (h * 0.34).toNumber(),
                0.2f,
                9
            ] as Array<Number or Float>
        );
    }

    function createMockStarBuffer(
        w as Number,
        h as Number
    ) as Array<Number or Float> {
        return (
            [
                (w * 0.22).toNumber(),
                (h * 0.22).toNumber(),
                1.4f,
                (w * 0.56).toNumber(),
                (h * 0.28).toNumber(),
                1.5f,
                (w * 0.74).toNumber(),
                (h * 0.24).toNumber(),
                0.5f,
                (w * 0.3).toNumber(),
                (h * 0.72).toNumber(),
                0.9f
            ] as Array<Number or Float>
        );
    }
}
