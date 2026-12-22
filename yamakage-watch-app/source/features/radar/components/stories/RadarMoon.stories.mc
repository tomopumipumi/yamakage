import Toybox.Graphics;
import Toybox.Lang;
import Core.ApiSchema;
import Features.Radar.Components.RadarGrid;
import Features.Radar.Components.RadarMoon;
import Hal.DateTime;

(:story)
module RadarMoonStories {
    function getMeta() as Dictionary {
        return {
            :title => "Features/Radar/Components/RadarMoon"
        };
    }

    function getStories() as Array<Dictionary> {
        return (
            [
                {
                    :name => "Full Moon - Southeast (135°)",
                    :render => new Method(RadarMoonStories, :renderMoon),
                    :props => {
                        :azimuth => 135.0f,
                        :altitude => 30.0f,
                        :fraction => 1.0f,
                        :phase => 0.5f,
                        :empty => false
                    }
                },
                {
                    :name => "First Quarter - South (180°)",
                    :render => new Method(RadarMoonStories, :renderMoon),
                    :props => {
                        :azimuth => 180.0f,
                        :altitude => 45.0f,
                        :fraction => 0.5f,
                        :phase => 0.25f,
                        :empty => false
                    }
                },
                {
                    :name => "Crescent Moon - West (255°)",
                    :render => new Method(RadarMoonStories, :renderMoon),
                    :props => {
                        :azimuth => 255.0f,
                        :altitude => 15.0f,
                        :fraction => 0.22f,
                        :phase => 0.15f,
                        :empty => false
                    }
                },
                {
                    :name => "Below Horizon (Hidden)",
                    :render => new Method(RadarMoonStories, :renderMoon),
                    :props => {
                        :azimuth => 180.0f,
                        :altitude => -10.0f,
                        :fraction => 0.8f,
                        :phase => 0.4f,
                        :empty => false
                    }
                },
                {
                    :name => "Empty Paths (No Draw)",
                    :render => new Method(RadarMoonStories, :renderMoon),
                    :props => {
                        :azimuth => 0.0f,
                        :altitude => 0.0f,
                        :fraction => 1.0f,
                        :phase => 0.5f,
                        :empty => true
                    }
                }
            ] as Array<Dictionary>
        );
    }

    function renderMoon(dc as Graphics.Dc, props as Dictionary) as Void {
        var w = dc.getWidth();
        var h = dc.getHeight();
        var cx = w / 2;
        var cy = h / 2;
        var minDim = w < h ? w : h;
        var radius = (minDim * 0.36f).toFloat();

        RadarGrid.render(dc, cx, cy, radius, Graphics.FONT_XTINY);

        var paths = (props[:empty] as Boolean)
            ? ([] as Array<ApiSchema.PathPointTuple>) as ApiSchema.PathArray
            : createMockPaths(
                  props[:azimuth] as Float,
                  props[:altitude] as Float
              );

        RadarMoon.render(
            dc,
            paths,
            cx,
            cy,
            radius,
            props[:fraction] as Float,
            props[:phase] as Float
        );
    }

    function createMockPaths(
        azimuth as Float,
        altitude as Float
    ) as ApiSchema.PathArray {
        var rawNow = DateTime.createTargetUnixTime();
        var now = rawNow instanceof Long ? rawNow.toNumber() : rawNow as Number;

        var maxIdx = ApiSchema.PathIndex.TIME;
        if (ApiSchema.PathIndex.AZIMUTH > maxIdx) {
            maxIdx = ApiSchema.PathIndex.AZIMUTH;
        }
        if (ApiSchema.PathIndex.ALTITUDE > maxIdx) {
            maxIdx = ApiSchema.PathIndex.ALTITUDE;
        }

        var tuple = new [maxIdx + 1];
        tuple[ApiSchema.PathIndex.TIME] = now;
        tuple[ApiSchema.PathIndex.AZIMUTH] = azimuth;
        tuple[ApiSchema.PathIndex.ALTITUDE] = altitude;

        var list =
            [tuple as ApiSchema.PathPointTuple] as
            Array<ApiSchema.PathPointTuple>;
        return list as ApiSchema.PathArray;
    }
}
