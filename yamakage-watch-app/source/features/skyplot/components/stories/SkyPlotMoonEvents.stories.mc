import Toybox.Graphics;
import Toybox.Lang;
import Core.ApiSchema;
import Features.SkyPlot.Components.SkyPlotGrid;
import Features.SkyPlot.Components.SkyPlotMoonEvents;

(:story)
module SkyPlotMoonEventsStories {
    function getMeta() as Dictionary {
        return {
            :title => "Features/SkyPlot/Components/SkyPlotMoonEvents"
        };
    }

    function getStories() as Array<Dictionary> {
        return (
            [
                {
                    :name => "Equinox Arc (E 95° / W 265°)",
                    :render => new Method(
                        SkyPlotMoonEventsStories,
                        :renderEvents
                    ),
                    :props => {
                        :riseAz => 95.0f,
                        :setAz => 265.0f,
                        :hasEvents => true
                    }
                },
                {
                    :name => "Southern Short Arc (140° / 220°)",
                    :render => new Method(
                        SkyPlotMoonEventsStories,
                        :renderEvents
                    ),
                    :props => {
                        :riseAz => 140.0f,
                        :setAz => 220.0f,
                        :hasEvents => true
                    }
                },
                {
                    :name => "No Horizon Crossing (No Icons)",
                    :render => new Method(
                        SkyPlotMoonEventsStories,
                        :renderEvents
                    ),
                    :props => {
                        :riseAz => 95.0f,
                        :setAz => 265.0f,
                        :hasEvents => false
                    }
                }
            ] as Array<Dictionary>
        );
    }

    function renderEvents(dc as Graphics.Dc, props as Dictionary) as Void {
        var w = dc.getWidth();
        var h = dc.getHeight();
        var cx = w / 2;
        var cy = h / 2;
        var minDim = w < h ? w : h;
        var radius = (minDim * 0.36f).toFloat();

        SkyPlotGrid.render(dc, cx, cy, radius, Graphics.FONT_XTINY);

        var paths = createEventPaths(
            props[:riseAz] as Float,
            props[:setAz] as Float,
            props[:hasEvents] as Boolean
        );
        SkyPlotMoonEvents.render(
            dc,
            paths,
            cx,
            cy,
            radius,
            Graphics.FONT_MEDIUM
        );
    }

    function createEventPaths(
        riseAz as Float,
        setAz as Float,
        hasEvents as Boolean
    ) as ApiSchema.PathArray {
        var midAz = (riseAz + setAz) / 2.0f;
        var edgeBelow = hasEvents ? -5.0f : 15.0f;
        var edgeAbove = hasEvents ? 2.0f : 25.0f;

        var list =
            [
                buildPathPoint(1000, riseAz - 8.0f, edgeBelow),
                buildPathPoint(2000, riseAz, edgeAbove),
                buildPathPoint(3000, midAz, 42.0f),
                buildPathPoint(4000, setAz, edgeAbove),
                buildPathPoint(5000, setAz + 8.0f, edgeBelow)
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
