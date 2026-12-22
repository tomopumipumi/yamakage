import Toybox.Graphics;
import Toybox.Lang;
import Features.Error.Components.ErrorMessage;

(:story)
module ErrorMessageStories {
    function getMeta() as Dictionary {
        return {
            :title => "Features/Error/Components/ErrorMessage"
        };
    }

    function getStories() as Array<Dictionary> {
        return (
            [
                {
                    :name => "Short Message",
                    :render => new Method(ErrorMessageStories, :renderMessage),
                    :props => {
                        :msgYRatio => 0.55f,
                        :hintYRatio => 0.75f,
                        :errMsg => "Network Error"
                    }
                },
                {
                    :name => "Multiline Message",
                    :render => new Method(ErrorMessageStories, :renderMessage),
                    :props => {
                        :msgYRatio => 0.55f,
                        :hintYRatio => 0.75f,
                        :errMsg => "Failed to load\nterrain data"
                    }
                },
                {
                    :name => "Long Single Line (Overflow Check)",
                    :render => new Method(ErrorMessageStories, :renderMessage),
                    :props => {
                        :msgYRatio => 0.55f,
                        :hintYRatio => 0.75f,
                        :errMsg => "Connection timed out while fetching"
                    }
                },
                {
                    :name => "Empty Message",
                    :render => new Method(ErrorMessageStories, :renderMessage),
                    :props => {
                        :msgYRatio => 0.55f,
                        :hintYRatio => 0.75f,
                        :errMsg => ""
                    }
                }
            ] as Array<Dictionary>
        );
    }

    function renderMessage(dc as Graphics.Dc, props as Dictionary) as Void {
        var cx = dc.getWidth() / 2;
        var h = dc.getHeight();
        var msgY = (h * (props[:msgYRatio] as Float)).toNumber();
        var hintY = (h * (props[:hintYRatio] as Float)).toNumber();
        var errMsg = props[:errMsg] as String;

        ErrorMessage.render(dc, cx, msgY, hintY, errMsg);
    }
}
