-- Generated Code Do Not Modify
-- package org.allbinary.media.graphics.geography.map
import AllBinaryJava
set_option linter.unusedVariables false
set_option maxHeartbeats 0
set_option maxRecDepth 20000


namespace jclass_ColorFromEventUtil

def jfields (this : JV) : JM JV := do
    JR.setField this "YELLOW" (<- JR.getField (<- JR.callStatic "BasicColorFactory" "getInstance_0" #[]) "YELLOW")
    JR.setField this "COLOR_INT" (JR.asI (<- JR.call (<- JR.getField this "YELLOW") "intValue_0" #[]))
    pure JV.null

def jclinit : JM JV := do
    JR.setStatic "ColorFromEventUtil" "instance" (<- JR.new "ColorFromEventUtil" #[])
    pure JV.null


def m_getInstance_0 (this : JV) (jargs : Array JV) : JM JV := do
    return (<- JR.getStatic "ColorFromEventUtil" "instance")


def m_getForegroundColor_1 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_gameCanvasInterface : JV := (JR.arg jargs 0)
    let mut l_color : JV := (<- JR.getField this "YELLOW")
    let mut l_geographicMapCompositeInterface : JV := (<- JR.call l_gameCanvasInterface "getLayerManager_0" #[])
    let mut l_geographicMapInterface : JV := (<- JR.aget (<- JR.call l_geographicMapCompositeInterface "getGeographicMapInterface_0" #[]) (JV.int 0))
    if JR.truth (<- JR.ne l_geographicMapInterface JV.null) then
        let mut l_foregroundBasicColor : JV := (<- JR.call l_geographicMapInterface "getForegroundBasicColor_0" #[])
        l_color := l_foregroundBasicColor
        pure ()
    return l_color


def jinit_0 (this : JV) (jargs : Array JV) : JM JV := do
    let _ <- JR.superInit "Object" this #[]
    let _ <- jfields this
    pure this

initialize JR.registerClass {
    name := "ColorFromEventUtil",
    javaName := "org.allbinary.media.graphics.geography.map.ColorFromEventUtil",
    super := "Object",
    interfaces := #[],
    isInterface := false,
    fields := #[("YELLOW", JV.null), ("COLOR_INT", (JV.int 0))],
    statics := #[("instance", JV.null)],
    methods := #[
        ("getInstance_0", #[], true, m_getInstance_0), 
        ("getForegroundColor_1", #["AllBinaryGameCanvas"], false, m_getForegroundColor_1), 
        ("jinit_0", #[], false, jinit_0)],
    fieldInit := jfields,
    clinit := jclinit }

end jclass_ColorFromEventUtil


