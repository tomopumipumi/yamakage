import Toybox.Graphics;
import Toybox.Lang;
import Features.Main.Components.MainBackground;
import Features.Main.Components.MainGpsStatus;

(:story)
module MainGpsStatusStories {
    function getMeta() as Dictionary {
        return {
            :title => "Features/Main/Components/MainGpsStatus"
        };
    }

    function getStories() as Array<Dictionary> {
        return (
            [
                {
                    :name => "GPS Ready",
                    :render => new Method(MainGpsStatusStories, :renderStatus),
                    :props => {
                        :gpsText => "GPS: READY",
                        :gpsColor => Graphics.COLOR_GREEN
                    }
                },
                {
                    :name => "GPS Searching",
                    :render => new Method(MainGpsStatusStories, :renderStatus),
                    :props => {
                        :gpsText => "GPS: SEARCHING...",
                        :gpsColor => Graphics.COLOR_YELLOW
                    }
                },
                {
                    :name => "No Signal",
                    :render => new Method(MainGpsStatusStories, :renderStatus),
                    :props => {
                        :gpsText => "GPS: NO SIGNAL",
                        :gpsColor => Graphics.COLOR_RED
                    }
                },
                {
                    :name => "Bottom Long Text Check",
                    :beforeRender => new Method(
                        MainGpsStatusStories,
                        :drawMainBackdrop
                    ),
                    :render => new Method(MainGpsStatusStories, :renderStatus),
                    :props => {
                        :yRatio => 0.86f,
                        :gpsText => "GPS: WAITING FOR SATELLITES...",
                        :gpsColor => Graphics.COLOR_YELLOW
                    }
                }
            ] as Array<Dictionary>
        );
    }

    function drawMainBackdrop(dc as Graphics.Dc) as Void {
        MainBackground.render(dc, dc.getWidth(), dc.getHeight());
    }

    function renderStatus(dc as Graphics.Dc, props as Dictionary) as Void {
        var cx = dc.getWidth() / 2;
        var rawYRatio = props.get(:yRatio);
        var yRatio =
            rawYRatio instanceof Lang.Float ? rawYRatio as Float : 0.5f;
        var y = (dc.getHeight() * yRatio).toNumber();

        MainGpsStatus.render(
            dc,
            cx,
            y,
            props[:gpsText] as String,
            props[:gpsColor] as Graphics.ColorType
        );
    }
}
