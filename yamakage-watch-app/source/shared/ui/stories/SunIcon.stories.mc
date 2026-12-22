import Toybox.Graphics;
import Toybox.Lang;
import Shared.Ui.SunIcon;

(:story)
module SunIconStories {
    function getMeta() as Dictionary {
        return {
            :title => "Shared/Ui/SunIcon"
        };
    }

    function getStories() as Array<Dictionary> {
        return (
            [
                {
                    :name => "Default (Center)",
                    :render => new Method(SunIconStories, :renderDefault)
                },
                {
                    :name => "With Crosshair Guide",
                    :render => new Method(SunIconStories, :renderWithGuide)
                }
            ] as Array<Dictionary>
        );
    }

    function renderDefault(dc as Graphics.Dc) as Void {
        SunIcon.render(dc, dc.getWidth() / 2, dc.getHeight() / 2);
    }

    function renderWithGuide(dc as Graphics.Dc) as Void {
        var cx = dc.getWidth() / 2;
        var cy = dc.getHeight() / 2;

        dc.setColor(0x30363d, Graphics.COLOR_TRANSPARENT);
        dc.drawCircle(cx, cy, 12);
        dc.drawLine(cx - 20, cy, cx + 20, cy);
        dc.drawLine(cx, cy - 20, cx, cy + 20);

        SunIcon.render(dc, cx, cy);
    }
}
