import Toybox.Graphics;
import Toybox.Lang;
import Toybox.System;
import Features.Panorama.Components.PanoramaLabels;

(:story)
module PanoramaLabelsStories {
    var _animStartMs as Number = 0;

    function getMeta() as Dictionary {
        return {
            :title => "Features/Panorama/Components/PanoramaLabels"
        };
    }

    function getStories() as Array<Dictionary> {
        return (
            [
                {
                    :name => "Animated (360° Compass Sweep)",
                    :setup => new Method(PanoramaLabelsStories, :setupAnimated),
                    :render => new Method(
                        PanoramaLabelsStories,
                        :renderAnimated
                    ),
                    :animate => 80,
                    :props => {
                        :degPerSec => 45.0f
                    }
                },
                {
                    :name => "Facing North (0°)",
                    :render => new Method(PanoramaLabelsStories, :renderStatic),
                    :props => {
                        :heading => 0.0f
                    }
                },
                {
                    :name => "Facing East (90°)",
                    :render => new Method(PanoramaLabelsStories, :renderStatic),
                    :props => {
                        :heading => 90.0f
                    }
                },
                {
                    :name => "Facing South (180°)",
                    :render => new Method(PanoramaLabelsStories, :renderStatic),
                    :props => {
                        :heading => 180.0f
                    }
                },
                {
                    :name => "Facing West (270°)",
                    :render => new Method(PanoramaLabelsStories, :renderStatic),
                    :props => {
                        :heading => 270.0f
                    }
                },
                {
                    :name => "Facing Northeast (45°)",
                    :render => new Method(PanoramaLabelsStories, :renderStatic),
                    :props => {
                        :heading => 45.0f
                    }
                }
            ] as Array<Dictionary>
        );
    }

    function setupAnimated() as Void {
        _animStartMs = System.getTimer();
    }

    function renderAnimated(dc as Graphics.Dc, props as Dictionary) as Void {
        var w = dc.getWidth();
        var h = dc.getHeight();
        var degPerSec = props[:degPerSec] as Float;

        var elapsed = System.getTimer() - _animStartMs;
        if (elapsed < 0) {
            elapsed = 0;
        }
        var rawDeg = (elapsed.toFloat() / 1000.0f) * degPerSec;
        var heading = rawDeg - (rawDeg / 360.0f).toNumber().toFloat() * 360.0f;

        PanoramaLabels.render(dc, heading, w, h, w / 2);
    }

    function renderStatic(dc as Graphics.Dc, props as Dictionary) as Void {
        var w = dc.getWidth();
        var h = dc.getHeight();
        var heading = props[:heading] as Float;

        PanoramaLabels.render(dc, heading, w, h, w / 2);
    }
}
