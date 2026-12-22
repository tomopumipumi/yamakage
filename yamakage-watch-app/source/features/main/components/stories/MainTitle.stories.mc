import Toybox.Graphics;
import Toybox.Lang;
import Features.Main.Components.MainTitle;

(:story)
module MainTitleStories {
    function getMeta() as Dictionary {
        return {
            :title => "Features/Main/Components/MainTitle"
        };
    }

    function getStories() as Array<Dictionary> {
        return (
            [
                {
                    :name => "Center (FONT_MEDIUM)",
                    :render => new Method(MainTitleStories, :renderTitle),
                    :props => {
                        :yRatio => 0.5f,
                        :font => Graphics.FONT_MEDIUM
                    }
                },
                {
                    :name => "Top Placement (Actual Layout)",
                    :render => new Method(MainTitleStories, :renderTitle),
                    :props => {
                        :yRatio => 0.18f,
                        :font => Graphics.FONT_MEDIUM
                    }
                },
                {
                    :name => "Small Font (FONT_SMALL)",
                    :render => new Method(MainTitleStories, :renderTitle),
                    :props => {
                        :yRatio => 0.18f,
                        :font => Graphics.FONT_SMALL
                    }
                }
            ] as Array<Dictionary>
        );
    }

    function renderTitle(dc as Graphics.Dc, props as Dictionary) as Void {
        var w = dc.getWidth();
        var h = dc.getHeight();
        var cx = w / 2;
        var y = (h * (props[:yRatio] as Float)).toNumber();
        var font = props[:font] as Graphics.FontType;

        MainTitle.render(dc, cx, y, font);
    }
}
