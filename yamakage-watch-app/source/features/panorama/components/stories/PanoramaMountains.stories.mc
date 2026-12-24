import Toybox.Graphics;
import Toybox.Lang;
import Features.Panorama.Components.PanoramaGrid;
import Features.Panorama.Components.PanoramaMountains;

(:story)
module PanoramaMountainsStories {
    function getMeta() as Dictionary {
        return {
            :title => "Features/Panorama/Components/PanoramaMountains",
            :beforeRender => new Method(
                PanoramaMountainsStories,
                :drawGridBackdrop
            )
        };
    }

    function getStories() as Array<Dictionary> {
        return (
            [
                {
                    :name => "Typical Mountain Ridge",
                    :render => new Method(
                        PanoramaMountainsStories,
                        :renderTypical
                    )
                },
                {
                    :name => "Steep Alpine Peaks",
                    :render => new Method(
                        PanoramaMountainsStories,
                        :renderAlpine
                    )
                },
                {
                    :name => "Flat Horizon",
                    :render => new Method(PanoramaMountainsStories, :renderFlat)
                },
                {
                    :name => "Empty Points (No Draw)",
                    :render => new Method(
                        PanoramaMountainsStories,
                        :renderEmpty
                    )
                }
            ] as Array<Dictionary>
        );
    }

    function drawGridBackdrop(dc as Graphics.Dc) as Void {
        PanoramaGrid.render(dc, dc.getWidth(), dc.getHeight());
    }

    function renderTypical(dc as Graphics.Dc) as Void {
        var w = dc.getWidth();
        var h = dc.getHeight();
        var points =
            [
                [0, (h * 0.72).toNumber()],
                [(w * 0.18).toNumber(), (h * 0.6).toNumber()],
                [(w * 0.36).toNumber(), (h * 0.67).toNumber()],
                [(w * 0.54).toNumber(), (h * 0.54).toNumber()],
                [(w * 0.74).toNumber(), (h * 0.64).toNumber()],
                [(w * 0.88).toNumber(), (h * 0.58).toNumber()],
                [w, (h * 0.7).toNumber()]
            ] as Array<Array<Number> >;

        PanoramaMountains.render(dc, points, h);
    }

    function renderAlpine(dc as Graphics.Dc) as Void {
        var w = dc.getWidth();
        var h = dc.getHeight();
        var points =
            [
                [0, (h * 0.78).toNumber()],
                [(w * 0.14).toNumber(), (h * 0.46).toNumber()],
                [(w * 0.28).toNumber(), (h * 0.68).toNumber()],
                [(w * 0.45).toNumber(), (h * 0.34).toNumber()],
                [(w * 0.62).toNumber(), (h * 0.65).toNumber()],
                [(w * 0.78).toNumber(), (h * 0.42).toNumber()],
                [w, (h * 0.75).toNumber()]
            ] as Array<Array<Number> >;

        PanoramaMountains.render(dc, points, h);
    }

    function renderFlat(dc as Graphics.Dc) as Void {
        var w = dc.getWidth();
        var h = dc.getHeight();
        var y = (h * 0.74).toNumber();
        var points =
            [
                [0, y],
                [w / 2, y],
                [w, y]
            ] as Array<Array<Number> >;

        PanoramaMountains.render(dc, points, h);
    }

    function renderEmpty(dc as Graphics.Dc) as Void {
        var points = [] as Array<Array<Number> >;
        PanoramaMountains.render(dc, points, dc.getHeight());
    }
}
