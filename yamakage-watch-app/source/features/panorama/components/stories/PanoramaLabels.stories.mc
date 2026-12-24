import Toybox.Graphics;
import Toybox.Lang;
import Toybox.System;
import Features.Panorama.Components.PanoramaGrid;
import Features.Panorama.Components.PanoramaLabels;

(:story)
module PanoramaLabelsStories {
    const SWEEP_DEG_PER_SEC = 45.0f;

    var _animStartMs as Number = 0;

    function getMeta() as Dictionary {
        return {
            :title => "Features/Panorama/Components/PanoramaLabels",
            :beforeRender => new Method(
                PanoramaLabelsStories,
                :drawGridBackdrop
            )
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
                    :capture => { :skip => true }
                },
                {
                    :name => "Facing North (0°)",
                    :render => new Method(PanoramaLabelsStories, :renderStatic),
                    :props => 0.0f
                },
                {
                    :name => "Facing East (90°)",
                    :render => new Method(PanoramaLabelsStories, :renderStatic),
                    :props => 90.0f
                },
                {
                    :name => "Facing South (180°)",
                    :render => new Method(PanoramaLabelsStories, :renderStatic),
                    :props => 180.0f
                },
                {
                    :name => "Facing West (270°)",
                    :render => new Method(PanoramaLabelsStories, :renderStatic),
                    :props => 270.0f
                },
                {
                    :name => "Facing Northeast (45°)",
                    :render => new Method(PanoramaLabelsStories, :renderStatic),
                    :props => 45.0f
                }
            ] as Array<Dictionary>
        );
    }

    function setupAnimated() as Void {
        _animStartMs = System.getTimer();
    }

    function drawGridBackdrop(dc as Graphics.Dc) as Void {
        PanoramaGrid.render(dc, dc.getWidth(), dc.getHeight());
    }

    function renderAnimated(dc as Graphics.Dc) as Void {
        var w = dc.getWidth();
        var h = dc.getHeight();

        var elapsed = System.getTimer() - _animStartMs;
        if (elapsed < 0) {
            elapsed = 0;
        }
        var rawDeg = (elapsed.toFloat() / 1000.0f) * SWEEP_DEG_PER_SEC;
        var heading = rawDeg - (rawDeg / 360.0f).toNumber().toFloat() * 360.0f;

        PanoramaLabels.render(dc, heading, w, h, w / 2);
    }

    function renderStatic(dc as Graphics.Dc, heading as Float) as Void {
        var w = dc.getWidth();
        var h = dc.getHeight();
        PanoramaLabels.render(dc, heading, w, h, w / 2);
    }
}
