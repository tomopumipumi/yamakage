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
                    :props => {
                        :label => "Animation",
                        :isOn => true,
                        :isSelected => true
                    }
                },
                {
                    :name => "ON (Unselected)",
                    :render => new Method(ToggleStories, :renderToggle),
                    :props => {
                        :label => "Animation",
                        :isOn => true,
                        :isSelected => false
                    }
                },
                {
                    :name => "OFF (Selected)",
                    :render => new Method(ToggleStories, :renderToggle),
                    :props => {
                        :label => "Alert",
                        :isOn => false,
                        :isSelected => true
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
                    :props => {
                        :label => "Background Sparkle Animation",
                        :isOn => true,
                        :isSelected => true
                    }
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

        Toggle.render(
            dc,
            rowX,
            rowY,
            rowW,
            rowH,
            props[:label] as String,
            props[:isOn] as Boolean,
            props[:isSelected] as Boolean
        );
    }
}
