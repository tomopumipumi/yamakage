import Toybox.Graphics;
import Toybox.Lang;
import Toybox.System;
import Feature.SkyPlot.Components.SonarPulse;

(:story)
module SkyPlotSonarPulseStories {
    var _animStartMs as Number = 0;

    function getMeta() as Dictionary {
        return {
            :title => "Features/SkyPlot/Components/SonarPulse"
        };
    }

    function getStories() as Array<Dictionary> {
        return (
            [
                {
                    :name => "Animated - Sun (Yellow)",
                    :setup => new Method(
                        SkyPlotSonarPulseStories,
                        :setupAnimated
                    ),
                    :render => new Method(
                        SkyPlotSonarPulseStories,
                        :renderAnimated
                    ),
                    :animate => 80,
                    :props => {
                        :color => Graphics.COLOR_YELLOW,
                        :speedRadPerSec => 3.5f
                    }
                },
                {
                    :name => "Animated - Moon (Light Gray)",
                    :setup => new Method(
                        SkyPlotSonarPulseStories,
                        :setupAnimated
                    ),
                    :render => new Method(
                        SkyPlotSonarPulseStories,
                        :renderAnimated
                    ),
                    :animate => 80,
                    :props => {
                        :color => Graphics.COLOR_LT_GRAY,
                        :speedRadPerSec => 3.5f
                    }
                },
                {
                    :name => "Static - Expanded (r=14)",
                    :render => new Method(
                        SkyPlotSonarPulseStories,
                        :renderStatic
                    ),
                    :props => {
                        :color => Graphics.COLOR_YELLOW,
                        :pulsePhase => 1.5708f
                    }
                },
                {
                    :name => "Static - Contracted (r=6)",
                    :render => new Method(
                        SkyPlotSonarPulseStories,
                        :renderStatic
                    ),
                    :props => {
                        :color => Graphics.COLOR_LT_GRAY,
                        :pulsePhase => 4.7124f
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
        var cy = dc.getHeight() / 2;
        var speedRadPerSec = props[:speedRadPerSec] as Float;

        var elapsed = System.getTimer() - _animStartMs;
        if (elapsed < 0) {
            elapsed = 0;
        }
        var pulsePhase = (elapsed.toFloat() / 1000.0f) * speedRadPerSec;

        SonarPulse.render(
            dc,
            cx,
            cy,
            pulsePhase,
            props[:color] as Graphics.ColorType
        );
    }

    function renderStatic(dc as Graphics.Dc, props as Dictionary) as Void {
        var cx = dc.getWidth() / 2;
        var cy = dc.getHeight() / 2;

        SonarPulse.render(
            dc,
            cx,
            cy,
            props[:pulsePhase] as Float,
            props[:color] as Graphics.ColorType
        );
    }
}
