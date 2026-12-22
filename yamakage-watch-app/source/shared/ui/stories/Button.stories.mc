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
                        :widthRatio => 0.56f,
                        :heightRatio => 0.15f,
                        :font => Graphics.FONT_SMALL,
                        :bgColor => Graphics.COLOR_ORANGE,
                        :textColor => Graphics.COLOR_BLACK
                    }
                },
                {
                    :name => "Secondary (Dark Gray)",
                    :render => new Method(ButtonStories, :renderButton),
                    :props => {
                        :text => "CANCEL",
                        :widthRatio => 0.56f,
                        :heightRatio => 0.15f,
                        :font => Graphics.FONT_SMALL,
                        :bgColor => Graphics.COLOR_DK_GRAY,
                        :textColor => Graphics.COLOR_WHITE
                    }
                },
                {
                    :name => "Disabled",
                    :render => new Method(ButtonStories, :renderButton),
                    :props => {
                        :text => "NO GPS",
                        :widthRatio => 0.56f,
                        :heightRatio => 0.15f,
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
                        :bgColor => Graphics.COLOR_BLUE,
                        :textColor => Graphics.COLOR_WHITE
                    }
                }
            ] as Array<Dictionary>
        );
    }

    function renderButton(dc as Graphics.Dc, props as Dictionary) as Void {
        var w = dc.getWidth();
        var h = dc.getHeight();
        var width = (w * (props[:widthRatio] as Float)).toNumber();
        var height = (h * (props[:heightRatio] as Float)).toNumber();

        Button.render(
            dc,
            props[:text] as String,
            w / 2,
            h / 2,
            width,
            height,
            props[:font] as Graphics.FontType,
            props[:bgColor] as Graphics.ColorType,
            props[:textColor] as Graphics.ColorType
        );
    }
}
