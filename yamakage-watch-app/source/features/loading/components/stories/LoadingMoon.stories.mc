import Toybox.Graphics;
import Toybox.Lang;
import Toybox.System;
import Features.Loading.Components.LoadingMoon;
import Features.Loading.Components.LoadingMountains;

(:story)
module LoadingMoonStories {
    var _animStartMs as Number = 0;

    function getMeta() as Dictionary {
        return {
            :title => "Features/Loading/Components/LoadingMoon"
        };
    }

    function getStories() as Array<Dictionary> {
        return (
            [
                {
                    :name => "Animated (Orbit)",
                    :setup => new Method(LoadingMoonStories, :setupAnimated),
                    :render => new Method(LoadingMoonStories, :renderAnimated),
                    :animate => 80,
                    :capture => { :skip => true }
                },
                {
                    :name => "Animated (With Orbit Guide)",
                    :setup => new Method(LoadingMoonStories, :setupAnimated),
                    :beforeRender => new Method(
                        LoadingMoonStories,
                        :drawOrbitGuide
                    ),
                    :render => new Method(LoadingMoonStories, :renderAnimated),
                    :animate => 80,
                    :capture => { :skip => true }
                },
                {
                    :name => "Static - Right (0 rad)",
                    :beforeRender => new Method(
                        LoadingMoonStories,
                        :drawOrbitGuide
                    ),
                    :render => new Method(LoadingMoonStories, :renderStatic),
                    :props => { :angle => 0.0f }
                },
                {
                    :name => "Static - Top (Actual y=0.35)",
                    :beforeRender => new Method(
                        LoadingMoonStories,
                        :drawMountainsBackdrop
                    ),
                    :render => new Method(LoadingMoonStories, :renderStatic),
                    :props => {
                        :yRatio => 0.35f,
                        :angle => 4.7124f
                    }
                }
            ] as Array<Dictionary>
        );
    }

    function setupAnimated() as Void {
        _animStartMs = System.getTimer();
    }

    function drawOrbitGuide(dc as Graphics.Dc) as Void {
        var cx = dc.getWidth() / 2;
        var cy = (dc.getHeight() * 0.5f).toNumber();
        dc.setColor(0x30363d, Graphics.COLOR_TRANSPARENT);
        dc.drawCircle(cx, cy, 20);
        dc.drawLine(cx - 4, cy, cx + 4, cy);
        dc.drawLine(cx, cy - 4, cx, cy + 4);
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

        var angle = (elapsed.toFloat() / 1000.0f) * 2.5f;
        LoadingMoon.render(dc, cx, cy, angle);
    }

    function renderStatic(dc as Graphics.Dc, props as Dictionary) as Void {
        var cx = dc.getWidth() / 2;
        var rawYRatio = props.get(:yRatio);
        var yRatio =
            rawYRatio instanceof Lang.Float ? rawYRatio as Float : 0.5f;
        var cy = (dc.getHeight() * yRatio).toNumber();
        var rawAngle = props.get(:angle);
        var angle = rawAngle instanceof Lang.Float ? rawAngle as Float : 0.0f;

        LoadingMoon.render(dc, cx, cy, angle);
    }
}
