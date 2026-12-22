import Toybox.Graphics;
import Toybox.Lang;
import Features.Main.Components.MainStartAction;
import Shared.Core.Enums.TargetMode;

(:story)
module MainStartActionStories {
    function getMeta() as Dictionary {
        return {
            :title => "Features/Main/Components/MainStartAction"
        };
    }

    function getStories() as Array<Dictionary> {
        return (
            [
                {
                    :name => "Sun - GPS Ready",
                    :render => new Method(
                        MainStartActionStories,
                        :renderAction
                    ),
                    :props => {
                        :yRatio => 0.5f,
                        :widthRatio => 0.55f,
                        :heightRatio => 0.14f,
                        :font => Graphics.FONT_SMALL,
                        :isGpsReady => true,
                        :mode => TargetMode.SUN
                    }
                },
                {
                    :name => "Moon - GPS Ready",
                    :render => new Method(
                        MainStartActionStories,
                        :renderAction
                    ),
                    :props => {
                        :yRatio => 0.5f,
                        :widthRatio => 0.55f,
                        :heightRatio => 0.14f,
                        :font => Graphics.FONT_SMALL,
                        :isGpsReady => true,
                        :mode => TargetMode.MOON
                    }
                },
                {
                    :name => "No GPS (Disabled)",
                    :render => new Method(
                        MainStartActionStories,
                        :renderAction
                    ),
                    :props => {
                        :yRatio => 0.5f,
                        :widthRatio => 0.55f,
                        :heightRatio => 0.14f,
                        :font => Graphics.FONT_SMALL,
                        :isGpsReady => false,
                        :mode => TargetMode.SUN
                    }
                },
                {
                    :name => "Bottom Placement (Compact)",
                    :render => new Method(
                        MainStartActionStories,
                        :renderAction
                    ),
                    :props => {
                        :yRatio => 0.72f,
                        :widthRatio => 0.48f,
                        :heightRatio => 0.13f,
                        :font => Graphics.FONT_TINY,
                        :isGpsReady => true,
                        :mode => TargetMode.SUN
                    }
                }
            ] as Array<Dictionary>
        );
    }

    function renderAction(dc as Graphics.Dc, props as Dictionary) as Void {
        var w = dc.getWidth();
        var h = dc.getHeight();
        var cx = w / 2;
        var y = (h * (props[:yRatio] as Float)).toNumber();
        var btnWidth = (w * (props[:widthRatio] as Float)).toNumber();
        var btnHeight = (h * (props[:heightRatio] as Float)).toNumber();

        MainStartAction.render(
            dc,
            cx,
            y,
            btnWidth,
            btnHeight,
            props[:font] as Graphics.FontType,
            props[:isGpsReady] as Boolean,
            props[:mode] as Number
        );
    }
}
