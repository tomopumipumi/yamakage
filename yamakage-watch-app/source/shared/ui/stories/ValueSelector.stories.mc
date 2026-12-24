import Toybox.Graphics;
import Toybox.Lang;
import Shared.Ui.ValueSelector;

(:story)
module ValueSelectorStories {
    function getMeta() as Dictionary {
        return {
            :title => "Shared/Ui/ValueSelector"
        };
    }

    function getStories() as Array<Dictionary> {
        return (
            [
                {
                    :name => "Selected",
                    :render => new Method(
                        ValueSelectorStories,
                        :renderSelector
                    ),
                    :props => {
                        :label => "Distance",
                        :valueText => "km"
                    }
                },
                {
                    :name => "Unselected",
                    :render => new Method(
                        ValueSelectorStories,
                        :renderSelector
                    ),
                    :props => {
                        :label => "Distance",
                        :valueText => "mi",
                        :isSelected => false
                    }
                },
                {
                    :name => "Long Label & Value",
                    :render => new Method(
                        ValueSelectorStories,
                        :renderSelector
                    ),
                    :props => {
                        :label => "Elevation Display Format",
                        :valueText => "Degrees & Min"
                    }
                }
            ] as Array<Dictionary>
        );
    }

    function renderSelector(dc as Graphics.Dc, props as Dictionary) as Void {
        var w = dc.getWidth();
        var h = dc.getHeight();
        var rowW = (w * 0.78).toNumber();
        var rowH = 44;
        var rowX = (w - rowW) / 2;
        var rowY = (h - rowH) / 2;

        var rawIsSelected = props.get(:isSelected);
        var isSelected =
            rawIsSelected instanceof Lang.Boolean
                ? rawIsSelected as Boolean
                : true;

        ValueSelector.render(
            dc,
            rowX,
            rowY,
            rowW,
            rowH,
            props[:label] as String,
            props[:valueText] as String,
            isSelected
        );
    }
}
