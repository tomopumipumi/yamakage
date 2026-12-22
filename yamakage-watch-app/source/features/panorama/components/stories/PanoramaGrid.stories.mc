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
                    :render => new Method(PanoramaGridStories, :renderGrid),
                    :props => {
                        :showCenterGuide => false
                    }
                },
                {
                    :name => "With Center Vertical Reference",
                    :render => new Method(PanoramaGridStories, :renderGrid),
                    :props => {
                        :showCenterGuide => true
                    }
                }
            ] as Array<Dictionary>
        );
    }

    function renderGrid(dc as Graphics.Dc, props as Dictionary) as Void {
        var w = dc.getWidth();
        var h = dc.getHeight();
        var showCenterGuide = props[:showCenterGuide] as Boolean;

        PanoramaGrid.render(dc, w, h);

        if (showCenterGuide) {
            dc.setColor(0x38bdf8, Graphics.COLOR_TRANSPARENT);
            dc.setPenWidth(1);
            dc.drawLine(w / 2, 0, w / 2, h);
        }
    }
}
