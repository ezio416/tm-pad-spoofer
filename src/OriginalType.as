class OriginalType {
    int                       id;
    CInputScriptPad::EPadType type;

    OriginalType() {
        id   = -1;
        type = NO_PAD_TYPE;
    }

    OriginalType(CInputScriptPad@ Pad) {
        this.id   = Pad.ControllerId;
        this.type = Pad.Type;
    }

    string ToString() const {
        return "OriginalType(id " + id + ", type " + tostring(type) + ")";
    }
}
