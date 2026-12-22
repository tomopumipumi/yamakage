import Toybox.Graphics;
import Toybox.Lang;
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
                        :yRatio => 0.5f,
                        :gpsText => "GPS: READY",
                        :gpsColor => Graphics.COLOR_GREEN
                    }
                },
                {
                    :name => "GPS Searching",
                    :render => new Method(MainGpsStatusStories, :renderStatus),
                    :props => {
                        :yRatio => 0.5f,
                        :gpsText => "GPS: SEARCHING...",
                        :gpsColor => Graphics.COLOR_YELLOW
                    }
                },
                {
                    :name => "No Signal",
                    :render => new Method(MainGpsStatusStories, :renderStatus),
                    :props => {
                        :yRatio => 0.5f,
                        :gpsText => "GPS: NO SIGNAL",
                        :gpsColor => Graphics.COLOR_RED
                    }
                },
                {
                    :name => "Bottom Long Text Check",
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

    function renderStatus(dc as Graphics.Dc, props as Dictionary) as Void {
        var cx = dc.getWidth() / 2;
        var y = (dc.getHeight() * (props[:yRatio] as Float)).toNumber();
        var gpsText = props[:gpsText] as String;
        var gpsColor = props[:gpsColor] as Graphics.ColorType;

        MainGpsStatus.render(dc, cx, y, gpsText, gpsColor);
    }
}
