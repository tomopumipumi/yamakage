import Toybox.Graphics;
import Toybox.Lang;
import Features.Details.Components.DetailsMoonRow;

(:story)
module DetailsMoonRowStories {
    function getMeta() as Dictionary {
        return {
            :title => "Features/Details/Components/DetailsMoonRow"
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
                        :yRatio => 0.5f,
                        :label => "ILLUM",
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
                        :yRatio => 0.5f,
                        :label => "ILLUM",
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
                        :yRatio => 0.5f,
                        :label => "ILLUM",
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
                        :yRatio => 0.5f,
                        :label => "ILLUM",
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
                    :props => {
                        :yRatio => 0.8f,
                        :label => "ILLUM",
                        :value => "78%",
                        :fraction => 0.78f,
                        :phase => 0.35f
                    }
                }
            ] as Array<Dictionary>
        );
    }

    function renderMoonRow(dc as Graphics.Dc, props as Dictionary) as Void {
        var w = dc.getWidth();
        var h = dc.getHeight();
        var centerY = (h * (props[:yRatio] as Float)).toNumber();
        var layoutCtx = [w, Graphics.FONT_XTINY, Graphics.FONT_SMALL];

        DetailsMoonRow.render(
            dc,
            centerY,
            props[:label] as String,
            props[:value] as String,
            Graphics.COLOR_BLUE,
            props[:fraction] as Float,
            props[:phase] as Float,
            layoutCtx
        );
    }
}
