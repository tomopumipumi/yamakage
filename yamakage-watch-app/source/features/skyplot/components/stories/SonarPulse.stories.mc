import Toybox.Graphics;
import Toybox.Lang;
import Toybox.System;
import Feature.SkyPlot.Components.SonarPulse;

(:story)
module SkyPlotSonarPulseStories {
    const SPEED_RAD_PER_SEC = 3.5f;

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
                    :capture => { :skip => true },
                    :props => Graphics.COLOR_YELLOW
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
                    :capture => { :skip => true },
                    :props => Graphics.COLOR_LT_GRAY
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

    function renderAnimated(
        dc as Graphics.Dc,
        color as Graphics.ColorType
    ) as Void {
        var elapsed = System.getTimer() - _animStartMs;
        if (elapsed < 0) {
            elapsed = 0;
        }
        var pulsePhase = (elapsed.toFloat() / 1000.0f) * SPEED_RAD_PER_SEC;

        SonarPulse.render(
            dc,
            dc.getWidth() / 2,
            dc.getHeight() / 2,
            pulsePhase,
            color
        );
    }

    function renderStatic(dc as Graphics.Dc, props as Dictionary) as Void {
        SonarPulse.render(
            dc,
            dc.getWidth() / 2,
            dc.getHeight() / 2,
            props[:pulsePhase] as Float,
            props[:color] as Graphics.ColorType
        );
    }
}
