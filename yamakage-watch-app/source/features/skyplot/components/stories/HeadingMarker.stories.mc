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
    const RADIUS_RATIO = 0.36f;
    const STEP_DEG = 10;
    const SWEEP_DEG_PER_SEC = 45.0f;

    var _animStartMs as Number = 0;

    function getMeta() as Dictionary {
        return {
            :title => "Features/SkyPlot/Components/HeadingMarker",
            :beforeRender => new Method(HeadingMarkerStories, :drawGridBackdrop)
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
                    :capture => { :skip => true }
                },
                {
                    :name => "Heading North (0°)",
                    :render => new Method(HeadingMarkerStories, :renderStatic),
                    :props => { :heading => 0.0f }
                },
                {
                    :name => "Heading Southeast (135°)",
                    :render => new Method(HeadingMarkerStories, :renderStatic),
                    :props => { :heading => 135.0f }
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

    function drawGridBackdrop(dc as Graphics.Dc) as Void {
        var w = dc.getWidth();
        var h = dc.getHeight();
        var minDim = w < h ? w : h;
        var radius = (minDim * RADIUS_RATIO).toFloat();

        SkyPlotGrid.render(dc, w / 2, h / 2, radius, Graphics.FONT_XTINY);
    }

    function renderAnimated(dc as Graphics.Dc) as Void {
        var elapsed = System.getTimer() - _animStartMs;
        if (elapsed < 0) {
            elapsed = 0;
        }
        var rawDeg = (elapsed.toFloat() / 1000.0f) * SWEEP_DEG_PER_SEC;
        var heading = rawDeg - (rawDeg / 360.0f).toNumber().toFloat() * 360.0f;

        drawMarker(dc, heading, true);
    }

    function renderStatic(dc as Graphics.Dc, props as Dictionary) as Void {
        var rawWithProfiles = props.get(:withProfiles);
        var withProfiles =
            rawWithProfiles instanceof Lang.Boolean
                ? rawWithProfiles as Boolean
                : true;

        drawMarker(dc, props[:heading] as Float, withProfiles);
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
        var radius = (minDim * RADIUS_RATIO).toFloat();

        var profiles = withProfiles
            ? createMockProfiles(STEP_DEG)
            : ([] as Array<Array<Number or Float> >) as
              ApiSchema.AzimuthProfilesArray;

        if (withProfiles) {
            AzimuthChart.render(dc, profiles, STEP_DEG, cx, cy, radius);
        }

        HeadingMarker.render(dc, heading, profiles, STEP_DEG, cx, cy, radius);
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
