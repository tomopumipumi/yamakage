import Toybox.Graphics;
import Toybox.Lang;
import Toybox.System;
import Features.Main.Components.MainSettingsButton;

(:story)
module MainSettingsButtonStories {
    function getMeta() as Dictionary {
        return {
            :title => "Features/Main/Components/MainSettingsButton"
        };
    }

    function getStories() as Array<Dictionary> {
        return (
            [
                {
                    :name => "Default",
                    :render => new Method(
                        MainSettingsButtonStories,
                        :renderDefaultButton
                    )
                },
                {
                    :name => "Wide Button",
                    :render => new Method(
                        MainSettingsButtonStories,
                        :renderButton
                    ),
                    :props => {
                        :widthRatio => 0.22f,
                        :heightRatio => 0.13f,
                        :font => Graphics.FONT_TINY
                    }
                },
                {
                    :name => "With Bezel Clipping Guide",
                    :beforeRender => new Method(
                        MainSettingsButtonStories,
                        :drawBezelGuide
                    ),
                    :render => new Method(
                        MainSettingsButtonStories,
                        :renderDefaultButton
                    )
                }
            ] as Array<Dictionary>
        );
    }

    function renderDefaultButton(dc as Graphics.Dc) as Void {
        renderButton(dc, ({}) as Dictionary);
    }

    function renderButton(dc as Graphics.Dc, props as Dictionary) as Void {
        var w = dc.getWidth();
        var h = dc.getHeight();
        var rawW = props.get(:widthRatio);
        var widthRatio = rawW instanceof Lang.Float ? rawW as Float : 0.16f;
        var rawH = props.get(:heightRatio);
        var heightRatio = rawH instanceof Lang.Float ? rawH as Float : 0.11f;
        var font = props.hasKey(:font)
            ? props.get(:font) as Graphics.FontType
            : Graphics.FONT_XTINY;

        if (!System.getDeviceSettings().isTouchScreen) {
            dc.setColor(Graphics.COLOR_DK_GRAY, Graphics.COLOR_TRANSPARENT);
            dc.drawText(
                w / 2,
                h / 2,
                Graphics.FONT_XTINY,
                "Hidden (Non-Touch Device)",
                Graphics.TEXT_JUSTIFY_CENTER | Graphics.TEXT_JUSTIFY_VCENTER
            );
            return;
        }

        MainSettingsButton.render(
            dc,
            w,
            h,
            (w * widthRatio).toNumber(),
            (h * heightRatio).toNumber(),
            font
        );
    }

    function drawBezelGuide(dc as Graphics.Dc) as Void {
        var w = dc.getWidth();
        var h = dc.getHeight();
        var cx = w / 2;
        var cy = h / 2;
        var minDim = w < h ? w : h;

        dc.setColor(0x30363d, Graphics.COLOR_TRANSPARENT);
        dc.drawCircle(cx, cy, minDim / 2 - 2);
        dc.drawLine((w * 0.15).toNumber(), 0, (w * 0.15).toNumber(), h);
        dc.drawLine(0, (h * 0.45).toNumber(), w, (h * 0.45).toNumber());
    }
}
