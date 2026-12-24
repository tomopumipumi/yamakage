import Toybox.Graphics;
import Toybox.Lang;
import Core.ApiSchema;
import Features.Panorama.Components.PanoramaGrid;
import Features.Panorama.Components.PanoramaMoonEvents;

(:story)
module PanoramaMoonEventsStories {
    function getMeta() as Dictionary {
        return {
            :title => "Features/Panorama/Components/PanoramaMoonEvents",
            :beforeRender => new Method(
                PanoramaMoonEventsStories,
                :drawGridBackdrop
            )
        };
    }

    function getStories() as Array<Dictionary> {
        return (
            [
                {
                    :name => "Moonrise Visible (Heading East 95°)",
                    :render => new Method(
                        PanoramaMoonEventsStories,
                        :renderEvents
                    ),
                    :props => {
                        :heading => 95.0f,
                        :riseAz => 95.0f,
                        :setAz => 265.0f
                    }
                },
                {
                    :name => "Moonset Visible (Heading West 265°)",
                    :render => new Method(
                        PanoramaMoonEventsStories,
                        :renderEvents
                    ),
                    :props => {
                        :heading => 265.0f,
                        :riseAz => 95.0f,
                        :setAz => 265.0f
                    }
                },
                {
                    :name => "Both Visible (Narrow Arc South)",
                    :render => new Method(
                        PanoramaMoonEventsStories,
                        :renderEvents
                    ),
                    :props => {
                        :heading => 180.0f,
                        :riseAz => 155.0f,
                        :setAz => 205.0f
                    }
                },
                {
                    :name => "Below Horizon (No Events)",
                    :render => new Method(
                        PanoramaMoonEventsStories,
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
        PanoramaMoonEvents.render(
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
        var peakAlt = aboveHorizon ? 35.0f : -10.0f;
        var edgeAlt = aboveHorizon ? 1.0f : -15.0f;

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
