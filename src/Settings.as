[Setting category="General" name="Enabled"]
bool S_Enabled = false;

[Setting category="General" name="Pad type to force" afterrender="RenderDebug"]
CInputScriptPad::EPadType S_Type = CInputScriptPad::EPadType::Keyboard;

void RenderDebug() {
#if SIG_DEVELOPER
    if (UI::Button(Icons::Refresh + " Reload Plugin")) {
        Meta::ReloadPlugin(PLUGIN_META);
    }

    UI::SeparatorText("App.InputPort.Script_Pads");
    auto App = cast<CTrackMania>(GetApp());
    if (App.InputPort !is null) {
        for (uint i = 0; i < App.InputPort.Script_Pads.Length; i++) {
            CInputScriptPad@ Pad = App.InputPort.Script_Pads[i];
            UI::Text("CInputScriptPad(id " + Pad.ControllerId + ", type " + tostring(Pad.Type) + ")");
        }
    }

    UI::SeparatorText("g_changed");
    for (uint i = 0; i < g_changed.Length; i++) {
        UI::Text(tostring(g_changed[i]));
    }
#endif
}
