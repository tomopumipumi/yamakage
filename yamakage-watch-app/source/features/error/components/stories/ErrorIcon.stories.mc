import Toybox.Graphics;
import Toybox.Lang;
import Toybox.System;
import Features.Error.Components.ErrorIcon;

(:story)
module ErrorIconStories {
    var _animStartMs as Number = 0;

    function getMeta() as Dictionary {
        return {
            :title => "Features/Error/Components/ErrorIcon"
        };
    }

    function getStories() as Array<Dictionary> {
        return (
            [
                {
                    :name => "Animated (Pulse)",
                    :setup => new Method(ErrorIconStories, :setupAnimated),
                    :render => new Method(ErrorIconStories, :renderAnimated),
                    :animate => 80,
                    :props => {
                        :yRatio => 0.5f,
                        :speedRadPerSec => 3.5f
                    }
                },
                {
                    :name => "Static - Neutral (r=20)",
                    :render => new Method(ErrorIconStories, :renderStatic),
                    :props => {
                        :yRatio => 0.5f,
                        :pulse => 0.0f
                    }
                },
                {
                    :name => "Static - Expanded (r=24)",
                    :render => new Method(ErrorIconStories, :renderStatic),
                    :props => {
                        :yRatio => 0.5f,
                        :pulse => 1.5708f
                    }
                },
                {
                    :name => "Static - Contracted (r=16)",
                    :render => new Method(ErrorIconStories, :renderStatic),
                    :props => {
                        :yRatio => 0.5f,
                        :pulse => 4.7124f
                    }
                },
                {
                    :name => "Actual Placement (y=0.35)",
                    :render => new Method(ErrorIconStories, :renderStatic),
                    :props => {
                        :yRatio => 0.35f,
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
        var cx = dc.getWidth() / 2;
        var cy = (dc.getHeight() * (props[:yRatio] as Float)).toNumber();
        var speedRadPerSec = props[:speedRadPerSec] as Float;

        var elapsed = System.getTimer() - _animStartMs;
        if (elapsed < 0) {
            elapsed = 0;
        }

        var pulse = (elapsed.toFloat() / 1000.0f) * speedRadPerSec;
        ErrorIcon.render(dc, cx, cy, pulse);
    }

    function renderStatic(dc as Graphics.Dc, props as Dictionary) as Void {
        var cx = dc.getWidth() / 2;
        var cy = (dc.getHeight() * (props[:yRatio] as Float)).toNumber();
        var pulse = props[:pulse] as Float;

        ErrorIcon.render(dc, cx, cy, pulse);
    }
}
