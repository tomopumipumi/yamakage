import Toybox.Graphics;
import Toybox.Lang;
import Core.ApiSchema;
import Features.SkyPlot.Components.SkyPlotGrid;
import Features.SkyPlot.Components.SkyPlotSunEvents;

(:story)
module SkyPlotSunEventsStories {
    const RADIUS_RATIO = 0.36f;

    function getMeta() as Dictionary {
        return {
            :title => "Features/SkyPlot/Components/SkyPlotSunEvents",
            :beforeRender => new Method(
                SkyPlotSunEventsStories,
                :drawGridBackdrop
            )
        };
    }

    function getStories() as Array<Dictionary> {
        return (
            [
                {
                    :name => "Equinox (E 90° / W 270°)",
                    :render => new Method(
                        SkyPlotSunEventsStories,
                        :renderEvents
                    ),
                    :props => {
                        :riseAz => 90.0f,
                        :setAz => 270.0f
                    }
                },
                {
                    :name => "Summer Solstice (NE 60° / NW 300°)",
                    :render => new Method(
                        SkyPlotSunEventsStories,
                        :renderEvents
                    ),
                    :props => {
                        :riseAz => 60.0f,
                        :setAz => 300.0f
                    }
                },
                {
                    :name => "Winter Solstice (SE 120° / SW 240°)",
                    :render => new Method(
                        SkyPlotSunEventsStories,
                        :renderEvents
                    ),
                    :props => {
                        :riseAz => 120.0f,
                        :setAz => 240.0f
                    }
                },
                {
                    :name => "No Horizon Crossing (No Icons)",
                    :render => new Method(
                        SkyPlotSunEventsStories,
                        :renderEvents
                    ),
                    :props => {
                        :riseAz => 90.0f,
                        :setAz => 270.0f,
                        :hasEvents => false
                    }
                }
            ] as Array<Dictionary>
        );
    }

    function drawGridBackdrop(dc as Graphics.Dc) as Void {
        var w = dc.getWidth();
        var h = dc.getHeight();
        var minDim = w < h ? w : h;
        var radius = (minDim * RADIUS_RATIO).toFloat();

        SkyPlotGrid.render(dc, w / 2, h / 2, radius, Graphics.FONT_XTINY);
    }

    function renderEvents(dc as Graphics.Dc, props as Dictionary) as Void {
        var w = dc.getWidth();
        var h = dc.getHeight();
        var minDim = w < h ? w : h;
        var radius = (minDim * RADIUS_RATIO).toFloat();
        var rawHasEvents = props.get(:hasEvents);
        var hasEvents =
            rawHasEvents instanceof Lang.Boolean
                ? rawHasEvents as Boolean
                : true;

        var paths = createEventPaths(
            props[:riseAz] as Float,
            props[:setAz] as Float,
            hasEvents
        );
        SkyPlotSunEvents.render(
            dc,
            paths,
            w / 2,
            h / 2,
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
                buildPathPoint(3000, midAz, 52.0f),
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
