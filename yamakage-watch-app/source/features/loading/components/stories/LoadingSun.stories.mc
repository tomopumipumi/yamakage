import Toybox.Graphics;
import Toybox.Lang;
import Toybox.System;
import Features.Loading.Components.LoadingMountains;
import Features.Loading.Components.LoadingSun;

(:story)
module LoadingSunStories {
    var _animStartMs as Number = 0;

    function getMeta() as Dictionary {
        return {
            :title => "Features/Loading/Components/LoadingSun"
        };
    }

    function getStories() as Array<Dictionary> {
        return (
            [
                {
                    :name => "Animated (Spinning Rays)",
                    :setup => new Method(LoadingSunStories, :setupAnimated),
                    :render => new Method(LoadingSunStories, :renderAnimated),
                    :animate => 80,
                    :capture => { :skip => true }
                },
                {
                    :name => "Static - 0 rad",
                    :render => new Method(LoadingSunStories, :renderStatic),
                    :props => { :angle => 0.0f }
                },
                {
                    :name => "Static - 45 deg (Rotated Rays)",
                    :render => new Method(LoadingSunStories, :renderStatic),
                    :props => { :angle => 0.7854f }
                },
                {
                    :name => "Actual Placement (y=0.35)",
                    :beforeRender => new Method(
                        LoadingSunStories,
                        :drawMountainsBackdrop
                    ),
                    :render => new Method(LoadingSunStories, :renderStatic),
                    :props => {
                        :yRatio => 0.35f,
                        :angle => 0.3f
                    }
                }
            ] as Array<Dictionary>
        );
    }

    function setupAnimated() as Void {
        _animStartMs = System.getTimer();
    }

    function drawMountainsBackdrop(dc as Graphics.Dc) as Void {
        LoadingMountains.render(dc, dc.getWidth(), dc.getHeight());
    }

    function renderAnimated(dc as Graphics.Dc) as Void {
        var cx = dc.getWidth() / 2;
        var cy = (dc.getHeight() * 0.5f).toNumber();

        var elapsed = System.getTimer() - _animStartMs;
        if (elapsed < 0) {
            elapsed = 0;
        }

        var angle = (elapsed.toFloat() / 1000.0f) * 2.0f;
        LoadingSun.render(dc, cx, cy, angle);
    }

    function renderStatic(dc as Graphics.Dc, props as Dictionary) as Void {
        var cx = dc.getWidth() / 2;
        var rawYRatio = props.get(:yRatio);
        var yRatio =
            rawYRatio instanceof Lang.Float ? rawYRatio as Float : 0.5f;
        var cy = (dc.getHeight() * yRatio).toNumber();
        var rawAngle = props.get(:angle);
        var angle = rawAngle instanceof Lang.Float ? rawAngle as Float : 0.0f;

        LoadingSun.render(dc, cx, cy, angle);
    }
}
