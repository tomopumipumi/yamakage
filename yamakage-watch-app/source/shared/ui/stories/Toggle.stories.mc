import Toybox.Graphics;
import Toybox.Lang;
import Shared.Ui.Toggle;

(:story)
module ToggleStories {
    function getMeta() as Dictionary {
        return {
            :title => "Shared/Ui/Toggle"
        };
    }

    function getStories() as Array<Dictionary> {
        return (
            [
                {
                    :name => "ON (Selected)",
                    :render => new Method(ToggleStories, :renderToggle),
                    :props => { :label => "Animation" }
                },
                {
                    :name => "ON (Unselected)",
                    :render => new Method(ToggleStories, :renderToggle),
                    :props => {
                        :label => "Animation",
                        :isSelected => false
                    }
                },
                {
                    :name => "OFF (Selected)",
                    :render => new Method(ToggleStories, :renderToggle),
                    :props => {
                        :label => "Alert",
                        :isOn => false
                    }
                },
                {
                    :name => "OFF (Unselected)",
                    :render => new Method(ToggleStories, :renderToggle),
                    :props => {
                        :label => "Alert",
                        :isOn => false,
                        :isSelected => false
                    }
                },
                {
                    :name => "Long Label (Overflow Check)",
                    :render => new Method(ToggleStories, :renderToggle),
                    :props => { :label => "Background Sparkle Animation" }
                }
            ] as Array<Dictionary>
        );
    }

    function renderToggle(dc as Graphics.Dc, props as Dictionary) as Void {
        var w = dc.getWidth();
        var h = dc.getHeight();
        var rowW = (w * 0.78).toNumber();
        var rowH = 44;
        var rowX = (w - rowW) / 2;
        var rowY = (h - rowH) / 2;

        var rawIsOn = props.get(:isOn);
        var isOn = rawIsOn instanceof Lang.Boolean ? rawIsOn as Boolean : true;
        var rawIsSelected = props.get(:isSelected);
        var isSelected =
            rawIsSelected instanceof Lang.Boolean
                ? rawIsSelected as Boolean
                : true;

        Toggle.render(
            dc,
            rowX,
            rowY,
            rowW,
            rowH,
            props[:label] as String,
            isOn,
            isSelected
        );
    }
}
