import Toybox.Graphics;
import Toybox.Lang;
import Toybox.System;
import Features.Loading.Components.LoadingMoon;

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
                    :props => {
                        :yRatio => 0.5f,
                        :speedRadPerSec => 2.5f,
                        :showGuide => false
                    }
                },
                {
                    :name => "Animated (With Orbit Guide)",
                    :setup => new Method(LoadingMoonStories, :setupAnimated),
                    :render => new Method(LoadingMoonStories, :renderAnimated),
                    :animate => 80,
                    :props => {
                        :yRatio => 0.5f,
                        :speedRadPerSec => 2.5f,
                        :showGuide => true
                    }
                },
                {
                    :name => "Static - Right (0 rad)",
                    :render => new Method(LoadingMoonStories, :renderStatic),
                    :props => {
                        :yRatio => 0.5f,
                        :angle => 0.0f,
                        :showGuide => true
                    }
                },
                {
                    :name => "Static - Top (Actual y=0.35)",
                    :render => new Method(LoadingMoonStories, :renderStatic),
                    :props => {
                        :yRatio => 0.35f,
                        :angle => 4.7124f,
                        :showGuide => false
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
        var showGuide = props[:showGuide] as Boolean;

        var elapsed = System.getTimer() - _animStartMs;
        if (elapsed < 0) {
            elapsed = 0;
        }

        var angle = (elapsed.toFloat() / 1000.0f) * speedRadPerSec;
        if (showGuide) {
            drawOrbitGuide(dc, cx, cy);
        }
        LoadingMoon.render(dc, cx, cy, angle);
    }

    function renderStatic(dc as Graphics.Dc, props as Dictionary) as Void {
        var cx = dc.getWidth() / 2;
        var cy = (dc.getHeight() * (props[:yRatio] as Float)).toNumber();
        var angle = props[:angle] as Float;
        var showGuide = props[:showGuide] as Boolean;

        if (showGuide) {
            drawOrbitGuide(dc, cx, cy);
        }
        LoadingMoon.render(dc, cx, cy, angle);
    }

    function drawOrbitGuide(
        dc as Graphics.Dc,
        cx as Number,
        cy as Number
    ) as Void {
        dc.setColor(0x30363d, Graphics.COLOR_TRANSPARENT);
        dc.drawCircle(cx, cy, 20);
        dc.drawLine(cx - 4, cy, cx + 4, cy);
        dc.drawLine(cx, cy - 4, cx, cy + 4);
    }
}
