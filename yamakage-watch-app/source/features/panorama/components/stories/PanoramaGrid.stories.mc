import Toybox.Graphics;
import Toybox.Lang;
import Features.Panorama.Components.PanoramaGrid;

(:story)
module PanoramaGridStories {
    function getMeta() as Dictionary {
        return {
            :title => "Features/Panorama/Components/PanoramaGrid"
        };
    }

    function getStories() as Array<Dictionary> {
        return (
            [
                {
                    :name => "Default (0° / 30° / 60°)",
                    :render => new Method(PanoramaGridStories, :renderGrid)
                },
                {
                    :name => "With Center Vertical Reference",
                    :beforeRender => new Method(
                        PanoramaGridStories,
                        :drawCenterGuide
                    ),
                    :render => new Method(PanoramaGridStories, :renderGrid)
                }
            ] as Array<Dictionary>
        );
    }

    function renderGrid(dc as Graphics.Dc) as Void {
        PanoramaGrid.render(dc, dc.getWidth(), dc.getHeight());
    }

    function drawCenterGuide(dc as Graphics.Dc) as Void {
        var w = dc.getWidth();
        var h = dc.getHeight();
        dc.setColor(0x38bdf8, Graphics.COLOR_TRANSPARENT);
        dc.setPenWidth(1);
        dc.drawLine(w / 2, 0, w / 2, h);
    }
}
