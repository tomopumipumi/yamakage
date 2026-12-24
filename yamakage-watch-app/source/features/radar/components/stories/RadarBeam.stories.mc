import Toybox.Graphics;
import Toybox.Lang;
import Toybox.Math;
import Toybox.System;
import Core.ApiSchema;
import Features.Radar.Components.RadarArea;
import Features.Radar.Components.RadarBeam;
import Features.Radar.Components.RadarGrid;
import Features.Radar.RadarLogic;

(:story)
module RadarBeamStories {
    const RADIUS_RATIO = 0.36f;
    const STEP_DEG = 10;
    const SWEEP_DEG_PER_SEC = 45.0f;

    var _animStartMs as Number = 0;

    function getMeta() as Dictionary {
        return {
            :title => "Features/Radar/Components/RadarBeam",
            :beforeRender => new Method(RadarBeamStories, :drawGridBackdrop)
        };
    }

    function getStories() as Array<Dictionary> {
        return (
            [
                {
                    :name => "Animated (360° Sweep)",
                    :setup => new Method(RadarBeamStories, :setupAnimated),
                    :render => new Method(RadarBeamStories, :renderAnimated),
                    :animate => 80,
                    :capture => { :skip => true }
                },
                {
                    :name => "Heading Northeast (45°)",
                    :render => new Method(RadarBeamStories, :renderStatic),
                    :props => { :heading => 45.0f }
                },
                {
                    :name => "Heading South (180°)",
                    :render => new Method(RadarBeamStories, :renderStatic),
                    :props => { :heading => 180.0f }
                },
                {
                    :name => "Heading West (270°)",
                    :render => new Method(RadarBeamStories, :renderStatic),
                    :props => { :heading => 270.0f }
                },
                {
                    :name => "No Profile Distance Label",
                    :render => new Method(RadarBeamStories, :renderStatic),
                    :props => {
                        :heading => 60.0f,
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

        RadarGrid.render(dc, w / 2, h / 2, radius, Graphics.FONT_XTINY);
    }

    function renderAnimated(dc as Graphics.Dc) as Void {
        var elapsed = System.getTimer() - _animStartMs;
        if (elapsed < 0) {
            elapsed = 0;
        }
        var rawDeg = (elapsed.toFloat() / 1000.0f) * SWEEP_DEG_PER_SEC;
        var heading = rawDeg - (rawDeg / 360.0f).toNumber().toFloat() * 360.0f;

        drawBeam(dc, heading, true);
    }

    function renderStatic(dc as Graphics.Dc, props as Dictionary) as Void {
        var rawWithProfiles = props.get(:withProfiles);
        var withProfiles =
            rawWithProfiles instanceof Lang.Boolean
                ? rawWithProfiles as Boolean
                : true;

        drawBeam(dc, props[:heading] as Float, withProfiles);
    }

    function drawBeam(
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
            RadarArea.render(dc, profiles, STEP_DEG, cx, cy, radius);
        }

        RadarBeam.render(dc, heading, profiles, STEP_DEG, cx, cy, radius);
    }

    function createMockProfiles(
        stepDeg as Number
    ) as ApiSchema.AzimuthProfilesArray {
        var count = 360 / stepDeg;
        var maxDist = RadarLogic.MAX_DISTANCE_M.toFloat();
        var list = [] as Array<Array<Number or Float> >;

        for (var i = 0; i < count; i++) {
            var rad = (i * stepDeg * Math.PI) / 180.0;
            var ratio = 0.55f + (Math.sin(rad * 2.0) * 0.25).toFloat();
            list.add([0.0f, maxDist * ratio] as Array<Number or Float>);
        }

        return list as ApiSchema.AzimuthProfilesArray;
    }
}
