import Toybox.Graphics;
import Toybox.Lang;
import Shared.Ui.Button;

(:story)
module ButtonStories {
    function getMeta() as Dictionary {
        return {
            :title => "Shared/Ui/Button"
        };
    }

    function getStories() as Array<Dictionary> {
        return (
            [
                {
                    :name => "Primary (Orange)",
                    :render => new Method(ButtonStories, :renderButton),
                    :props => {
                        :text => "START",
                        :bgColor => Graphics.COLOR_ORANGE,
                        :textColor => Graphics.COLOR_BLACK
                    }
                },
                {
                    :name => "Secondary (Dark Gray)",
                    :render => new Method(ButtonStories, :renderButton),
                    :props => {
                        :text => "CANCEL",
                        :bgColor => Graphics.COLOR_DK_GRAY
                    }
                },
                {
                    :name => "Disabled",
                    :render => new Method(ButtonStories, :renderButton),
                    :props => {
                        :text => "NO GPS",
                        :font => Graphics.FONT_XTINY,
                        :bgColor => 0x222222,
                        :textColor => Graphics.COLOR_LT_GRAY
                    }
                },
                {
                    :name => "Compact Pill",
                    :render => new Method(ButtonStories, :renderButton),
                    :props => {
                        :text => "OK",
                        :widthRatio => 0.32f,
                        :heightRatio => 0.13f,
                        :font => Graphics.FONT_XTINY,
                        :bgColor => Graphics.COLOR_BLUE
                    }
                }
            ] as Array<Dictionary>
        );
    }

    function renderButton(dc as Graphics.Dc, props as Dictionary) as Void {
        var w = dc.getWidth();
        var h = dc.getHeight();
        var rawW = props.get(:widthRatio);
        var widthRatio = rawW instanceof Lang.Float ? rawW as Float : 0.56f;
        var rawH = props.get(:heightRatio);
        var heightRatio = rawH instanceof Lang.Float ? rawH as Float : 0.15f;
        var font = props.hasKey(:font)
            ? props.get(:font) as Graphics.FontType
            : Graphics.FONT_SMALL;
        var textColor = props.hasKey(:textColor)
            ? props.get(:textColor) as Graphics.ColorType
            : Graphics.COLOR_WHITE;

        Button.render(
            dc,
            props[:text] as String,
            w / 2,
            h / 2,
            (w * widthRatio).toNumber(),
            (h * heightRatio).toNumber(),
            font,
            props[:bgColor] as Graphics.ColorType,
            textColor
        );
    }
}
