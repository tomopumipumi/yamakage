import Toybox.Graphics;
import Toybox.Lang;
import Features.Details.Components.DetailsRow;
import Features.Details.Components.DetailsSeparators;
import Shared.Icons;

(:story)
module DetailsRowStories {
    function getMeta() as Dictionary {
        return {
            :title => "Features/Details/Components/DetailsRow",
            :beforeRender => new Method(DetailsRowStories, :drawRowBackdrop)
        };
    }

    function getStories() as Array<Dictionary> {
        return (
            [
                {
                    :name => "Sunrise",
                    :render => new Method(DetailsRowStories, :renderRow),
                    :props => {
                        :label => "SUNRISE",
                        :value => "05:42",
                        :accentColor => Graphics.COLOR_YELLOW,
                        :iconText => Icons.ICON_SUNRISE
                    }
                },
                {
                    :name => "Sunset",
                    :render => new Method(DetailsRowStories, :renderRow),
                    :props => {
                        :label => "SUNSET",
                        :value => "18:24",
                        :accentColor => Graphics.COLOR_PURPLE,
                        :iconText => Icons.ICON_SUNSET
                    }
                },
                {
                    :name => "Heading (Elevation)",
                    :render => new Method(DetailsRowStories, :renderRow),
                    :props => {
                        :label => "HEADING",
                        :value => "142° / 12.5°",
                        :accentColor => Graphics.COLOR_GREEN,
                        :iconText => Icons.ICON_ELEVATION_ANGLE
                    }
                },
                {
                    :name => "Moonrise",
                    :render => new Method(DetailsRowStories, :renderRow),
                    :props => {
                        :label => "MOONRISE",
                        :value => "21:08",
                        :accentColor => Graphics.COLOR_WHITE,
                        :iconText => Icons.ICON_MOONRISE
                    }
                },
                {
                    :name => "Long Value Overflow Check",
                    :render => new Method(DetailsRowStories, :renderRow),
                    :props => {
                        :label => "HEADING",
                        :value => "359° NNW (+18.5°)",
                        :accentColor => Graphics.COLOR_GREEN,
                        :iconText => Icons.ICON_ELEVATION_ANGLE
                    }
                }
            ] as Array<Dictionary>
        );
    }

    function drawRowBackdrop(dc as Graphics.Dc) as Void {
        DetailsSeparators.render(dc, dc.getWidth(), dc.getHeight(), 3);
    }

    function renderRow(dc as Graphics.Dc, props as Dictionary) as Void {
        var w = dc.getWidth();
        var h = dc.getHeight();
        var rawYRatio = props.get(:yRatio);
        var yRatio =
            rawYRatio instanceof Lang.Float ? rawYRatio as Float : 0.5f;

        var centerY = (h * yRatio).toNumber();
        var layoutCtx = [
            w,
            Graphics.FONT_XTINY,
            Graphics.FONT_SMALL,
            Graphics.FONT_MEDIUM
        ];

        DetailsRow.render(
            dc,
            centerY,
            props[:label] as String,
            props[:value] as String,
            props[:accentColor] as Graphics.ColorType,
            props[:iconText] as String,
            layoutCtx
        );
    }
}
