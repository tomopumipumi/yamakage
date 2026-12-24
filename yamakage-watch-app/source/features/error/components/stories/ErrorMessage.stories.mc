import Toybox.Graphics;
import Toybox.Lang;
import Features.Error.Components.ErrorMessage;
import Features.Error.Components.ErrorMountains;

(:story)
module ErrorMessageStories {
    const MSG_Y_RATIO = 0.55f;
    const HINT_Y_RATIO = 0.75f;

    function getMeta() as Dictionary {
        return {
            :title => "Features/Error/Components/ErrorMessage",
            :beforeRender => new Method(
                ErrorMessageStories,
                :drawMountainsBackdrop
            )
        };
    }

    function getStories() as Array<Dictionary> {
        return (
            [
                {
                    :name => "Short Message",
                    :render => new Method(ErrorMessageStories, :renderMessage),
                    :props => "Network Error"
                },
                {
                    :name => "Multiline Message",
                    :render => new Method(ErrorMessageStories, :renderMessage),
                    :props => "Failed to load\nterrain data"
                },
                {
                    :name => "Long Single Line (Overflow Check)",
                    :render => new Method(ErrorMessageStories, :renderMessage),
                    :props => "Connection timed out while fetching"
                },
                {
                    :name => "Empty Message",
                    :render => new Method(ErrorMessageStories, :renderMessage),
                    :props => ""
                }
            ] as Array<Dictionary>
        );
    }

    function drawMountainsBackdrop(dc as Graphics.Dc) as Void {
        ErrorMountains.render(dc, dc.getWidth(), dc.getHeight());
    }

    function renderMessage(dc as Graphics.Dc, errMsg as String) as Void {
        var cx = dc.getWidth() / 2;
        var h = dc.getHeight();
        var msgY = (h * MSG_Y_RATIO).toNumber();
        var hintY = (h * HINT_Y_RATIO).toNumber();

        ErrorMessage.render(dc, cx, msgY, hintY, errMsg);
    }
}
