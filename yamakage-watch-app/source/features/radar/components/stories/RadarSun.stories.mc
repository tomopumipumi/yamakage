import Toybox.Graphics;
import Toybox.Lang;
import Core.ApiSchema;
import Features.Radar.Components.RadarGrid;
import Features.Radar.Components.RadarSun;
import Hal.DateTime;

(:story)
module RadarSunStories {
    function getMeta() as Dictionary {
        return {
            :title => "Features/Radar/Components/RadarSun"
        };
    }

    function getStories() as Array<Dictionary> {
        return (
            [
                {
                    :name => "Morning - East (90°)",
                    :render => new Method(RadarSunStories, :renderSun),
                    :props => {
                        :azimuth => 90.0f,
                        :altitude => 18.0f,
                        :empty => false
                    }
                },
                {
                    :name => "Midday - South (180°)",
                    :render => new Method(RadarSunStories, :renderSun),
                    :props => {
                        :azimuth => 180.0f,
                        :altitude => 52.0f,
                        :empty => false
                    }
                },
                {
                    :name => "Evening - West (270°)",
                    :render => new Method(RadarSunStories, :renderSun),
                    :props => {
                        :azimuth => 270.0f,
                        :altitude => 12.0f,
                        :empty => false
                    }
                },
                {
                    :name => "Below Horizon (Night / Hidden)",
                    :render => new Method(RadarSunStories, :renderSun),
                    :props => {
                        :azimuth => 300.0f,
                        :altitude => -8.0f,
                        :empty => false
                    }
                },
                {
                    :name => "Empty Paths (No Draw)",
                    :render => new Method(RadarSunStories, :renderSun),
                    :props => {
                        :azimuth => 0.0f,
                        :altitude => 0.0f,
                        :empty => true
                    }
                }
            ] as Array<Dictionary>
        );
    }

    function renderSun(dc as Graphics.Dc, props as Dictionary) as Void {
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

        RadarSun.render(dc, paths, cx, cy, radius);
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
