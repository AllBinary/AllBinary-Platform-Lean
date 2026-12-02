-- Generated Code Do Not Modify
-- package org.allbinary.graphics.j2me.workarea
import AllBinaryJava
set_option linter.unusedVariables false
set_option maxHeartbeats 0
set_option maxRecDepth 20000


namespace jclass_WorkAreaDom

def jfields (this : JV) : JM JV := do
    pure JV.null

def jclinit : JM JV := do
    pure JV.null


def m_getName_0 (this : JV) (jargs : Array JV) : JM JV := do
    return (<- JR.getField this "name")


def m_getCanvasNodes_0 (this : JV) (jargs : Array JV) : JM JV := do
    return (<- JR.getField this "canvasNodeList")


def jinit_1 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_document : JV := (JR.arg jargs 0)
    let _ <- JR.superInit "Object" this #[]
    let _ <- jfields this
    let mut l_workAreaNodeList : JV := (<- JR.call l_document "getElementsByTagName_1" #[(<- JR.getStatic "WorkAreaDom" "WORKAREA")])
    if JR.truth (<- JR.ne l_workAreaNodeList JV.null) then
        let mut l_numberOfworkAreas : JV := (JR.asI (<- JR.call l_workAreaNodeList "getLength_0" #[]))
        if JR.truth (<- JR.eq l_numberOfworkAreas (JV.int 1)) then
            let mut l_numberOfNodes : JV := (JR.asI (<- JR.call l_workAreaNodeList "getLength_0" #[]))
            let mut l_nameNode : JV := (<- JR.call (<- JR.callStatic "DomHelper" "getInstance_0" #[]) "searchNodeList_2" #[(<- JR.getStatic "WorkAreaDom" "NAME"), (<- JR.call (<- JR.call l_workAreaNodeList "item_1" #[(JV.int 0)]) "getChildNodes_0" #[])])
            let mut l_nameTextNode : JV := (<- JR.call l_nameNode "getFirstChild_0" #[])
            JR.setField this "name" (<- JR.call l_nameTextNode "getNodeValue_0" #[])
            pure ()
        else
            throw (<- JR.new "Exception" #[(<- JR.concat (JV.str "Wrong Number of WorkAreas: ") l_numberOfworkAreas)])
        JR.setField this "canvasNodeList" (<- JR.call (<- JR.callStatic "DomHelper" "getInstance_0" #[]) "getChildrenWithoutTextNodes_2" #[(<- JR.getStatic "WorkAreaDom" "FRAMES"), (<- JR.call (<- JR.call l_workAreaNodeList "item_1" #[(JV.int 0)]) "getChildNodes_0" #[])])
        pure ()
    else
        throw (<- JR.new "Exception" #[(JV.str "workArea Node Not Found")])
    pure this

initialize JR.registerClass {
    name := "WorkAreaDom",
    javaName := "org.allbinary.graphics.j2me.workarea.WorkAreaDom",
    super := "Object",
    interfaces := #[],
    isInterface := false,
    fields := #[("name", JV.null), ("canvasNodeList", JV.null)],
    statics := #[("WORKAREA", (JV.str "workArea")), ("NAME", (JV.str "name")), ("FRAMES", (JV.str "frames"))],
    methods := #[
        ("getName_0", #[], false, m_getName_0), 
        ("getCanvasNodes_0", #[], false, m_getCanvasNodes_0), 
        ("jinit_1", #["Document"], false, jinit_1)],
    fieldInit := jfields,
    clinit := jclinit }

end jclass_WorkAreaDom


