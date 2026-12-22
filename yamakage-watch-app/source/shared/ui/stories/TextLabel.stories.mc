import Toybox.Graphics;
import Toybox.Lang;
import Shared.Ui.TextLabel;

(:story)
module TextLabelStories {
    function getMeta() as Dictionary {
        return {
            :title => "Shared/Ui/TextLabel"
        };
    }

    function getStories() as Array<Dictionary> {
        return (
            [
                {
                    :name => "Medium (Default)",
                    :render => new Method(TextLabelStories, :renderLabel),
                    :props => {
                        :text => "YAMAKAGE",
                        :font => Graphics.FONT_MEDIUM
                    }
                },
                {
                    :name => "Small",
                    :render => new Method(TextLabelStories, :renderLabel),
                    :props => {
                        :text => "05:42 / 18:24",
                        :font => Graphics.FONT_SMALL
                    }
                },
                {
                    :name => "Extra Tiny",
                    :render => new Method(TextLabelStories, :renderLabel),
                    :props => {
                        :text => "GPS: READY",
                        :font => Graphics.FONT_XTINY
                    }
                }
            ] as Array<Dictionary>
        );
    }

    function renderLabel(dc as Graphics.Dc, props as Dictionary) as Void {
        TextLabel.render(
            dc,
            props[:text] as String,
            dc.getWidth() / 2,
            dc.getHeight() / 2,
            props[:font] as Graphics.FontType
        );
    }
}
