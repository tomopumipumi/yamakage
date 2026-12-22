import Toybox.Graphics;
import Toybox.Lang;
import Toybox.System;
import Features.Main;
import Shared.Core.Enums.TargetMode;

(:story)
module MainRenderStories {
    var _animStartMs as Number = 0;
    var _sparkleBuffer as Array?;

    function getMeta() as Dictionary {
        return {
            :title => "Features/Main/MainRender"
        };
    }

    function getStories() as Array<Dictionary> {
        return (
            [
                {
                    :name => "Sun - Animated (GPS Ready)",
                    :setup => new Method(MainRenderStories, :setupAnimated),
                    :render => new Method(MainRenderStories, :renderAnimated),
                    :teardown => new Method(
                        MainRenderStories,
                        :teardownAnimated
                    ),
                    :animate => 80,
                    :props => {
                        :mode => TargetMode.SUN,
                        :isAnimOn => true,
                        :isGpsReady => true,
                        :gpsText => "GPS: READY",
                        :gpsColor => Graphics.COLOR_GREEN,
                        :step => 0.01f,
                        :intervalMs => 80
                    }
                },
                {
                    :name => "Moon - Animated (GPS Ready)",
                    :setup => new Method(MainRenderStories, :setupAnimated),
                    :render => new Method(MainRenderStories, :renderAnimated),
                    :teardown => new Method(
                        MainRenderStories,
                        :teardownAnimated
                    ),
                    :animate => 80,
                    :props => {
                        :mode => TargetMode.MOON,
                        :isAnimOn => true,
                        :isGpsReady => true,
                        :gpsText => "GPS: READY",
                        :gpsColor => Graphics.COLOR_GREEN,
                        :step => 0.01f,
                        :intervalMs => 80
                    }
                },
                {
                    :name => "Sun - Peak (GPS Ready)",
                    :render => new Method(MainRenderStories, :renderStatic),
                    :props => {
                        :mode => TargetMode.SUN,
                        :isAnimOn => true,
                        :progress => 0.5f,
                        :isGpsReady => true,
                        :gpsText => "GPS: READY",
                        :gpsColor => Graphics.COLOR_GREEN
                    }
                },
                {
                    :name => "Sun - Searching GPS",
                    :render => new Method(MainRenderStories, :renderStatic),
                    :props => {
                        :mode => TargetMode.SUN,
                        :isAnimOn => true,
                        :progress => 0.35f,
                        :isGpsReady => false,
                        :gpsText => "GPS: SEARCHING...",
                        :gpsColor => Graphics.COLOR_YELLOW
                    }
                },
                {
                    :name => "Sun - No GPS (Disabled)",
                    :render => new Method(MainRenderStories, :renderStatic),
                    :props => {
                        :mode => TargetMode.SUN,
                        :isAnimOn => false,
                        :progress => 0.25f,
                        :isGpsReady => false,
                        :gpsText => "GPS: NO SIGNAL",
                        :gpsColor => Graphics.COLOR_RED
                    }
                },
                {
                    :name => "Moon - Static (Sparkle OFF)",
                    :render => new Method(MainRenderStories, :renderStatic),
                    :props => {
                        :mode => TargetMode.MOON,
                        :isAnimOn => false,
                        :progress => 0.5f,
                        :isGpsReady => true,
                        :gpsText => "GPS: READY",
                        :gpsColor => Graphics.COLOR_GREEN
                    }
                }
            ] as Array<Dictionary>
        );
    }

    function setupAnimated() as Void {
        _animStartMs = System.getTimer();
        _sparkleBuffer = createMockSparkleBuffer();
    }

    function teardownAnimated() as Void {
        _sparkleBuffer = null;
    }

    function renderAnimated(dc as Graphics.Dc, props as Dictionary) as Void {
        var isAnimOn = props[:isAnimOn] as Boolean;
        var step = props[:step] as Float;
        var intervalMs = props[:intervalMs] as Number;

        var elapsed = System.getTimer() - _animStartMs;
        if (elapsed < 0) {
            elapsed = 0;
        }

        var progress = 0.0f;
        if (intervalMs > 0) {
            var rawProgress = (elapsed.toFloat() / intervalMs.toFloat()) * step;
            progress = rawProgress - rawProgress.toNumber().toFloat();
        }

        var sparkleBuffer = isAnimOn ? _sparkleBuffer : null;
        var renderProps = buildMainProps(
            dc,
            props[:mode] as Number,
            isAnimOn,
            progress,
            sparkleBuffer,
            props[:gpsText] as String,
            props[:gpsColor] as Graphics.ColorType,
            props[:isGpsReady] as Boolean
        );

        MainRender.render(dc, renderProps);
    }

    function renderStatic(dc as Graphics.Dc, props as Dictionary) as Void {
        var isAnimOn = props[:isAnimOn] as Boolean;
        var sparkleBuffer = isAnimOn ? createMockSparkleBuffer() : null;
        var renderProps = buildMainProps(
            dc,
            props[:mode] as Number,
            isAnimOn,
            props[:progress] as Float,
            sparkleBuffer,
            props[:gpsText] as String,
            props[:gpsColor] as Graphics.ColorType,
            props[:isGpsReady] as Boolean
        );

        MainRender.render(dc, renderProps);
    }

    function buildMainProps(
        dc as Graphics.Dc,
        mode as Number,
        isAnimOn as Boolean,
        progress as Float,
        sparkleBuffer as Array?,
        gpsText as String,
        gpsColor as Graphics.ColorType,
        isGpsReady as Boolean
    ) as Array {
        var w = dc.getWidth();
        var h = dc.getHeight();
        var cx = w / 2;

        var indices =
            [
                MainProps.W,
                MainProps.H,
                MainProps.CX,
                MainProps.TITLE_FONT,
                MainProps.START_BTN_FONT,
                MainProps.START_BTN_WIDTH,
                MainProps.START_BTN_HEIGHT,
                MainProps.MODE,
                MainProps.IS_ANIM_ON,
                MainProps.PROGRESS,
                MainProps.SPARKLE_BUFFER,
                MainProps.GPS_TEXT,
                MainProps.GPS_COLOR,
                MainProps.IS_GPS_READY
            ] as Array<Number>;

        var maxIdx = 0;
        for (var i = 0; i < indices.size(); i++) {
            if (indices[i] > maxIdx) {
                maxIdx = indices[i];
            }
        }

        var arr = new [maxIdx + 1];
        arr[MainProps.W] = w;
        arr[MainProps.H] = h;
        arr[MainProps.CX] = cx;
        arr[MainProps.TITLE_FONT] = Graphics.FONT_MEDIUM;
        arr[MainProps.START_BTN_FONT] = Graphics.FONT_SMALL;
        arr[MainProps.START_BTN_WIDTH] = (w * 0.55).toNumber();
        arr[MainProps.START_BTN_HEIGHT] = (h * 0.14).toNumber();
        arr[MainProps.MODE] = mode;
        arr[MainProps.IS_ANIM_ON] = isAnimOn;
        arr[MainProps.PROGRESS] = progress;
        arr[MainProps.SPARKLE_BUFFER] = sparkleBuffer;
        arr[MainProps.GPS_TEXT] = gpsText;
        arr[MainProps.GPS_COLOR] = gpsColor;
        arr[MainProps.IS_GPS_READY] = isGpsReady;

        return arr;
    }

    function createMockSparkleBuffer() as Array {
        var size = 15 * 3;
        var buf = new [size];
        for (var i = 0; i < size; i++) {
            buf[i] = 0.0f;
        }
        return buf;
    }
}
