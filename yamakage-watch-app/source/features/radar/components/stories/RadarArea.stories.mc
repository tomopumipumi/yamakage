import Toybox.Graphics;
import Toybox.Lang;
import Toybox.Math;
import Core.ApiSchema;
import Features.Radar.Components.RadarArea;
import Features.Radar.Components.RadarGrid;
import Features.Radar.RadarLogic;

(:story)
module RadarAreaStories {
    const RADIUS_RATIO = 0.36f;
    const STEP_DEG = 10;

    function getMeta() as Dictionary {
        return {
            :title => "Features/Radar/Components/RadarArea",
            :beforeRender => new Method(RadarAreaStories, :drawGridBackdrop)
        };
    }

    function getStories() as Array<Dictionary> {
        return (
            [
                {
                    :name => "Typical Terrain Profile",
                    :render => new Method(RadarAreaStories, :renderArea),
                    :props => :typical
                },
                {
                    :name => "Close Ridge (Short Distance)",
                    :render => new Method(RadarAreaStories, :renderArea),
                    :props => :close
                },
                {
                    :name => "Open Horizon (Near Max)",
                    :render => new Method(RadarAreaStories, :renderArea),
                    :props => :open
                },
                {
                    :name => "Area Only (No Grid)",
                    :beforeRender => null,
                    :render => new Method(RadarAreaStories, :renderArea),
                    :props => :typical
                },
                {
                    :name => "Empty Profiles (No Draw)",
                    :render => new Method(RadarAreaStories, :renderArea),
                    :props => :empty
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

    function renderArea(dc as Graphics.Dc, preset as Symbol) as Void {
        var w = dc.getWidth();
        var h = dc.getHeight();
        var minDim = w < h ? w : h;
        var radius = (minDim * RADIUS_RATIO).toFloat();

        var profiles = createProfiles(preset, STEP_DEG);
        RadarArea.render(dc, profiles, STEP_DEG, w / 2, h / 2, radius);
    }

    function createProfiles(
        preset as Symbol,
        stepDeg as Number
    ) as ApiSchema.AzimuthProfilesArray {
        var list = [] as Array<Array<Number or Float> >;
        if (preset == :empty) {
            return list as ApiSchema.AzimuthProfilesArray;
        }

        var count = 360 / stepDeg;
        var maxDist = RadarLogic.MAX_DISTANCE_M.toFloat();

        for (var i = 0; i < count; i++) {
            var rad = (i * stepDeg * Math.PI) / 180.0;
            var ratio = 0.55f;

            if (preset == :typical) {
                ratio =
                    0.55f +
                    (Math.sin(rad * 2.0) * 0.22).toFloat() +
                    (Math.cos(rad * 3.0) * 0.14).toFloat();
            } else if (preset == :close) {
                ratio = 0.24f + (Math.sin(rad * 4.0) * 0.08).toFloat();
            } else if (preset == :open) {
                ratio = 0.88f + (Math.cos(rad * 2.0) * 0.08).toFloat();
            }

            list.add([0.0f, maxDist * ratio] as Array<Number or Float>);
        }

        return list as ApiSchema.AzimuthProfilesArray;
    }
}
