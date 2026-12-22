import Toybox.Graphics;
import Toybox.Lang;
import Toybox.System;
import Features.Error;

(:story)
module ErrorRenderStories {
    var _animStartMs as Number = 0;

    function getMeta() as Dictionary {
        return {
            :title => "Features/Error/ErrorRender"
        };
    }

    function getStories() as Array<Dictionary> {
        return (
            [
                {
                    :name => "Animated (Network Error)",
                    :setup => new Method(ErrorRenderStories, :setupAnimated),
                    :render => new Method(ErrorRenderStories, :renderAnimated),
                    :animate => 80,
                    :props => {
                        :errMsg => "Network Error",
                        :speedRadPerSec => 3.5f
                    }
                },
                {
                    :name => "Network Error (Peak Pulse)",
                    :render => new Method(ErrorRenderStories, :renderStatic),
                    :props => {
                        :errMsg => "Network Error",
                        :pulse => 1.5708f
                    }
                },
                {
                    :name => "GPS Timeout",
                    :render => new Method(ErrorRenderStories, :renderStatic),
                    :props => {
                        :errMsg => "GPS Timeout",
                        :pulse => 0.0f
                    }
                },
                {
                    :name => "Multiline Message",
                    :render => new Method(ErrorRenderStories, :renderStatic),
                    :props => {
                        :errMsg => "Server Error\nPlease try again",
                        :pulse => 0.0f
                    }
                },
                {
                    :name => "Long Message (Overflow Check)",
                    :render => new Method(ErrorRenderStories, :renderStatic),
                    :props => {
                        :errMsg => "Failed to fetch terrain data",
                        :pulse => 0.0f
                    }
                }
            ] as Array<Dictionary>
        );
    }

    function setupAnimated() as Void {
        _animStartMs = System.getTimer();
    }

    function renderAnimated(dc as Graphics.Dc, props as Dictionary) as Void {
        var speedRadPerSec = props[:speedRadPerSec] as Float;
        var elapsed = System.getTimer() - _animStartMs;
        if (elapsed < 0) {
            elapsed = 0;
        }

        var pulse = (elapsed.toFloat() / 1000.0f) * speedRadPerSec;
        var renderProps = buildErrorProps(dc, props[:errMsg] as String, pulse);
        ErrorRender.render(dc, renderProps);
    }

    function renderStatic(dc as Graphics.Dc, props as Dictionary) as Void {
        var renderProps = buildErrorProps(
            dc,
            props[:errMsg] as String,
            props[:pulse] as Float
        );
        ErrorRender.render(dc, renderProps);
    }

    function buildErrorProps(
        dc as Graphics.Dc,
        errMsg as String,
        pulse as Float
    ) as Array {
        var w = dc.getWidth();
        var h = dc.getHeight();
        var cx = w / 2;

        var indices =
            [
                ErrorProps.W,
                ErrorProps.H,
                ErrorProps.CX,
                ErrorProps.ERR_MSG,
                ErrorProps.PULSE
            ] as Array<Number>;

        var maxIdx = 0;
        for (var i = 0; i < indices.size(); i++) {
            if (indices[i] > maxIdx) {
                maxIdx = indices[i];
            }
        }

        var arr = new [maxIdx + 1];
        arr[ErrorProps.W] = w;
        arr[ErrorProps.H] = h;
        arr[ErrorProps.CX] = cx;
        arr[ErrorProps.ERR_MSG] = errMsg;
        arr[ErrorProps.PULSE] = pulse;

        return arr;
    }
}
