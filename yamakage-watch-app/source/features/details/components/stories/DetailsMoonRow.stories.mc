import Toybox.Graphics;
import Toybox.Lang;
import Features.Details.Components.DetailsMoonRow;
import Features.Details.Components.DetailsSeparators;

(:story)
module DetailsMoonRowStories {
    function getMeta() as Dictionary {
        return {
            :title => "Features/Details/Components/DetailsMoonRow",
            :beforeRender => new Method(
                DetailsMoonRowStories,
                :drawCenterBackdrop
            )
        };
    }

    function getStories() as Array<Dictionary> {
        return (
            [
                {
                    :name => "New Moon (0%)",
                    :render => new Method(
                        DetailsMoonRowStories,
                        :renderMoonRow
                    ),
                    :props => {
                        :value => "0%",
                        :fraction => 0.0f,
                        :phase => 0.0f
                    }
                },
                {
                    :name => "First Quarter (50%)",
                    :render => new Method(
                        DetailsMoonRowStories,
                        :renderMoonRow
                    ),
                    :props => {
                        :value => "50%",
                        :fraction => 0.5f,
                        :phase => 0.25f
                    }
                },
                {
                    :name => "Full Moon (100%)",
                    :render => new Method(
                        DetailsMoonRowStories,
                        :renderMoonRow
                    ),
                    :props => {
                        :value => "100%",
                        :fraction => 1.0f,
                        :phase => 0.5f
                    }
                },
                {
                    :name => "Last Quarter (50%)",
                    :render => new Method(
                        DetailsMoonRowStories,
                        :renderMoonRow
                    ),
                    :props => {
                        :value => "50%",
                        :fraction => 0.5f,
                        :phase => 0.75f
                    }
                },
                {
                    :name => "Bottom Placement (Actual y=0.8)",
                    :render => new Method(
                        DetailsMoonRowStories,
                        :renderMoonRow
                    ),
                    :beforeRender => new Method(
                        DetailsMoonRowStories,
                        :drawMoonModeBackdrop
                    ),
                    :props => {
                        :yRatio => 0.8f,
                        :value => "78%",
                        :fraction => 0.78f,
                        :phase => 0.35f
                    }
                }
            ] as Array<Dictionary>
        );
    }

    function drawCenterBackdrop(dc as Graphics.Dc) as Void {
        DetailsSeparators.render(dc, dc.getWidth(), dc.getHeight(), 3);
    }

    function drawMoonModeBackdrop(dc as Graphics.Dc) as Void {
        DetailsSeparators.render(dc, dc.getWidth(), dc.getHeight(), 4);
    }

    function renderMoonRow(dc as Graphics.Dc, props as Dictionary) as Void {
        var w = dc.getWidth();
        var h = dc.getHeight();
        var rawYRatio = props.get(:yRatio);
        var yRatio =
            rawYRatio instanceof Lang.Float ? rawYRatio as Float : 0.5f;
        var rawLabel = props.get(:label);
        var label =
            rawLabel instanceof Lang.String ? rawLabel as String : "ILLUM";

        var centerY = (h * yRatio).toNumber();
        var layoutCtx = [w, Graphics.FONT_XTINY, Graphics.FONT_SMALL];

        DetailsMoonRow.render(
            dc,
            centerY,
            label,
            props[:value] as String,
            Graphics.COLOR_BLUE,
            props[:fraction] as Float,
            props[:phase] as Float,
            layoutCtx
        );
    }
}
