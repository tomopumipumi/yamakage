import Toybox.Graphics;
import Toybox.Lang;
import Toybox.System;
import Features.Main.Components.MainSunAnimation;
import Shared.Core.Enums.TargetMode;

(:story)
module MainSunAnimationStories {
    var _animStartMs as Number = 0;
    var _sparkleBuffer as Array?;

    function getMeta() as Dictionary {
        return {
            :title => "Features/Main/Components/MainSunAnimation"
        };
    }

    function getStories() as Array<Dictionary> {
        return (
            [
                {
                    :name => "Sun - Animated",
                    :setup => new Method(
                        MainSunAnimationStories,
                        :setupAnimated
                    ),
                    :render => new Method(
                        MainSunAnimationStories,
                        :renderAnimated
                    ),
                    :teardown => new Method(
                        MainSunAnimationStories,
                        :teardownAnimated
                    ),
                    :animate => 80,
                    :capture => { :skip => true },
                    :props => { :mode => TargetMode.SUN }
                },
                {
                    :name => "Moon - Animated",
                    :setup => new Method(
                        MainSunAnimationStories,
                        :setupAnimated
                    ),
                    :render => new Method(
                        MainSunAnimationStories,
                        :renderAnimated
                    ),
                    :teardown => new Method(
                        MainSunAnimationStories,
                        :teardownAnimated
                    ),
                    :animate => 80,
                    :capture => { :skip => true },
                    :props => { :mode => TargetMode.MOON }
                },
                {
                    :name => "Sun - Peak (Static 0.5)",
                    :render => new Method(
                        MainSunAnimationStories,
                        :renderStatic
                    ),
                    :props => {
                        :mode => TargetMode.SUN,
                        :progress => 0.5f
                    }
                },
                {
                    :name => "Moon - Static (Sparkle OFF)",
                    :render => new Method(
                        MainSunAnimationStories,
                        :renderStatic
                    ),
                    :props => {
                        :mode => TargetMode.MOON,
                        :isAnimOn => false,
                        :progress => 0.35f
                    }
                }
            ] as Array<Dictionary>
        );
    }

    function setupAnimated() as Void {
        _animStartMs = System.getTimer();
        _sparkleBuffer = createMockSparkleBuffer();
    }

    function teardownAnimated() as Void {
        _sparkleBuffer = null;
    }

    function renderAnimated(dc as Graphics.Dc, props as Dictionary) as Void {
        var w = dc.getWidth();
        var h = dc.getHeight();
        var cx = w / 2;
        var mode = props[:mode] as Number;
        var rawAnimOn = props.get(:isAnimOn);
        var isAnimOn =
            rawAnimOn instanceof Lang.Boolean ? rawAnimOn as Boolean : true;
        var rawStep = props.get(:step);
        var step = rawStep instanceof Lang.Float ? rawStep as Float : 0.01f;
        var rawInterval = props.get(:intervalMs);
        var intervalMs =
            rawInterval instanceof Lang.Number ? rawInterval as Number : 80;

        var elapsed = System.getTimer() - _animStartMs;
        if (elapsed < 0) {
            elapsed = 0;
        }

        var progress = 0.0f;
        if (intervalMs > 0) {
            var rawProgress = (elapsed.toFloat() / intervalMs.toFloat()) * step;
            progress = rawProgress - rawProgress.toNumber().toFloat();
        }

        var sparkleBuffer = isAnimOn ? _sparkleBuffer : null;
        MainSunAnimation.render(
            dc,
            progress,
            w,
            h,
            cx,
            mode,
            isAnimOn,
            sparkleBuffer
        );
    }

    function renderStatic(dc as Graphics.Dc, props as Dictionary) as Void {
        var w = dc.getWidth();
        var h = dc.getHeight();
        var cx = w / 2;
        var mode = props[:mode] as Number;
        var rawAnimOn = props.get(:isAnimOn);
        var isAnimOn =
            rawAnimOn instanceof Lang.Boolean ? rawAnimOn as Boolean : true;
        var rawProgress = props.get(:progress);
        var progress =
            rawProgress instanceof Lang.Float ? rawProgress as Float : 0.5f;
        var sparkleBuffer = isAnimOn ? createMockSparkleBuffer() : null;

        MainSunAnimation.render(
            dc,
            progress,
            w,
            h,
            cx,
            mode,
            isAnimOn,
            sparkleBuffer
        );
    }

    function createMockSparkleBuffer() as Array {
        var size = 15 * 3;
        var buf = new [size];
        for (var i = 0; i < size; i++) {
            buf[i] = 0.0f;
        }
        return buf;
    }
}
