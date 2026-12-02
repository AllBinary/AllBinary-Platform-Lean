-- Generated Code Do Not Modify
-- package views.admin.workflow
import AllBinaryJava
set_option linter.unusedVariables false
set_option maxHeartbeats 0
set_option maxRecDepth 20000


namespace jclass_WorkFlowsView

def jfields (this : JV) : JM JV := do
    JR.setField this "logUtil_WorkFlowsView" (<- JR.callStatic "LogUtil" "getInstance_0" #[])
    pure JV.null

def jclinit : JM JV := do
    pure JV.null


def m_addDomNodeInterfaces_0 (this : JV) (jargs : Array JV) : JM JV := do
    let _ := (<- JR.callInherited this "WorkFlowsView" "addDomNodeInterface_1" #[this])
    pure JV.null


def m_view_0 (this : JV) (jargs : Array JV) : JM JV := do
    try
        let _ := (<- JR.call this "addDomNodeInterfaces_0" #[])
        return (<- JR.callSuper "HttpStoreComponentView" this "view_0" #[])
    catch jex0 =>
        if (<- JR.isInstanceOfAny jex0 #["Exception"]) then
            let mut l_e : JV := jex0
            if JR.truth (<- JR.call (<- JR.getStatic "LogConfigTypes" "LOGGING") "contains_1" #[(<- JR.getField (<- JR.callStatic "LogConfigTypeFactory" "getInstance_0" #[]) "TAGHELPERERROR")]) then
                let _ := (<- JR.call (<- JR.getField this "logUtil_WorkFlowsView") "put_4" #[(<- JR.getField (<- JR.getInherited this "WorkFlowsView" "commonStrings") "EXCEPTION"), this, (JV.str "view()"), l_e])
                pure ()
            throw l_e
        else
            throw jex0
    pure JV.null


def m_toXmlNode_1 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_document : JV := (JR.arg jargs 0)
    try
        let mut l_node : JV := (<- JR.call l_document "createElement_1" #[(<- JR.getField (<- JR.callStatic "WorkFlowData" "getInstance_0" #[]) "WORKFLOWS")])
        let mut l_size : JV := (JR.asI (<- JR.call (<- JR.getField this "workFlowsVector") "size_0" #[]))
        if true then
            let mut l_index : JV := (JR.asI (JV.int 0))
            repeat
                if !(JR.truth (<- JR.lt l_index l_size)) then break
                let mut l_workFlowInterface : JV := (<- JR.call (<- JR.getField this "workFlowsVector") "get_1" #[l_index])
                l_index := (JR.inc l_index)
                pure ()
            pure ()
        return l_node
    catch jex1 =>
        if (<- JR.isInstanceOfAny jex1 #["Exception"]) then
            let mut l_e : JV := jex1
            if JR.truth (<- JR.call (<- JR.getStatic "LogConfigTypes" "LOGGING") "contains_1" #[(<- JR.getField (<- JR.callStatic "LogConfigTypeFactory" "getInstance_0" #[]) "VIEWERROR")]) then
                let _ := (<- JR.call (<- JR.getField this "logUtil_WorkFlowsView") "put_4" #[(<- JR.getField (<- JR.getInherited this "WorkFlowsView" "commonStrings") "EXCEPTION"), this, (JV.str "toXmlNode()"), l_e])
                pure ()
            return JV.null
        else
            throw jex1
    pure JV.null


def jinit_1 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_transformInfoInterface : JV := (JR.arg jargs 0)
    let _ <- JR.superInit "HttpStoreComponentView" this #[l_transformInfoInterface]
    let _ <- jfields this
    JR.setField this "workFlowsVector" (<- JR.call (<- JR.call (<- JR.callStatic "WorkFlowEntityFactory" "getInstance_0" #[]) "create2_0" #[]) "get_1" #[(<- JR.call (<- JR.callInherited this "WorkFlowsView" "getWeblisketSession_0" #[]) "getStoreName_0" #[])])
    pure this

initialize JR.registerClass {
    name := "WorkFlowsView",
    javaName := "views.admin.workflow.WorkFlowsView",
    super := "HttpStoreComponentView",
    interfaces := #["DomNodeInterface"],
    isInterface := false,
    fields := #[("logUtil_WorkFlowsView", JV.null), ("workFlowsVector", JV.null)],
    statics := #[],
    methods := #[
        ("addDomNodeInterfaces_0", #[], false, m_addDomNodeInterfaces_0), 
        ("view_0", #[], false, m_view_0), 
        ("toXmlNode_1", #["Document"], false, m_toXmlNode_1), 
        ("jinit_1", #["TransformInfoInterface"], false, jinit_1)],
    fieldInit := jfields,
    clinit := jclinit }

end jclass_WorkFlowsView


