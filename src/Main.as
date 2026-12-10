const CInputScriptPad::EPadType NO_PAD_TYPE  = CInputScriptPad::EPadType(-1);
const uint16                    O_PAD_TYPE   = Reflection::GetType("CInputScriptPad").GetMember("Type").Offset;
const string                    PLUGIN_COLOR = "\\$f0a";
const string                    PLUGIN_ICON  = Icons::Code;
Meta::Plugin@                   PLUGIN_META  = Meta::ExecutingPlugin();
const string                    PLUGIN_TITLE = PLUGIN_COLOR + PLUGIN_ICON + "\\$g " + PLUGIN_META.Name;

OriginalType[] g_changed;

void Main() {
    auto App = cast<CTrackMania>(GetApp());

    uint length = uint(-1);

    while (true) {
        yield();

        if (!S_Enabled) {
            Reset();
            continue;
        }

        if (false
            or App.InputPort is null
            or App.InputPort.Script_Pads.Length == 0
        ) {
            continue;
        }

        if (length != App.InputPort.Script_Pads.Length) {
            length = App.InputPort.Script_Pads.Length;
            Cleanup();
        }

        for (uint i = 0; i < App.InputPort.Script_Pads.Length; i++) {
            CInputScriptPad@ Pad = App.InputPort.Script_Pads[i];
            if (Pad.Type == S_Type) {
                continue;
            }

            bool found = false;
            for (uint j = 0; j < g_changed.Length; j++) {
                if (Pad.ControllerId == g_changed[j].id) {
                    found = true;
                    Set(Pad, S_Type);
                    break;
                }
            }
            if (!found) {
                g_changed.InsertLast(OriginalType(Pad));
                Set(Pad, S_Type);
            }
        }
    }
}

void OnDestroyed() {
    // warn("OnDestroyed");
    Reset();
}

void OnDisabled() {
    // warn("OnDisabled");
    Reset();
}

void OnSettingsChanged() {
    if (!S_Enabled) {
        Reset();
    }
}
