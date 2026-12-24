import Toybox.Graphics;
import Toybox.Lang;
import Features.Main.Components.MainTargetSelector;
import Shared.Core.Enums.TargetMode;

(:story)
module MainTargetSelectorStories {
    const CENTER_Y_RATIO = 0.5f;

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
                    :props => TargetMode.SUN
                },
                {
                    :name => "Moon Mode",
                    :render => new Method(
                        MainTargetSelectorStories,
                        :renderSelector
                    ),
                    :props => TargetMode.MOON
                }
            ] as Array<Dictionary>
        );
    }

    function renderSelector(dc as Graphics.Dc, mode as Number) as Void {
        var cx = dc.getWidth() / 2;
        var y = (dc.getHeight() * CENTER_Y_RATIO).toNumber();

        MainTargetSelector.render(dc, cx, y, mode);
    }
}
