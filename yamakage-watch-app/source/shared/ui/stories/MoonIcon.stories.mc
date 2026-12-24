import Toybox.Graphics;
import Toybox.Lang;
import Toybox.System;
import Shared.Ui.MoonIcon;

(:story)
module MoonIconStories {
    const DEFAULT_RADIUS = 36;

    var _animStartMs as Number = 0;

    function getMeta() as Dictionary {
        return {
            :title => "Shared/Ui/MoonIcon"
        };
    }

    function getStories() as Array<Dictionary> {
        return (
            [
                {
                    :name => "Animated (Phase Cycle)",
                    :setup => new Method(MoonIconStories, :setupAnimated),
                    :render => new Method(MoonIconStories, :renderAnimated),
                    :animate => 100,
                    :capture => { :skip => true }
                },
                {
                    :name => "New Moon (0%)",
                    :render => new Method(MoonIconStories, :renderStatic),
                    :props => {
                        :fraction => 0.0f,
                        :phase => 0.0f
                    }
                },
                {
                    :name => "Waxing Crescent (25%)",
                    :render => new Method(MoonIconStories, :renderStatic),
                    :props => {
                        :fraction => 0.25f,
                        :phase => 0.16f
                    }
                },
                {
                    :name => "First Quarter (50%)",
                    :render => new Method(MoonIconStories, :renderStatic),
                    :props => {
                        :fraction => 0.5f,
                        :phase => 0.25f
                    }
                },
                {
                    :name => "Full Moon (100%)",
                    :render => new Method(MoonIconStories, :renderStatic),
                    :props => {
                        :fraction => 1.0f,
                        :phase => 0.5f
                    }
                },
                {
                    :name => "Last Quarter (50%)",
                    :render => new Method(MoonIconStories, :renderStatic),
                    :props => {
                        :fraction => 0.5f,
                        :phase => 0.75f
                    }
                },
                {
                    :name => "Compact Icon (r=6)",
                    :render => new Method(MoonIconStories, :renderStatic),
                    :props => {
                        :fraction => 0.72f,
                        :phase => 0.35f,
                        :radius => 6
                    }
                }
            ] as Array<Dictionary>
        );
    }

    function setupAnimated() as Void {
        _animStartMs = System.getTimer();
    }

    function renderAnimated(dc as Graphics.Dc) as Void {
        var elapsed = System.getTimer() - _animStartMs;
        if (elapsed < 0) {
            elapsed = 0;
        }
        var phase = (elapsed % 6000).toFloat() / 6000.0f;
        var fraction = 1.0f - (phase * 2.0f - 1.0f).abs();

        MoonIcon.render(
            dc,
            dc.getWidth() / 2,
            dc.getHeight() / 2,
            fraction,
            phase,
            DEFAULT_RADIUS
        );
    }

    function renderStatic(dc as Graphics.Dc, props as Dictionary) as Void {
        var rawRadius = props.get(:radius);
        var radius =
            rawRadius instanceof Lang.Number
                ? rawRadius as Number
                : DEFAULT_RADIUS;

        MoonIcon.render(
            dc,
            dc.getWidth() / 2,
            dc.getHeight() / 2,
            props[:fraction] as Float,
            props[:phase] as Float,
            radius
        );
    }
}
