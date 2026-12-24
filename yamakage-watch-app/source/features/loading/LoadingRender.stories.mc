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
            :title => "Features/Loading/LoadingRender",
            :capture => {
                :settleMs => 400
            }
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
                    :capture => { :skip => true },
                    :props => {
                        :mode => TargetMode.SUN,
                        :msg => "Loading..."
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
                    :capture => { :skip => true },
                    :props => {
                        :mode => TargetMode.MOON,
                        :msg => "Calculating...",
                        :speedRadPerSec => 2.5f
                    }
                },
                {
                    :name => "Sun - Static",
                    :render => new Method(LoadingRenderStories, :renderStatic),
                    :props => {
                        :mode => TargetMode.SUN,
                        :msg => "Loading...",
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
                        :font => null
                    }
                }
            ] as Array<Dictionary>
        );
    }

    function setupAnimated() as Void {
        _animStartMs = System.getTimer();
    }

    function renderAnimated(dc as Graphics.Dc, props as Dictionary) as Void {
        var rawSpeed = props.get(:speedRadPerSec);
        var speedRadPerSec =
            rawSpeed instanceof Lang.Float ? rawSpeed as Float : 2.0f;
        var elapsed = System.getTimer() - _animStartMs;
        if (elapsed < 0) {
            elapsed = 0;
        }

        var angle = (elapsed.toFloat() / 1000.0f) * speedRadPerSec;
        var renderProps = buildLoadingProps(
            dc,
            props[:mode] as Number,
            props[:msg] as String,
            resolveFont(props),
            angle
        );
        LoadingRender.render(dc, renderProps);
    }

    function renderStatic(dc as Graphics.Dc, props as Dictionary) as Void {
        var rawAngle = props.get(:angle);
        var angle = rawAngle instanceof Lang.Float ? rawAngle as Float : 0.0f;
        var renderProps = buildLoadingProps(
            dc,
            props[:mode] as Number,
            props[:msg] as String,
            resolveFont(props),
            angle
        );
        LoadingRender.render(dc, renderProps);
    }

    function resolveFont(props as Dictionary) as Graphics.FontType? {
        if (!props.hasKey(:font)) {
            return Graphics.FONT_SMALL;
        }
        return props.get(:font) as Graphics.FontType?;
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
