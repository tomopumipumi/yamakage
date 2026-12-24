import Toybox.Graphics;
import Toybox.Lang;
import Features.Main.Components.MainBackground;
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
                    :props => { :mode => TargetMode.SUN }
                },
                {
                    :name => "Moon - GPS Ready",
                    :render => new Method(
                        MainStartActionStories,
                        :renderAction
                    ),
                    :props => { :mode => TargetMode.MOON }
                },
                {
                    :name => "No GPS (Disabled)",
                    :render => new Method(
                        MainStartActionStories,
                        :renderAction
                    ),
                    :props => { :isGpsReady => false }
                },
                {
                    :name => "Bottom Placement (Compact)",
                    :beforeRender => new Method(
                        MainStartActionStories,
                        :drawMainBackdrop
                    ),
                    :render => new Method(
                        MainStartActionStories,
                        :renderAction
                    ),
                    :props => {
                        :yRatio => 0.72f,
                        :widthRatio => 0.48f,
                        :heightRatio => 0.13f,
                        :font => Graphics.FONT_TINY
                    }
                }
            ] as Array<Dictionary>
        );
    }

    function drawMainBackdrop(dc as Graphics.Dc) as Void {
        MainBackground.render(dc, dc.getWidth(), dc.getHeight());
    }

    function renderAction(dc as Graphics.Dc, props as Dictionary) as Void {
        var w = dc.getWidth();
        var h = dc.getHeight();
        var cx = w / 2;

        var rawY = props.get(:yRatio);
        var yRatio = rawY instanceof Lang.Float ? rawY as Float : 0.5f;
        var rawW = props.get(:widthRatio);
        var widthRatio = rawW instanceof Lang.Float ? rawW as Float : 0.55f;
        var rawH = props.get(:heightRatio);
        var heightRatio = rawH instanceof Lang.Float ? rawH as Float : 0.14f;
        var font = props.hasKey(:font)
            ? props.get(:font) as Graphics.FontType
            : Graphics.FONT_SMALL;
        var rawReady = props.get(:isGpsReady);
        var isGpsReady =
            rawReady instanceof Lang.Boolean ? rawReady as Boolean : true;
        var rawMode = props.get(:mode);
        var mode =
            rawMode instanceof Lang.Number ? rawMode as Number : TargetMode.SUN;

        MainStartAction.render(
            dc,
            cx,
            (h * yRatio).toNumber(),
            (w * widthRatio).toNumber(),
            (h * heightRatio).toNumber(),
            font,
            isGpsReady,
            mode
        );
    }
}
