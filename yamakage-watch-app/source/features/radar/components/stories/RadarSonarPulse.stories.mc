import Toybox.Graphics;
import Toybox.Lang;
import Toybox.Math;
import Toybox.System;
import Features.Radar.Components.RadarGrid;
import Features.Radar.Components.RadarSonarPulse;

(:story)
module RadarSonarPulseStories {
    const RADIUS_RATIO = 0.36f;
    const CYCLE_MS = 3000;

    var _animStartMs as Number = 0;

    function getMeta() as Dictionary {
        return {
            :title => "Features/Radar/Components/RadarSonarPulse",
            :beforeRender => new Method(
                RadarSonarPulseStories,
                :drawGridBackdrop
            )
        };
    }

    function getStories() as Array<Dictionary> {
        return (
            [
                {
                    // Skip unstable ripple frames in capture (still available in dev)
                    :name => "Animated (Sonar Ripple)",
                    :setup => new Method(
                        RadarSonarPulseStories,
                        :setupAnimated
                    ),
                    :render => new Method(
                        RadarSonarPulseStories,
                        :renderAnimated
                    ),
                    :animate => 80,
                    :capture => { :skip => true }
                },
                {
                    :name => "Static - Phase 0.15 (Inner Green)",
                    :render => new Method(
                        RadarSonarPulseStories,
                        :renderStatic
                    ),
                    :props => 0.15f
                },
                {
                    :name => "Static - Phase 0.35 (Mid Green)",
                    :render => new Method(
                        RadarSonarPulseStories,
                        :renderStatic
                    ),
                    :props => 0.35f
                },
                {
                    // Disable grid underlay to inspect outer gray ring contrast
                    :name => "Static - Phase 0.70 (Outer Gray)",
                    :beforeRender => null,
                    :render => new Method(
                        RadarSonarPulseStories,
                        :renderStatic
                    ),
                    :props => 0.7f
                }
            ] as Array<Dictionary>
        );
    }

    function setupAnimated() as Void {
        _animStartMs = System.getTimer();
    }

    function drawGridBackdrop(dc as Graphics.Dc) as Void {
        var w = dc.getWidth();
        var h = dc.getHeight();
        var minDim = w < h ? w : h;
        var radius = (minDim * RADIUS_RATIO).toFloat();

        RadarGrid.render(dc, w / 2, h / 2, radius, Graphics.FONT_XTINY);
    }

    function renderAnimated(dc as Graphics.Dc) as Void {
        var elapsed = System.getTimer() - _animStartMs;
        if (elapsed < 0) {
            elapsed = 0;
        }
        var progress = (elapsed % CYCLE_MS).toFloat() / CYCLE_MS.toFloat();
        drawSonar(dc, progress);
    }

    function renderStatic(dc as Graphics.Dc, progress as Float) as Void {
        drawSonar(dc, progress);
    }

    function drawSonar(dc as Graphics.Dc, progress as Float) as Void {
        var w = dc.getWidth();
        var h = dc.getHeight();
        var minDim = w < h ? w : h;
        var radius = (minDim * RADIUS_RATIO).toFloat();
        var sweepAngle = (progress * Math.PI * 2.0).toFloat();

        RadarSonarPulse.render(dc, w / 2, h / 2, radius, sweepAngle);
    }
}
