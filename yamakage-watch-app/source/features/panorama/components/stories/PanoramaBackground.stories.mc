import Toybox.Graphics;
import Toybox.Lang;
import Toybox.System;
import Features.Panorama.Components.PanoramaBackground;

(:story)
module PanoramaBackgroundStories {
    var _animStartMs as Number = 0;

    function getMeta() as Dictionary {
        return {
            :title => "Features/Panorama/Components/PanoramaBackground"
        };
    }

    function getStories() as Array<Dictionary> {
        return (
            [
                {
                    :name => "Daytime Clouds (mode = 0)",
                    :render => new Method(
                        PanoramaBackgroundStories,
                        :renderClouds
                    )
                },
                {
                    :name => "Night Stars - Static (mode = 1)",
                    :render => new Method(
                        PanoramaBackgroundStories,
                        :renderStarsStatic
                    )
                },
                {
                    :name => "Night Stars - Twinkling Animated",
                    :setup => new Method(
                        PanoramaBackgroundStories,
                        :setupAnimated
                    ),
                    :render => new Method(
                        PanoramaBackgroundStories,
                        :renderStarsAnimated
                    ),
                    :animate => 100,
                    :capture => { :skip => true }
                }
            ] as Array<Dictionary>
        );
    }

    function setupAnimated() as Void {
        _animStartMs = System.getTimer();
    }

    function renderClouds(dc as Graphics.Dc) as Void {
        var w = dc.getWidth();
        var h = dc.getHeight();
        var buffer =
            [
                (w * 0.25).toNumber(),
                (h * 0.28).toNumber(),
                0.3f,
                7,
                (w * 0.52).toNumber(),
                (h * 0.22).toNumber(),
                0.2f,
                9,
                (w * 0.72).toNumber(),
                (h * 0.38).toNumber(),
                0.25f,
                6
            ] as Array<Number or Float>;

        PanoramaBackground.render(dc, 0, buffer);
    }

    function renderStarsStatic(dc as Graphics.Dc) as Void {
        var w = dc.getWidth();
        var h = dc.getHeight();
        PanoramaBackground.render(dc, 1, createStars(w, h, 0.0f));
    }

    function renderStarsAnimated(dc as Graphics.Dc) as Void {
        var w = dc.getWidth();
        var h = dc.getHeight();
        var elapsed = System.getTimer() - _animStartMs;
        if (elapsed < 0) {
            elapsed = 0;
        }
        var phaseOffset = (elapsed.toFloat() / 1000.0f) * 2.5f;
        PanoramaBackground.render(dc, 1, createStars(w, h, phaseOffset));
    }

    function createStars(
        w as Number,
        h as Number,
        phaseOffset as Float
    ) as Array<Number or Float> {
        return (
            [
                (w * 0.2).toNumber(),
                (h * 0.25).toNumber(),
                1.5f + phaseOffset,
                (w * 0.35).toNumber(),
                (h * 0.18).toNumber(),
                0.4f + phaseOffset,
                (w * 0.5).toNumber(),
                (h * 0.3).toNumber(),
                -0.3f + phaseOffset,
                (w * 0.65).toNumber(),
                (h * 0.22).toNumber(),
                1.2f + phaseOffset,
                (w * 0.78).toNumber(),
                (h * 0.35).toNumber(),
                0.8f + phaseOffset,
                (w * 0.28).toNumber(),
                (h * 0.45).toNumber(),
                2.1f + phaseOffset,
                (w * 0.58).toNumber(),
                (h * 0.48).toNumber(),
                -0.1f + phaseOffset
            ] as Array<Number or Float>
        );
    }
}
