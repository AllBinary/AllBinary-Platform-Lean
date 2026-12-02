-- Generated Code Do Not Modify
-- package org.allbinary.game.layer
import AllBinaryJava
set_option linter.unusedVariables false
set_option maxHeartbeats 0
set_option maxRecDepth 20000


namespace jclass_LinePathRelativeAnimation

def jfields (this : JV) : JM JV := do
    pure JV.null

def jclinit : JM JV := do
    JR.setStatic "LinePathRelativeAnimation" "instanceC" (<- JR.new "LinePathRelativeAnimation" #[])
    pure JV.null


def m_getInstance_0 (this : JV) (jargs : Array JV) : JM JV := do
    return (<- JR.getStatic "LinePathRelativeAnimation" "instanceC")


def m_paint_4 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_graphics : JV := (JR.arg jargs 0)
    let mut l_point : JV := (JR.arg jargs 1)
    let mut l_nextPoint : JV := (JR.arg jargs 2)
    let mut l_tiledLayer : JV := (JR.arg jargs 3)
    let _ := (<- JR.call l_graphics "drawLine_4" #[(<- JR.sub (<- JR.call l_nextPoint "getX_0" #[]) (<- JR.call l_tiledLayer "getXP_0" #[])), (<- JR.sub (<- JR.call l_nextPoint "getY_0" #[]) (<- JR.call l_tiledLayer "getYP_0" #[])), (<- JR.sub (<- JR.call l_point "getX_0" #[]) (<- JR.call l_tiledLayer "getXP_0" #[])), (<- JR.sub (<- JR.call l_point "getY_0" #[]) (<- JR.call l_tiledLayer "getYP_0" #[]))])
    pure JV.null


def jinit_0 (this : JV) (jargs : Array JV) : JM JV := do
    let _ <- JR.superInit "LinePathAnimation" this #[]
    let _ <- jfields this
    pure this

initialize JR.registerClass {
    name := "LinePathRelativeAnimation",
    javaName := "org.allbinary.game.layer.LinePathRelativeAnimation",
    super := "LinePathAnimation",
    interfaces := #[],
    isInterface := false,
    fields := #[],
    statics := #[("instanceC", JV.null)],
    methods := #[
        ("getInstance_0", #[], true, m_getInstance_0), 
        ("paint_4", #["Graphics", "GPoint", "GPoint", "Layer"], false, m_paint_4), 
        ("jinit_0", #[], false, jinit_0)],
    fieldInit := jfields,
    clinit := jclinit }

end jclass_LinePathRelativeAnimation


