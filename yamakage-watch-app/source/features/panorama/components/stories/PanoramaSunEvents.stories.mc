import Toybox.Graphics;
import Toybox.Lang;
import Core.ApiSchema;
import Features.Panorama.Components.PanoramaGrid;
import Features.Panorama.Components.PanoramaSunEvents;

(:story)
module PanoramaSunEventsStories {
    function getMeta() as Dictionary {
        return {
            :title => "Features/Panorama/Components/PanoramaSunEvents",
            :beforeRender => new Method(
                PanoramaSunEventsStories,
                :drawGridBackdrop
            )
        };
    }

    function getStories() as Array<Dictionary> {
        return (
            [
                {
                    :name => "Sunrise Visible (Heading East 90°)",
                    :render => new Method(
                        PanoramaSunEventsStories,
                        :renderEvents
                    ),
                    :props => {
                        :heading => 90.0f,
                        :riseAz => 90.0f,
                        :setAz => 270.0f
                    }
                },
                {
                    :name => "Sunset Visible (Heading West 270°)",
                    :render => new Method(
                        PanoramaSunEventsStories,
                        :renderEvents
                    ),
                    :props => {
                        :heading => 270.0f,
                        :riseAz => 90.0f,
                        :setAz => 270.0f
                    }
                },
                {
                    :name => "Both Visible (Short Winter Arc)",
                    :render => new Method(
                        PanoramaSunEventsStories,
                        :renderEvents
                    ),
                    :props => {
                        :heading => 180.0f,
                        :riseAz => 155.0f,
                        :setAz => 205.0f
                    }
                },
                {
                    :name => "Below Horizon (Polar Night)",
                    :render => new Method(
                        PanoramaSunEventsStories,
                        :renderEvents
                    ),
                    :props => {
                        :heading => 180.0f,
                        :riseAz => 155.0f,
                        :setAz => 205.0f,
                        :aboveHorizon => false
                    }
                }
            ] as Array<Dictionary>
        );
    }

    function drawGridBackdrop(dc as Graphics.Dc) as Void {
        PanoramaGrid.render(dc, dc.getWidth(), dc.getHeight());
    }

    function renderEvents(dc as Graphics.Dc, props as Dictionary) as Void {
        var w = dc.getWidth();
        var h = dc.getHeight();
        var heading = props[:heading] as Float;
        var riseAz = props[:riseAz] as Float;
        var setAz = props[:setAz] as Float;
        var rawAbove = props.get(:aboveHorizon);
        var aboveHorizon =
            rawAbove instanceof Lang.Boolean ? rawAbove as Boolean : true;

        var paths = createEventPaths(riseAz, setAz, aboveHorizon);
        PanoramaSunEvents.render(
            dc,
            paths,
            heading,
            w,
            h,
            Graphics.FONT_MEDIUM
        );
    }

    function createEventPaths(
        riseAz as Float,
        setAz as Float,
        aboveHorizon as Boolean
    ) as ApiSchema.PathArray {
        var midAz = (riseAz + setAz) / 2.0f;
        var peakAlt = aboveHorizon ? 42.0f : -8.0f;
        var edgeAlt = aboveHorizon ? 1.0f : -14.0f;

        var list =
            [
                buildPathPoint(1000, riseAz - 10.0f, -8.0f),
                buildPathPoint(2000, riseAz, edgeAlt),
                buildPathPoint(3000, midAz, peakAlt),
                buildPathPoint(4000, setAz, edgeAlt),
                buildPathPoint(5000, setAz + 10.0f, -8.0f)
            ] as Array<ApiSchema.PathPointTuple>;

        return list as ApiSchema.PathArray;
    }

    function buildPathPoint(
        timeVal as Number,
        azimuth as Float,
        altitude as Float
    ) as ApiSchema.PathPointTuple {
        var maxIdx = ApiSchema.PathIndex.TIME;
        if (ApiSchema.PathIndex.AZIMUTH > maxIdx) {
            maxIdx = ApiSchema.PathIndex.AZIMUTH;
        }
        if (ApiSchema.PathIndex.ALTITUDE > maxIdx) {
            maxIdx = ApiSchema.PathIndex.ALTITUDE;
        }

        var tuple = new [maxIdx + 1];
        tuple[ApiSchema.PathIndex.TIME] = timeVal;
        tuple[ApiSchema.PathIndex.AZIMUTH] = azimuth;
        tuple[ApiSchema.PathIndex.ALTITUDE] = altitude;
        return tuple as ApiSchema.PathPointTuple;
    }
}
