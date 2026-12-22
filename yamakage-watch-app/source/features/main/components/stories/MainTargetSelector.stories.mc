import Toybox.Graphics;
import Toybox.Lang;
import Features.Main.Components.MainTargetSelector;
import Shared.Core.Enums.TargetMode;

(:story)
module MainTargetSelectorStories {
    function getMeta() as Dictionary {
        return {
            :title => "Features/Main/Components/MainTargetSelector"
        };
    }

    function getStories() as Array<Dictionary> {
        return (
            [
                {
                    :name => "Sun Mode",
                    :render => new Method(
                        MainTargetSelectorStories,
                        :renderSelector
                    ),
                    :props => {
                        :mode => TargetMode.SUN,
                        :yRatio => 0.5f
                    }
                },
                {
                    :name => "Moon Mode",
                    :render => new Method(
                        MainTargetSelectorStories,
                        :renderSelector
                    ),
                    :props => {
                        :mode => TargetMode.MOON,
                        :yRatio => 0.5f
                    }
                }
            ] as Array<Dictionary>
        );
    }

    function renderSelector(dc as Graphics.Dc, props as Dictionary) as Void {
        var cx = dc.getWidth() / 2;
        var y = (dc.getHeight() * (props[:yRatio] as Float)).toNumber();
        var mode = props[:mode] as Number;

        MainTargetSelector.render(dc, cx, y, mode);
    }
}
