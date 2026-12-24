import Toybox.Graphics;
import Toybox.Lang;
import Features.Settings;
import Features.Settings.SettingsConfig;
import Shared.Core.Consts.ToggleValues;

(:story)
module SettingsRenderStories {
    function getMeta() as Dictionary {
        return {
            :title => "Features/Settings/SettingsRender",
            :capture => {
                :settleMs => 400
            }
        };
    }

    function getStories() as Array<Dictionary> {
        return (
            [
                {
                    :name => "Cursor on Toggle (ON)",
                    :render => new Method(
                        SettingsRenderStories,
                        :renderDefaultSettings
                    )
                },
                {
                    :name => "Cursor on ValueSelector",
                    :render => new Method(
                        SettingsRenderStories,
                        :renderSettings
                    ),
                    :props => {
                        :cursor => 1,
                        :unitIndex => 1
                    }
                },
                {
                    :name => "Toggle OFF State",
                    :render => new Method(
                        SettingsRenderStories,
                        :renderSettings
                    ),
                    :props => {
                        :animOn => false,
                        :unitIndex => 2
                    }
                },
                {
                    :name => "Long Labels & Values (Overflow Check)",
                    :render => new Method(
                        SettingsRenderStories,
                        :renderSettings
                    ),
                    :props => {
                        :cursor => 1,
                        :preset => :long
                    }
                },
                {
                    :name => "Empty Settings",
                    :render => new Method(
                        SettingsRenderStories,
                        :renderSettings
                    ),
                    :capture => { :settleMs => 250 },
                    :props => { :preset => :empty }
                }
            ] as Array<Dictionary>
        );
    }

    function renderDefaultSettings(dc as Graphics.Dc) as Void {
        renderSettings(dc, ({}) as Dictionary);
    }

    function renderSettings(dc as Graphics.Dc, props as Dictionary) as Void {
        var renderProps = buildSettingsProps(dc, props);
        SettingsRender.render(dc, renderProps);
    }

    function buildSettingsProps(
        dc as Graphics.Dc,
        props as Dictionary
    ) as Array {
        var w = dc.getWidth();
        var h = dc.getHeight();
        var cx = w / 2;
        var rowWidth = (w * 0.78).toNumber();
        var startX = cx - rowWidth / 2;
        var settingsLabelY = (h * 0.14).toNumber();
        var startY = (h * 0.24).toNumber();

        var rawCursor = props.get(:cursor);
        var cursor = rawCursor instanceof Lang.Number ? rawCursor as Number : 0;
        var rawPreset = props.get(:preset);
        var preset =
            rawPreset instanceof Lang.Symbol ? rawPreset as Symbol : :standard;
        var rawAnimOn = props.get(:animOn);
        var animOn =
            rawAnimOn instanceof Lang.Boolean ? rawAnimOn as Boolean : true;
        var rawUnitIndex = props.get(:unitIndex);
        var unitIndex =
            rawUnitIndex instanceof Lang.Number ? rawUnitIndex as Number : 0;

        var settings = createMockSettings(preset);
        var cachedValues = {
            :anim => animOn ? ToggleValues.ON : "OFF",
            :unit => unitIndex,
            :notify => animOn ? ToggleValues.ON : "OFF"
        };

        var indices =
            [
                SettingsProps.CX,
                SettingsProps.ROW_WIDTH,
                SettingsProps.START_X,
                SettingsProps.START_Y,
                SettingsProps.SETTINGS_LABEL_Y,
                SettingsProps.CURSOR,
                SettingsProps.SETTINGS_ARRAY,
                SettingsProps.CACHED_VALUES
            ] as Array<Number>;

        var maxIdx = 0;
        for (var i = 0; i < indices.size(); i++) {
            if (indices[i] > maxIdx) {
                maxIdx = indices[i];
            }
        }

        var arr = new [maxIdx + 1];
        arr[SettingsProps.CX] = cx;
        arr[SettingsProps.ROW_WIDTH] = rowWidth;
        arr[SettingsProps.START_X] = startX;
        arr[SettingsProps.START_Y] = startY;
        arr[SettingsProps.SETTINGS_LABEL_Y] = settingsLabelY;
        arr[SettingsProps.CURSOR] = cursor;
        arr[SettingsProps.SETTINGS_ARRAY] = settings;
        arr[SettingsProps.CACHED_VALUES] = cachedValues;

        return arr;
    }

    function createMockSettings(preset as Symbol) as Array<Dictionary> {
        if (preset == :empty) {
            return [] as Array<Dictionary>;
        }

        if (preset == :long) {
            return (
                [
                    {
                        SettingsConfig.ID => :anim,
                        SettingsConfig.TYPE => SettingsConfig.TYPE_TOGGLE,
                        SettingsConfig.LABEL => "Background Sparkle Animation"
                    },
                    {
                        SettingsConfig.ID => :unit,
                        SettingsConfig.TYPE => SettingsConfig.TYPE_SELECTOR,
                        SettingsConfig.LABEL => "Elevation Display Format",
                        SettingsConfig.OPTIONS => [
                            { :label => "Degrees & Minutes" },
                            { :label => "Decimal" }
                        ] as Array<Dictionary>
                    }
                ] as Array<Dictionary>
            );
        }

        return (
            [
                {
                    SettingsConfig.ID => :anim,
                    SettingsConfig.TYPE => SettingsConfig.TYPE_TOGGLE,
                    SettingsConfig.LABEL => "Animation"
                },
                {
                    SettingsConfig.ID => :unit,
                    SettingsConfig.TYPE => SettingsConfig.TYPE_SELECTOR,
                    SettingsConfig.LABEL => "Distance",
                    SettingsConfig.OPTIONS => [
                        { :label => "km" },
                        { :label => "mi" },
                        { :label => "nm" }
                    ] as Array<Dictionary>
                },
                {
                    SettingsConfig.ID => :notify,
                    SettingsConfig.TYPE => SettingsConfig.TYPE_TOGGLE,
                    SettingsConfig.LABEL => "Alert"
                }
            ] as Array<Dictionary>
        );
    }
}
