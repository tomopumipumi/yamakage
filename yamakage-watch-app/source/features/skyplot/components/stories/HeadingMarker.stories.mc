import Toybox.Graphics;
import Toybox.Lang;
import Toybox.Math;
import Toybox.System;
import Core.ApiSchema;
import Features.SkyPlot.Components.AzimuthChart;
import Features.SkyPlot.Components.HeadingMarker;
import Features.SkyPlot.Components.SkyPlotGrid;

(:story)
module HeadingMarkerStories {
    var _animStartMs as Number = 0;

    function getMeta() as Dictionary {
        return {
            :title => "Features/SkyPlot/Components/HeadingMarker"
        };
    }

    function getStories() as Array<Dictionary> {
        return (
            [
                {
                    :name => "Animated (360° Sweep)",
                    :setup => new Method(HeadingMarkerStories, :setupAnimated),
                    :render => new Method(
                        HeadingMarkerStories,
                        :renderAnimated
                    ),
                    :animate => 80,
                    :props => {
                        :degPerSec => 45.0f,
                        :withProfiles => true
                    }
                },
                {
                    :name => "Heading North (0°)",
                    :render => new Method(HeadingMarkerStories, :renderStatic),
                    :props => {
                        :heading => 0.0f,
                        :withProfiles => true
                    }
                },
                {
                    :name => "Heading Southeast (135°)",
                    :render => new Method(HeadingMarkerStories, :renderStatic),
                    :props => {
                        :heading => 135.0f,
                        :withProfiles => true
                    }
                },
                {
                    :name => "No Profile Dot (Line Only)",
                    :render => new Method(HeadingMarkerStories, :renderStatic),
                    :props => {
                        :heading => 240.0f,
                        :withProfiles => false
                    }
                }
            ] as Array<Dictionary>
        );
    }

    function setupAnimated() as Void {
        _animStartMs = System.getTimer();
    }

    function renderAnimated(dc as Graphics.Dc, props as Dictionary) as Void {
        var degPerSec = props[:degPerSec] as Float;
        var elapsed = System.getTimer() - _animStartMs;
        if (elapsed < 0) {
            elapsed = 0;
        }
        var rawDeg = (elapsed.toFloat() / 1000.0f) * degPerSec;
        var heading = rawDeg - (rawDeg / 360.0f).toNumber().toFloat() * 360.0f;

        drawMarker(dc, heading, props[:withProfiles] as Boolean);
    }

    function renderStatic(dc as Graphics.Dc, props as Dictionary) as Void {
        drawMarker(
            dc,
            props[:heading] as Float,
            props[:withProfiles] as Boolean
        );
    }

    function drawMarker(
        dc as Graphics.Dc,
        heading as Float,
        withProfiles as Boolean
    ) as Void {
        var w = dc.getWidth();
        var h = dc.getHeight();
        var cx = w / 2;
        var cy = h / 2;
        var minDim = w < h ? w : h;
        var radius = (minDim * 0.36f).toFloat();
        var stepDeg = 10;

        SkyPlotGrid.render(dc, cx, cy, radius, Graphics.FONT_XTINY);

        var profiles = withProfiles
            ? createMockProfiles(stepDeg)
            : ([] as Array<Array<Number or Float> >) as
              ApiSchema.AzimuthProfilesArray;

        if (withProfiles) {
            AzimuthChart.render(dc, profiles, stepDeg, cx, cy, radius);
        }

        HeadingMarker.render(dc, heading, profiles, stepDeg, cx, cy, radius);
    }

    function createMockProfiles(
        stepDeg as Number
    ) as ApiSchema.AzimuthProfilesArray {
        var count = 360 / stepDeg;
        var list = [] as Array<Array<Number or Float> >;
        for (var i = 0; i < count; i++) {
            var rad = (i * stepDeg * Math.PI) / 180.0;
            var el = 20.0f + (Math.sin(rad * 2.0) * 12.0).toFloat();
            list.add([el, 12000.0f] as Array<Number or Float>);
        }
        return list as ApiSchema.AzimuthProfilesArray;
    }
}
