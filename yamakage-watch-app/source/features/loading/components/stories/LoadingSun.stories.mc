import Toybox.Graphics;
import Toybox.Lang;
import Toybox.System;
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
                    :props => {
                        :yRatio => 0.5f,
                        :speedRadPerSec => 2.0f
                    }
                },
                {
                    :name => "Static - 0 rad",
                    :render => new Method(LoadingSunStories, :renderStatic),
                    :props => {
                        :yRatio => 0.5f,
                        :angle => 0.0f
                    }
                },
                {
                    :name => "Static - 45 deg (Rotated Rays)",
                    :render => new Method(LoadingSunStories, :renderStatic),
                    :props => {
                        :yRatio => 0.5f,
                        :angle => 0.7854f
                    }
                },
                {
                    :name => "Actual Placement (y=0.35)",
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

    function renderAnimated(dc as Graphics.Dc, props as Dictionary) as Void {
        var cx = dc.getWidth() / 2;
        var cy = (dc.getHeight() * (props[:yRatio] as Float)).toNumber();
        var speedRadPerSec = props[:speedRadPerSec] as Float;

        var elapsed = System.getTimer() - _animStartMs;
        if (elapsed < 0) {
            elapsed = 0;
        }

        var angle = (elapsed.toFloat() / 1000.0f) * speedRadPerSec;
        LoadingSun.render(dc, cx, cy, angle);
    }

    function renderStatic(dc as Graphics.Dc, props as Dictionary) as Void {
        var cx = dc.getWidth() / 2;
        var cy = (dc.getHeight() * (props[:yRatio] as Float)).toNumber();
        var angle = props[:angle] as Float;

        LoadingSun.render(dc, cx, cy, angle);
    }
}
