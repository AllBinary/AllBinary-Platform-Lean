-- Generated Code Do Not Modify
-- package org.allbinary.graphics.j2me.workarea.tools
import AllBinaryJava
set_option linter.unusedVariables false
set_option maxHeartbeats 0
set_option maxRecDepth 20000


namespace jclass_MouseStrings

def jfields (this : JV) : JM JV := do
    JR.setField this "MOUSE_PRESSED" (JV.str "mousePressed")
    JR.setField this "MOUSE_RELEASED" (JV.str "mouseReleased")
    JR.setField this "MOUSE_CLICKED" (JV.str "mouseClicked")
    JR.setField this "MOUSE_DRAGGED" (JV.str "mouseDragged")
    JR.setField this "MOUSE_MOVED" (JV.str "mouseMoved")
    JR.setField this "MOUSE_PRESSED_LABEL" (<- JR.concat (JV.str "MousePressed") (<- JR.getField (<- JR.callStatic "CommonSeps" "getInstance_0" #[]) "COLON_SEP"))
    JR.setField this "MOUSE_RELEASED_LABEL" (<- JR.concat (JV.str "MouseReleased") (<- JR.getField (<- JR.callStatic "CommonSeps" "getInstance_0" #[]) "COLON_SEP"))
    JR.setField this "MOUSE_CLICKED_LABEL" (<- JR.concat (JV.str "MouseClicked") (<- JR.getField (<- JR.callStatic "CommonSeps" "getInstance_0" #[]) "COLON_SEP"))
    JR.setField this "MOUSE_DRAGGED_LABEL" (<- JR.concat (JV.str "MouseDragged") (<- JR.getField (<- JR.callStatic "CommonSeps" "getInstance_0" #[]) "COLON_SEP"))
    JR.setField this "MOUSE_MOVED_LABEL" (<- JR.concat (JV.str "MouseMoved") (<- JR.getField (<- JR.callStatic "CommonSeps" "getInstance_0" #[]) "COLON_SEP"))
    pure JV.null

def jclinit : JM JV := do
    JR.setStatic "MouseStrings" "instance" (<- JR.new "MouseStrings" #[])
    pure JV.null


def m_getInstance_0 (this : JV) (jargs : Array JV) : JM JV := do
    return (<- JR.getStatic "MouseStrings" "instance")


def jinit_0 (this : JV) (jargs : Array JV) : JM JV := do
    let _ <- JR.superInit "Object" this #[]
    let _ <- jfields this
    pure this

initialize JR.registerClass {
    name := "MouseStrings",
    javaName := "org.allbinary.graphics.j2me.workarea.tools.MouseStrings",
    super := "Object",
    interfaces := #[],
    isInterface := false,
    fields := #[("MOUSE_PRESSED", JV.null), ("MOUSE_RELEASED", JV.null), ("MOUSE_CLICKED", JV.null), ("MOUSE_DRAGGED", JV.null), ("MOUSE_MOVED", JV.null), ("MOUSE_PRESSED_LABEL", JV.null), ("MOUSE_RELEASED_LABEL", JV.null), ("MOUSE_CLICKED_LABEL", JV.null), ("MOUSE_DRAGGED_LABEL", JV.null), ("MOUSE_MOVED_LABEL", JV.null)],
    statics := #[("instance", JV.null)],
    methods := #[
        ("getInstance_0", #[], true, m_getInstance_0), 
        ("jinit_0", #[], false, jinit_0)],
    fieldInit := jfields,
    clinit := jclinit }

end jclass_MouseStrings


