import Toybox.Graphics;
import Toybox.Lang;
import Toybox.Math;
import Toybox.System;
import Features.Radar.Components.RadarGrid;
import Features.Radar.Components.RadarSonarPulse;

(:story)
module RadarSonarPulseStories {
    var _animStartMs as Number = 0;

    function getMeta() as Dictionary {
        return {
            :title => "Features/Radar/Components/RadarSonarPulse"
        };
    }

    function getStories() as Array<Dictionary> {
        return (
            [
                {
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
                    :props => {
                        :cycleMs => 3000,
                        :showGrid => true
                    }
                },
                {
                    :name => "Static - Phase 0.15 (Inner Green)",
                    :render => new Method(
                        RadarSonarPulseStories,
                        :renderStatic
                    ),
                    :props => {
                        :progress => 0.15f,
                        :showGrid => true
                    }
                },
                {
                    :name => "Static - Phase 0.35 (Mid Green)",
                    :render => new Method(
                        RadarSonarPulseStories,
                        :renderStatic
                    ),
                    :props => {
                        :progress => 0.35f,
                        :showGrid => true
                    }
                },
                {
                    :name => "Static - Phase 0.70 (Outer Gray)",
                    :render => new Method(
                        RadarSonarPulseStories,
                        :renderStatic
                    ),
                    :props => {
                        :progress => 0.7f,
                        :showGrid => false
                    }
                }
            ] as Array<Dictionary>
        );
    }

    function setupAnimated() as Void {
        _animStartMs = System.getTimer();
    }

    function renderAnimated(dc as Graphics.Dc, props as Dictionary) as Void {
        var cycleMs = props[:cycleMs] as Number;
        var elapsed = System.getTimer() - _animStartMs;
        if (elapsed < 0) {
            elapsed = 0;
        }
        var progress = (elapsed % cycleMs).toFloat() / cycleMs.toFloat();
        drawSonar(dc, progress, props[:showGrid] as Boolean);
    }

    function renderStatic(dc as Graphics.Dc, props as Dictionary) as Void {
        drawSonar(dc, props[:progress] as Float, props[:showGrid] as Boolean);
    }

    function drawSonar(
        dc as Graphics.Dc,
        progress as Float,
        showGrid as Boolean
    ) as Void {
        var w = dc.getWidth();
        var h = dc.getHeight();
        var cx = w / 2;
        var cy = h / 2;
        var minDim = w < h ? w : h;
        var radius = (minDim * 0.36f).toFloat();

        if (showGrid) {
            RadarGrid.render(dc, cx, cy, radius, Graphics.FONT_XTINY);
        }

        var sweepAngle = (progress * Math.PI * 2.0).toFloat();
        RadarSonarPulse.render(dc, cx, cy, radius, sweepAngle);
    }
}
