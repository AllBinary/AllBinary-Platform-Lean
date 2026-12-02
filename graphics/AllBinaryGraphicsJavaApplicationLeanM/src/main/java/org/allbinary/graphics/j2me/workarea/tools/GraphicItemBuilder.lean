-- Generated Code Do Not Modify
-- package org.allbinary.graphics.j2me.workarea.tools
import AllBinaryJava
set_option linter.unusedVariables false
set_option maxHeartbeats 0
set_option maxRecDepth 20000


namespace jclass_GraphicItemBuilder

def jfields (this : JV) : JM JV := do
    pure JV.null

def jclinit : JM JV := do
    pure JV.null


def m_getInstance_1 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_node : JV := (JR.arg jargs 0)
    let mut l_graphicItemName : JV := (<- JR.call l_node "getNodeName_0" #[])
    if JR.truth (<- JR.eq (<- JR.call l_graphicItemName "compareTo_1" #[(<- JR.getField (<- JR.callStatic "PointsDomUtil" "getInstance_0" #[]) "LINES")]) (JV.int 0)) then
        return (<- JR.new "LinesGraphicItem" #[l_node])
    else
        throw (<- JR.new "Exception" #[(<- JR.concat (JV.str "Graphic Item Does Not Exist: ") l_graphicItemName)])
    pure JV.null


def jinit_0 (this : JV) (jargs : Array JV) : JM JV := do
    let _ <- JR.superInit "Object" this #[]
    let _ <- jfields this
    pure this

initialize JR.registerClass {
    name := "GraphicItemBuilder",
    javaName := "org.allbinary.graphics.j2me.workarea.tools.GraphicItemBuilder",
    super := "Object",
    interfaces := #[],
    isInterface := false,
    fields := #[],
    statics := #[],
    methods := #[
        ("getInstance_1", #["Node"], true, m_getInstance_1), 
        ("jinit_0", #[], false, jinit_0)],
    fieldInit := jfields,
    clinit := jclinit }

end jclass_GraphicItemBuilder


