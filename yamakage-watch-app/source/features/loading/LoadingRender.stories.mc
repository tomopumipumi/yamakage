import Toybox.Graphics;
import Toybox.Lang;
import Toybox.System;
import Features.Loading;
import Shared.Core.Enums.TargetMode;

(:story)
module LoadingRenderStories {
    var _animStartMs as Number = 0;

    function getMeta() as Dictionary {
        return {
            :title => "Features/Loading/LoadingRender"
        };
    }

    function getStories() as Array<Dictionary> {
        return (
            [
                {
                    :name => "Sun - Animated",
                    :setup => new Method(LoadingRenderStories, :setupAnimated),
                    :render => new Method(
                        LoadingRenderStories,
                        :renderAnimated
                    ),
                    :animate => 80,
                    :props => {
                        :mode => TargetMode.SUN,
                        :msg => "Loading...",
                        :font => Graphics.FONT_SMALL,
                        :speedRadPerSec => 2.0f
                    }
                },
                {
                    :name => "Moon - Animated",
                    :setup => new Method(LoadingRenderStories, :setupAnimated),
                    :render => new Method(
                        LoadingRenderStories,
                        :renderAnimated
                    ),
                    :animate => 80,
                    :props => {
                        :mode => TargetMode.MOON,
                        :msg => "Calculating...",
                        :font => Graphics.FONT_SMALL,
                        :speedRadPerSec => 2.5f
                    }
                },
                {
                    :name => "Sun - Static",
                    :render => new Method(LoadingRenderStories, :renderStatic),
                    :props => {
                        :mode => TargetMode.SUN,
                        :msg => "Loading...",
                        :font => Graphics.FONT_SMALL,
                        :angle => 0.4f
                    }
                },
                {
                    :name => "Moon - Static",
                    :render => new Method(LoadingRenderStories, :renderStatic),
                    :props => {
                        :mode => TargetMode.MOON,
                        :msg => "Fetching terrain...",
                        :font => Graphics.FONT_XTINY,
                        :angle => 0.7854f
                    }
                },
                {
                    :name => "Sun - No Message (font = null)",
                    :render => new Method(LoadingRenderStories, :renderStatic),
                    :props => {
                        :mode => TargetMode.SUN,
                        :msg => "Hidden Text",
                        :font => null,
                        :angle => 0.0f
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

        var angle = (elapsed.toFloat() / 1000.0f) * speedRadPerSec;
        var renderProps = buildLoadingProps(
            dc,
            props[:mode] as Number,
            props[:msg] as String,
            props[:font] as Graphics.FontType?,
            angle
        );
        LoadingRender.render(dc, renderProps);
    }

    function renderStatic(dc as Graphics.Dc, props as Dictionary) as Void {
        var renderProps = buildLoadingProps(
            dc,
            props[:mode] as Number,
            props[:msg] as String,
            props[:font] as Graphics.FontType?,
            props[:angle] as Float
        );
        LoadingRender.render(dc, renderProps);
    }

    function buildLoadingProps(
        dc as Graphics.Dc,
        mode as Number,
        msg as String,
        font as Graphics.FontType?,
        angle as Float
    ) as Array {
        var w = dc.getWidth();
        var h = dc.getHeight();
        var cx = w / 2;

        var indices =
            [
                LoadingProps.W,
                LoadingProps.H,
                LoadingProps.CX,
                LoadingProps.FONT,
                LoadingProps.MODE,
                LoadingProps.MSG,
                LoadingProps.ANGLE
            ] as Array<Number>;

        var maxIdx = 0;
        for (var i = 0; i < indices.size(); i++) {
            if (indices[i] > maxIdx) {
                maxIdx = indices[i];
            }
        }

        var arr = new [maxIdx + 1];
        arr[LoadingProps.W] = w;
        arr[LoadingProps.H] = h;
        arr[LoadingProps.CX] = cx;
        arr[LoadingProps.FONT] = font;
        arr[LoadingProps.MODE] = mode;
        arr[LoadingProps.MSG] = msg;
        arr[LoadingProps.ANGLE] = angle;

        return arr;
    }
}
