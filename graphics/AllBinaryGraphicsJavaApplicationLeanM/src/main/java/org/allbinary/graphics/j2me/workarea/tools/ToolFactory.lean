-- Generated Code Do Not Modify
-- package org.allbinary.graphics.j2me.workarea.tools
import AllBinaryJava
set_option linter.unusedVariables false
set_option maxHeartbeats 0
set_option maxRecDepth 20000


namespace jclass_ToolFactory

def jfields (this : JV) : JM JV := do
    JR.setField this "logUtil" (<- JR.callStatic "LogUtil" "getInstance_0" #[])
    JR.setField this "commonStrings" (<- JR.callStatic "CommonStrings" "getInstance_0" #[])
    JR.setField this "selectedTool" JV.null
    JR.setField this "tool" JV.null
    JR.setField this "SELECTED_LABEL" (JV.str "Selected: ")
    pure JV.null

def jclinit : JM JV := do
    JR.setStatic "ToolFactory" "instance" (<- JR.new "ToolFactory" #[])
    pure JV.null


def m_getInstance_0 (this : JV) (jargs : Array JV) : JM JV := do
    return (<- JR.getStatic "ToolFactory" "instance")


def m_setSelectedTool_1 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_tool : JV := (JR.arg jargs 0)
    try
        let _ := (<- JR.call (<- JR.callStatic "StatusFactory" "getInstance_0" #[]) "setStatus_1" #[(<- JR.concat (<- JR.getField this "SELECTED_LABEL") l_tool)])
        JR.setField this "tool" l_tool
        pure ()
    catch jex0 =>
        if (<- JR.isInstanceOfAny jex0 #["Exception"]) then
            let mut l_e : JV := jex0
            let _ := (<- JR.call (<- JR.getField this "logUtil") "put_4" #[(<- JR.getField (<- JR.getField this "commonStrings") "EXCEPTION"), this, (JV.str "setSelectionTool"), l_e])
            pure ()
        else
            throw jex0
    pure JV.null


def m_getSelectedToolFactory_0 (this : JV) (jargs : Array JV) : JM JV := do
    let _ := (<- JR.call (<- JR.callStatic "StatusFactory" "getInstance_0" #[]) "setStatus_1" #[(<- JR.concat (JV.str "Tool In Use: ") (<- JR.getField this "tool"))])
    if JR.truth (<- JR.ne (<- JR.getField this "tool") JV.null) then
        JR.setField this "selectedTool" (<- JR.call (<- JR.callStatic "GraphicItemFactory" "getInstance_0" #[]) "getInstance_1" #[(<- JR.getField this "tool")])
        let _ := (<- JR.call (<- JR.getField this "logUtil") "putF_3" #[(<- JR.concat (JV.str "New Tool: ") (<- JR.getField this "selectedTool")), this, (JV.str "getSelectedToolFactory")])
        return (<- JR.getField this "selectedTool")
    else
        return JV.null
    pure JV.null


def jinit_0 (this : JV) (jargs : Array JV) : JM JV := do
    let _ <- JR.superInit "Object" this #[]
    let _ <- jfields this
    pure this

initialize JR.registerClass {
    name := "ToolFactory",
    javaName := "org.allbinary.graphics.j2me.workarea.tools.ToolFactory",
    super := "Object",
    interfaces := #[],
    isInterface := false,
    fields := #[("logUtil", JV.null), ("commonStrings", JV.null), ("selectedTool", JV.null), ("tool", JV.null), ("SELECTED_LABEL", JV.null)],
    statics := #[("instance", JV.null)],
    methods := #[
        ("getInstance_0", #[], true, m_getInstance_0), 
        ("setSelectedTool_1", #["String"], false, m_setSelectedTool_1), 
        ("getSelectedToolFactory_0", #[], false, m_getSelectedToolFactory_0), 
        ("jinit_0", #[], false, jinit_0)],
    fieldInit := jfields,
    clinit := jclinit }

end jclass_ToolFactory


