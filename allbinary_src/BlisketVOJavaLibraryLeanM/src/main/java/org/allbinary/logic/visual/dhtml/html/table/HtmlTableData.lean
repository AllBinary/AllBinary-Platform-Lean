-- Generated Code Do Not Modify
-- package org.allbinary.logic.visual.dhtml.html.table
import AllBinaryJava
set_option linter.unusedVariables false
set_option maxHeartbeats 0
set_option maxRecDepth 20000


namespace jclass_HtmlTableData

def jfields (this : JV) : JM JV := do
    JR.setField this "LEFT" (<- JR.getField (<- JR.callStatic "CommonStrings" "getInstance_0" #[]) "LEFT")
    JR.setField this "RIGHT" (<- JR.getField (<- JR.callStatic "CommonStrings" "getInstance_0" #[]) "RIGHT")
    JR.setField this "NONE" (JV.str "none")
    JR.setField this "TOP" (JV.str "top")
    JR.setField this "BOTTOM" (JV.str "bottom")
    JR.setField this "TOPBOT" (JV.str "topbot")
    JR.setField this "SIDES" (JV.str "sides")
    JR.setField this "ALL" (JV.str "all")
    JR.setField this "BORDERED" (JV.str "border")
    JR.setField this "BASIC" (JV.str "basic")
    JR.setField this "ROWS" (JV.str "rows")
    JR.setField this "FRAMES" (<- JR.arrayOf "L" #[(<- JR.getField this "NONE"), (<- JR.getField this "TOP"), (<- JR.getField this "BOTTOM"), (<- JR.getField this "TOPBOT"), (<- JR.getField this "SIDES"), (<- JR.getField this "ALL"), (<- JR.getField this "BORDERED")])
    pure JV.null

def jclinit : JM JV := do
    JR.setStatic "HtmlTableData" "instance" (<- JR.new "HtmlTableData" #[])
    pure JV.null


def m_getInstance_0 (this : JV) (jargs : Array JV) : JM JV := do
    return (<- JR.getStatic "HtmlTableData" "instance")


def jinit_0 (this : JV) (jargs : Array JV) : JM JV := do
    let _ <- JR.superInit "Object" this #[]
    let _ <- jfields this
    pure this

initialize JR.registerClass {
    name := "HtmlTableData",
    javaName := "org.allbinary.logic.visual.dhtml.html.table.HtmlTableData",
    super := "Object",
    interfaces := #[],
    isInterface := false,
    fields := #[("LEFT", JV.null), ("RIGHT", JV.null), ("NONE", JV.null), ("TOP", JV.null), ("BOTTOM", JV.null), ("TOPBOT", JV.null), ("SIDES", JV.null), ("ALL", JV.null), ("BORDERED", JV.null), ("BASIC", JV.null), ("ROWS", JV.null), ("FRAMES", JV.null)],
    statics := #[("instance", JV.null)],
    methods := #[
        ("getInstance_0", #[], true, m_getInstance_0), 
        ("jinit_0", #[], false, jinit_0)],
    fieldInit := jfields,
    clinit := jclinit }

end jclass_HtmlTableData


