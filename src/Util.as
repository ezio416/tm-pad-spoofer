void Cleanup() {
    if (g_changed.Length == 0) {
        return;
    }

    trace("cleaning up unplugged devices...");

    auto App = cast<CTrackMania>(GetApp());

    if (false
        or App.InputPort is null
        or App.InputPort.Script_Pads.Length == 0
    ) {
        g_changed = {};
        return;
    }

    for (uint i = g_changed.Length; i --> 0;) {
        bool found = false;
        for (uint j = 0; j < App.InputPort.Script_Pads.Length; j++) {
            if (App.InputPort.Script_Pads[j].ControllerId == g_changed[i].id) {
                found = true;
                break;
            }
        }

        if (!found) {
            g_changed.RemoveAt(i);
        }
    }
}

CInputScriptPad::EPadType PopOriginalType(const int id) {
    for (uint i = g_changed.Length; i --> 0;) {
        if (id == g_changed[i].id) {
            const CInputScriptPad::EPadType type = g_changed[i].type;
            g_changed.RemoveAt(i);
            return type;
        }
    }

    return NO_PAD_TYPE;
}

void Reset() {
    if (g_changed.Length == 0) {
        return;
    }

    auto App = cast<CTrackMania>(GetApp());

    if (false
        or App.InputPort is null
        or App.InputPort.Script_Pads.Length == 0
    ) {
        g_changed = {};
        return;
    }

    trace("resetting pad types");

    for (uint i = 0; i < App.InputPort.Script_Pads.Length; i++) {
        CInputScriptPad@ Pad = App.InputPort.Script_Pads[i];

        const CInputScriptPad::EPadType original = PopOriginalType(App.InputPort.Script_Pads[i].ControllerId);
        if (original == NO_PAD_TYPE) {
            warn("didn't find id " + App.InputPort.Script_Pads[i].ControllerId);
            continue;
        }

        Set(Pad, original);
    }

    if (g_changed.Length > 0) {
        error("g_changed.Length > 0, please report this bug");

        for (uint i = 0; i < g_changed.Length; i++) {
            error("  " + tostring(g_changed[i]));
        }

        g_changed = {};
    }
}

void Set(CInputScriptPad@ Pad, const CInputScriptPad::EPadType type) {
    if (false
        or Pad is null
        or type == NO_PAD_TYPE
        or Pad.Type == type
    ) {
        return;
    }

    trace("setting pad (" + tostring(Pad.Type) + ") to (" + tostring(type) + ")");

    Dev::SetOffset(Pad, O_PAD_TYPE, int(type));
}
