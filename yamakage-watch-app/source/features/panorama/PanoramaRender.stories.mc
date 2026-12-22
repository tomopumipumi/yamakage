import Toybox.Graphics;
import Toybox.Lang;
import Toybox.System;
import Core.ApiSchema;
import Features.Panorama;
import Hal.DateTime;
import Shared.Core.Enums.TargetMode;

(:story)
module PanoramaRenderStories {
    var _animStartMs as Number = 0;
    var _cloudBuffer as Array<Number or Float>?;
    var _starBuffer as Array<Number or Float>?;

    function getMeta() as Dictionary {
        return {
            :title => "Features/Panorama/PanoramaRender"
        };
    }

    function getStories() as Array<Dictionary> {
        return (
            [
                {
                    :name => "Sun - Animated Pulse (South 180°)",
                    :setup => new Method(PanoramaRenderStories, :setupAnimated),
                    :render => new Method(
                        PanoramaRenderStories,
                        :renderAnimated
                    ),
                    :teardown => new Method(
                        PanoramaRenderStories,
                        :teardownAnimated
                    ),
                    :animate => 80,
                    :props => {
                        :hasData => true,
                        :mode => TargetMode.SUN,
                        :heading => 180.0f
                    }
                },
                {
                    :name => "Moon - Animated Pulse (South 180°)",
                    :setup => new Method(PanoramaRenderStories, :setupAnimated),
                    :render => new Method(
                        PanoramaRenderStories,
                        :renderAnimated
                    ),
                    :teardown => new Method(
                        PanoramaRenderStories,
                        :teardownAnimated
                    ),
                    :animate => 80,
                    :props => {
                        :hasData => true,
                        :mode => TargetMode.MOON,
                        :heading => 180.0f,
                        :fraction => 0.85f,
                        :phase => 0.42f
                    }
                },
                {
                    :name => "Sun - Facing East (Sunrise)",
                    :render => new Method(PanoramaRenderStories, :renderStatic),
                    :props => {
                        :hasData => true,
                        :mode => TargetMode.SUN,
                        :heading => 90.0f,
                        :pulsePhase => 0.35f
                    }
                },
                {
                    :name => "Sun - Facing South (Midday)",
                    :render => new Method(PanoramaRenderStories, :renderStatic),
                    :props => {
                        :hasData => true,
                        :mode => TargetMode.SUN,
                        :heading => 180.0f,
                        :pulsePhase => 0.5f
                    }
                },
                {
                    :name => "Moon - Full Moon (South)",
                    :render => new Method(PanoramaRenderStories, :renderStatic),
                    :props => {
                        :hasData => true,
                        :mode => TargetMode.MOON,
                        :heading => 180.0f,
                        :fraction => 1.0f,
                        :phase => 0.5f,
                        :pulsePhase => 0.4f
                    }
                },
                {
                    :name => "No Data (Background Only)",
                    :render => new Method(PanoramaRenderStories, :renderStatic),
                    :props => {
                        :hasData => false,
                        :mode => TargetMode.SUN,
                        :heading => 180.0f,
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
        var pulsePhase = (elapsed % 2000).toFloat() / 2000.0f;

        var renderProps = buildPanoramaProps(
            dc,
            props,
            pulsePhase,
            _cloudBuffer,
            _starBuffer
        );
        PanoramaRender.render(dc, renderProps);
    }

    function renderStatic(dc as Graphics.Dc, props as Dictionary) as Void {
        var w = dc.getWidth();
        var h = dc.getHeight();
        var renderProps = buildPanoramaProps(
            dc,
            props,
            props[:pulsePhase] as Float,
            createMockCloudBuffer(w, h),
            createMockStarBuffer(w, h)
        );
        PanoramaRender.render(dc, renderProps);
    }

    function buildPanoramaProps(
        dc as Graphics.Dc,
        props as Dictionary,
        pulsePhase as Float,
        cloudBuffer as Array?,
        starBuffer as Array?
    ) as Array {
        var w = dc.getWidth();
        var h = dc.getHeight();
        var cx = w / 2;
        var mode = props[:mode] as Number;
        var hasData = props[:hasData] as Boolean;

        var indices =
            [
                PanoramaProps.W,
                PanoramaProps.H,
                PanoramaProps.CX,
                PanoramaProps.MODE,
                PanoramaProps.CLOUD_BUFFER,
                PanoramaProps.STAR_BUFFER,
                PanoramaProps.HAS_DATA,
                PanoramaProps.HEADING,
                PanoramaProps.PATHS,
                PanoramaProps.PULSE_PHASE,
                PanoramaProps.ICON_FONT,
                PanoramaProps.FRACTION,
                PanoramaProps.PHASE,
                PanoramaProps.MOUNTAIN_POINTS
            ] as Array<Number>;

        var maxIdx = 0;
        for (var i = 0; i < indices.size(); i++) {
            if (indices[i] > maxIdx) {
                maxIdx = indices[i];
            }
        }

        var arr = new [maxIdx + 1];
        arr[PanoramaProps.W] = w;
        arr[PanoramaProps.H] = h;
        arr[PanoramaProps.CX] = cx;
        arr[PanoramaProps.MODE] = mode;
        arr[PanoramaProps.CLOUD_BUFFER] = cloudBuffer;
        arr[PanoramaProps.STAR_BUFFER] = starBuffer;
        arr[PanoramaProps.HAS_DATA] = hasData;

        if (hasData) {
            // iconFont は実プロジェクトのカスタムフォント (WatchUi.loadResource(Rez.Fonts.xxx)) に差し替えてください
            arr[PanoramaProps.HEADING] = props[:heading] as Float;
            arr[PanoramaProps.PATHS] = createMockPaths();
            arr[PanoramaProps.PULSE_PHASE] = pulsePhase;
            arr[PanoramaProps.ICON_FONT] = Graphics.FONT_MEDIUM;
            arr[PanoramaProps.MOUNTAIN_POINTS] = createMockMountainPoints(w, h);

            if (mode == TargetMode.MOON) {
                arr[PanoramaProps.FRACTION] = props[:fraction] as Float;
                arr[PanoramaProps.PHASE] = props[:phase] as Float;
            }
        }

        return arr;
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
            [-5.0f, 4.0f, 24.0f, 44.0f, 54.0f, 44.0f, 24.0f, 4.0f, -5.0f] as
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

    function createMockMountainPoints(
        w as Number,
        h as Number
    ) as Array<Array<Number> > {
        return (
            [
                [0, (h * 0.72).toNumber()],
                [(w * 0.15).toNumber(), (h * 0.62).toNumber()],
                [(w * 0.32).toNumber(), (h * 0.68).toNumber()],
                [(w * 0.5).toNumber(), (h * 0.56).toNumber()],
                [(w * 0.68).toNumber(), (h * 0.66).toNumber()],
                [(w * 0.85).toNumber(), (h * 0.59).toNumber()],
                [w, (h * 0.7).toNumber()]
            ] as Array<Array<Number> >
        );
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
                9,
                (w * 0.48).toNumber(),
                (h * 0.2).toNumber(),
                0.25f,
                6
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
                (w * 0.38).toNumber(),
                (h * 0.18).toNumber(),
                0.5f,
                (w * 0.56).toNumber(),
                (h * 0.28).toNumber(),
                1.5f,
                (w * 0.74).toNumber(),
                (h * 0.24).toNumber(),
                -0.2f,
                (w * 0.3).toNumber(),
                (h * 0.42).toNumber(),
                0.9f,
                (w * 0.66).toNumber(),
                (h * 0.4).toNumber(),
                1.2f
            ] as Array<Number or Float>
        );
    }
}
