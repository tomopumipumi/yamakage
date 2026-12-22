import Toybox.Graphics;
import Toybox.Lang;
import Toybox.System;
import Shared.Ui.MoonIcon;

(:story)
module MoonIconStories {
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
                    :props => {
                        :radius => 36
                    }
                },
                {
                    :name => "New Moon (0%)",
                    :render => new Method(MoonIconStories, :renderStatic),
                    :props => {
                        :fraction => 0.0f,
                        :phase => 0.0f,
                        :radius => 36
                    }
                },
                {
                    :name => "Waxing Crescent (25%)",
                    :render => new Method(MoonIconStories, :renderStatic),
                    :props => {
                        :fraction => 0.25f,
                        :phase => 0.16f,
                        :radius => 36
                    }
                },
                {
                    :name => "First Quarter (50%)",
                    :render => new Method(MoonIconStories, :renderStatic),
                    :props => {
                        :fraction => 0.5f,
                        :phase => 0.25f,
                        :radius => 36
                    }
                },
                {
                    :name => "Full Moon (100%)",
                    :render => new Method(MoonIconStories, :renderStatic),
                    :props => {
                        :fraction => 1.0f,
                        :phase => 0.5f,
                        :radius => 36
                    }
                },
                {
                    :name => "Last Quarter (50%)",
                    :render => new Method(MoonIconStories, :renderStatic),
                    :props => {
                        :fraction => 0.5f,
                        :phase => 0.75f,
                        :radius => 36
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

    function renderAnimated(dc as Graphics.Dc, props as Dictionary) as Void {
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
            props[:radius] as Number
        );
    }

    function renderStatic(dc as Graphics.Dc, props as Dictionary) as Void {
        MoonIcon.render(
            dc,
            dc.getWidth() / 2,
            dc.getHeight() / 2,
            props[:fraction] as Float,
            props[:phase] as Float,
            props[:radius] as Number
        );
    }
}
