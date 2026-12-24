import Toybox.Graphics;
import Toybox.Lang;
import Toybox.System;
import Features.Error.Components.ErrorIcon;
import Features.Error.Components.ErrorMountains;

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
                    // Skip unstable animation frames in capture (verified via static stories below)
                    :name => "Animated (Pulse)",
                    :setup => new Method(ErrorIconStories, :setupAnimated),
                    :render => new Method(ErrorIconStories, :renderAnimated),
                    :animate => 80,
                    :capture => { :skip => true }
                },
                {
                    :name => "Static - Neutral (r=20)",
                    :render => new Method(ErrorIconStories, :renderStatic),
                    :props => { :pulse => 0.0f }
                },
                {
                    :name => "Static - Expanded (r=24)",
                    :render => new Method(ErrorIconStories, :renderStatic),
                    :props => { :pulse => 1.5708f }
                },
                {
                    :name => "Static - Contracted (r=16)",
                    :render => new Method(ErrorIconStories, :renderStatic),
                    :props => { :pulse => 4.7124f }
                },
                {
                    // Preview icon at actual y=0.35 over the mountain backdrop
                    :name => "Actual Placement (y=0.35)",
                    :render => new Method(ErrorIconStories, :renderStatic),
                    :beforeRender => new Method(
                        ErrorIconStories,
                        :drawMountainsBackdrop
                    ),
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

    function drawMountainsBackdrop(dc as Graphics.Dc) as Void {
        ErrorMountains.render(dc, dc.getWidth(), dc.getHeight());
    }

    function renderAnimated(dc as Graphics.Dc) as Void {
        var cx = dc.getWidth() / 2;
        var cy = (dc.getHeight() * 0.5f).toNumber();

        var elapsed = System.getTimer() - _animStartMs;
        if (elapsed < 0) {
            elapsed = 0;
        }

        var pulse = (elapsed.toFloat() / 1000.0f) * 3.5f;
        ErrorIcon.render(dc, cx, cy, pulse);
    }

    function renderStatic(dc as Graphics.Dc, props as Dictionary) as Void {
        var cx = dc.getWidth() / 2;
        var rawYRatio = props.get(:yRatio);
        var yRatio =
            rawYRatio instanceof Lang.Float ? rawYRatio as Float : 0.5f;
        var cy = (dc.getHeight() * yRatio).toNumber();
        var rawPulse = props.get(:pulse);
        var pulse = rawPulse instanceof Lang.Float ? rawPulse as Float : 0.0f;

        ErrorIcon.render(dc, cx, cy, pulse);
    }
}
