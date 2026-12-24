import Toybox.Graphics;
import Toybox.Lang;
import Features.Details;
import Shared.Core.Enums.TargetMode;

(:story)
module DetailsRenderStories {
    function getMeta() as Dictionary {
        return {
            :title => "Features/Details/DetailsRender",
            :capture => {
                :settleMs => 400
            }
        };
    }

    function getStories() as Array<Dictionary> {
        return (
            [
                {
                    :name => "Sun Mode",
                    :render => new Method(DetailsRenderStories, :renderDetails),
                    :props => {
                        :mode => TargetMode.SUN,
                        :sunriseStr => "05:42",
                        :sunsetStr => "18:24",
                        :elevStr => "142° / 12.5°"
                    }
                },
                {
                    :name => "Moon Mode (Full Moon)",
                    :render => new Method(DetailsRenderStories, :renderDetails),
                    :props => {
                        :mode => TargetMode.MOON,
                        :sunriseStr => "19:15",
                        :sunsetStr => "06:48",
                        :elevStr => "215° / 8.2°",
                        :illumStr => "98%",
                        :fraction => 0.98f,
                        :phase => 0.48f
                    }
                },
                {
                    :name => "Moon Mode (Crescent)",
                    :render => new Method(DetailsRenderStories, :renderDetails),
                    :props => {
                        :mode => TargetMode.MOON,
                        :sunriseStr => "09:30",
                        :sunsetStr => "22:10",
                        :elevStr => "268° / 4.0°",
                        :illumStr => "22%",
                        :fraction => 0.22f,
                        :phase => 0.15f
                    }
                },
                {
                    :name => "Sun Mode (Long Strings)",
                    :render => new Method(DetailsRenderStories, :renderDetails),
                    :props => {
                        :mode => TargetMode.SUN,
                        :sunriseStr => "05:42 AM",
                        :sunsetStr => "06:24 PM",
                        :elevStr => "359° / +18.5°"
                    }
                },
                {
                    :name => "No Data (Empty)",
                    :render => new Method(DetailsRenderStories, :renderDetails),
                    :capture => {
                        :settleMs => 250
                    },
                    :props => {
                        :hasData => false,
                        :mode => TargetMode.SUN
                    }
                }
            ] as Array<Dictionary>
        );
    }

    function renderDetails(dc as Graphics.Dc, props as Dictionary) as Void {
        var renderProps = buildDetailsProps(dc, props);
        DetailsRender.render(dc, renderProps);
    }

    function buildDetailsProps(
        dc as Graphics.Dc,
        props as Dictionary
    ) as Array {
        var w = dc.getWidth();
        var h = dc.getHeight();
        var rawHasData = props.get(:hasData);
        var hasData =
            rawHasData instanceof Lang.Boolean ? rawHasData as Boolean : true;

        var indices =
            [
                DetailsProps.W,
                DetailsProps.H,
                DetailsProps.HAS_DATA,
                DetailsProps.MODE,
                DetailsProps.LAYOUT_CTX,
                DetailsProps.SUNRISE_STR,
                DetailsProps.SUNSET_STR,
                DetailsProps.ELEV_STR,
                DetailsProps.ILLUM_STR,
                DetailsProps.FRACTION,
                DetailsProps.PHASE
            ] as Array<Number>;

        var maxIdx = 0;
        for (var i = 0; i < indices.size(); i++) {
            if (indices[i] > maxIdx) {
                maxIdx = indices[i];
            }
        }

        var arr = new [maxIdx + 1];
        arr[DetailsProps.W] = w;
        arr[DetailsProps.H] = h;
        arr[DetailsProps.HAS_DATA] = hasData;

        if (hasData) {
            var mode = props[:mode] as Number;
            arr[DetailsProps.MODE] = mode;
            arr[DetailsProps.LAYOUT_CTX] = createLayoutCtx(w);
            arr[DetailsProps.SUNRISE_STR] = props[:sunriseStr] as String;
            arr[DetailsProps.SUNSET_STR] = props[:sunsetStr] as String;
            arr[DetailsProps.ELEV_STR] = props[:elevStr] as String;

            if (mode == TargetMode.MOON) {
                arr[DetailsProps.ILLUM_STR] = props[:illumStr] as String;
                arr[DetailsProps.FRACTION] = props[:fraction] as Float;
                arr[DetailsProps.PHASE] = props[:phase] as Float;
            }
        }

        return arr;
    }

    function createLayoutCtx(w as Number) as Array {
        // iconFont は実プロジェクトのカスタムフォント (WatchUi.loadResource(Rez.Fonts.xxx)) に差し替えてください
        var iconFont = Graphics.FONT_MEDIUM;
        return [w, Graphics.FONT_XTINY, Graphics.FONT_SMALL, iconFont];
    }
}
