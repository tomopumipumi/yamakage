import Toybox.Graphics;
import Toybox.Lang;
import Toybox.Math;
import Core.ApiSchema;
import Features.Radar.Components.RadarArea;
import Features.Radar.Components.RadarGrid;
import Features.Radar.RadarLogic;

(:story)
module RadarAreaStories {
    function getMeta() as Dictionary {
        return {
            :title => "Features/Radar/Components/RadarArea"
        };
    }

    function getStories() as Array<Dictionary> {
        return (
            [
                {
                    :name => "Typical Terrain Profile",
                    :render => new Method(RadarAreaStories, :renderArea),
                    :props => {
                        :preset => :typical,
                        :showGrid => true
                    }
                },
                {
                    :name => "Close Ridge (Short Distance)",
                    :render => new Method(RadarAreaStories, :renderArea),
                    :props => {
                        :preset => :close,
                        :showGrid => true
                    }
                },
                {
                    :name => "Open Horizon (Near Max)",
                    :render => new Method(RadarAreaStories, :renderArea),
                    :props => {
                        :preset => :open,
                        :showGrid => true
                    }
                },
                {
                    :name => "Area Only (No Grid)",
                    :render => new Method(RadarAreaStories, :renderArea),
                    :props => {
                        :preset => :typical,
                        :showGrid => false
                    }
                },
                {
                    :name => "Empty Profiles (No Draw)",
                    :render => new Method(RadarAreaStories, :renderArea),
                    :props => {
                        :preset => :empty,
                        :showGrid => true
                    }
                }
            ] as Array<Dictionary>
        );
    }

    function renderArea(dc as Graphics.Dc, props as Dictionary) as Void {
        var w = dc.getWidth();
        var h = dc.getHeight();
        var cx = w / 2;
        var cy = h / 2;
        var minDim = w < h ? w : h;
        var radius = (minDim * 0.36f).toFloat();
        var stepDeg = 10;

        if (props[:showGrid] as Boolean) {
            RadarGrid.render(dc, cx, cy, radius, Graphics.FONT_XTINY);
        }

        var profiles = createProfiles(props[:preset] as Symbol, stepDeg);
        RadarArea.render(dc, profiles, stepDeg, cx, cy, radius);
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
