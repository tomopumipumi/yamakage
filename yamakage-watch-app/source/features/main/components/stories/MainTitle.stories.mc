import Toybox.Graphics;
import Toybox.Lang;
import Features.Main.Components.MainTitle;

(:story)
module MainTitleStories {
    function getMeta() as Dictionary {
        return {
            :title => "Features/Main/Components/MainTitle",
            :beforeRender => new Method(MainTitleStories, :drawTopBezelGuide)
        };
    }

    function getStories() as Array<Dictionary> {
        return (
            [
                {
                    :name => "Center (FONT_MEDIUM)",
                    :beforeRender => null,
                    :render => new Method(MainTitleStories, :renderTitle),
                    :props => { :yRatio => 0.5f }
                },
                {
                    :name => "Top Placement (Actual Layout)",
                    :render => new Method(MainTitleStories, :renderDefaultTitle)
                },
                {
                    :name => "Small Font (FONT_SMALL)",
                    :render => new Method(MainTitleStories, :renderTitle),
                    :props => { :font => Graphics.FONT_SMALL }
                }
            ] as Array<Dictionary>
        );
    }

    function drawTopBezelGuide(dc as Graphics.Dc) as Void {
        var w = dc.getWidth();
        var h = dc.getHeight();
        var cx = w / 2;
        var cy = h / 2;
        var minDim = w < h ? w : h;

        dc.setColor(0x30363d, Graphics.COLOR_TRANSPARENT);
        dc.drawCircle(cx, cy, minDim / 2 - 2);
        var y = (h * 0.18f).toNumber();
        dc.drawLine(0, y, w, y);
    }

    function renderDefaultTitle(dc as Graphics.Dc) as Void {
        renderTitle(dc, ({}) as Dictionary);
    }

    function renderTitle(dc as Graphics.Dc, props as Dictionary) as Void {
        var w = dc.getWidth();
        var h = dc.getHeight();
        var cx = w / 2;
        var rawYRatio = props.get(:yRatio);
        var yRatio =
            rawYRatio instanceof Lang.Float ? rawYRatio as Float : 0.18f;
        var font = props.hasKey(:font)
            ? props.get(:font) as Graphics.FontType
            : Graphics.FONT_MEDIUM;

        MainTitle.render(dc, cx, (h * yRatio).toNumber(), font);
    }
}
