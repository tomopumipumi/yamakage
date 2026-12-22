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
                        :renderButton
                    ),
                    :props => {
                        :widthRatio => 0.16f,
                        :heightRatio => 0.11f,
                        :font => Graphics.FONT_XTINY,
                        :showGuide => false
                    }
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
                        :font => Graphics.FONT_TINY,
                        :showGuide => false
                    }
                },
                {
                    :name => "With Bezel Clipping Guide",
                    :render => new Method(
                        MainSettingsButtonStories,
                        :renderButton
                    ),
                    :props => {
                        :widthRatio => 0.16f,
                        :heightRatio => 0.11f,
                        :font => Graphics.FONT_XTINY,
                        :showGuide => true
                    }
                }
            ] as Array<Dictionary>
        );
    }

    function renderButton(dc as Graphics.Dc, props as Dictionary) as Void {
        var w = dc.getWidth();
        var h = dc.getHeight();
        var btnWidth = (w * (props[:widthRatio] as Float)).toNumber();
        var btnHeight = (h * (props[:heightRatio] as Float)).toNumber();
        var font = props[:font] as Graphics.FontType;
        var showGuide = props[:showGuide] as Boolean;

        if (showGuide) {
            drawBezelGuide(dc, w, h);
        }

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

        MainSettingsButton.render(dc, w, h, btnWidth, btnHeight, font);
    }

    function drawBezelGuide(
        dc as Graphics.Dc,
        w as Number,
        h as Number
    ) as Void {
        var cx = w / 2;
        var cy = h / 2;
        var minDim = w < h ? w : h;

        dc.setColor(0x30363d, Graphics.COLOR_TRANSPARENT);
        dc.drawCircle(cx, cy, minDim / 2 - 2);
        dc.drawLine((w * 0.15).toNumber(), 0, (w * 0.15).toNumber(), h);
        dc.drawLine(0, (h * 0.45).toNumber(), w, (h * 0.45).toNumber());
    }
}
