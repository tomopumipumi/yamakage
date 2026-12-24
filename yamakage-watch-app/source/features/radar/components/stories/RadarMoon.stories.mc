import Toybox.Graphics;
import Toybox.Lang;
import Core.ApiSchema;
import Features.Radar.Components.RadarGrid;
import Features.Radar.Components.RadarMoon;
import Hal.DateTime;

(:story)
module RadarMoonStories {
    const RADIUS_RATIO = 0.36f;

    function getMeta() as Dictionary {
        return {
            :title => "Features/Radar/Components/RadarMoon",
            :beforeRender => new Method(RadarMoonStories, :drawGridBackdrop)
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
                        :phase => 0.5f
                    }
                },
                {
                    :name => "First Quarter - South (180°)",
                    :render => new Method(RadarMoonStories, :renderMoon),
                    :props => {
                        :azimuth => 180.0f,
                        :altitude => 45.0f,
                        :fraction => 0.5f,
                        :phase => 0.25f
                    }
                },
                {
                    :name => "Crescent Moon - West (255°)",
                    :render => new Method(RadarMoonStories, :renderMoon),
                    :props => {
                        :azimuth => 255.0f,
                        :altitude => 15.0f,
                        :fraction => 0.22f,
                        :phase => 0.15f
                    }
                },
                {
                    :name => "Below Horizon (Hidden)",
                    :render => new Method(RadarMoonStories, :renderMoon),
                    :props => {
                        :azimuth => 180.0f,
                        :altitude => -10.0f,
                        :fraction => 0.8f,
                        :phase => 0.4f
                    }
                },
                {
                    :name => "Empty Paths (No Draw)",
                    :render => new Method(RadarMoonStories, :renderMoon),
                    :props => { :empty => true }
                }
            ] as Array<Dictionary>
        );
    }

    function drawGridBackdrop(dc as Graphics.Dc) as Void {
        var w = dc.getWidth();
        var h = dc.getHeight();
        var minDim = w < h ? w : h;
        var radius = (minDim * RADIUS_RATIO).toFloat();

        RadarGrid.render(dc, w / 2, h / 2, radius, Graphics.FONT_XTINY);
    }

    function renderMoon(dc as Graphics.Dc, props as Dictionary) as Void {
        var w = dc.getWidth();
        var h = dc.getHeight();
        var minDim = w < h ? w : h;
        var radius = (minDim * RADIUS_RATIO).toFloat();

        var rawEmpty = props.get(:empty);
        var isEmpty =
            rawEmpty instanceof Lang.Boolean ? rawEmpty as Boolean : false;

        var paths = isEmpty
            ? ([] as Array<ApiSchema.PathPointTuple>) as ApiSchema.PathArray
            : createMockPaths(
                  props[:azimuth] as Float,
                  props[:altitude] as Float
              );

        var rawFraction = props.get(:fraction);
        var fraction =
            rawFraction instanceof Lang.Float ? rawFraction as Float : 1.0f;
        var rawPhase = props.get(:phase);
        var phase = rawPhase instanceof Lang.Float ? rawPhase as Float : 0.5f;

        RadarMoon.render(dc, paths, w / 2, h / 2, radius, fraction, phase);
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
