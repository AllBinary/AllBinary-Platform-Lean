-- Generated Code Do Not Modify
-- package org.allbinary.logic.control.workflow
import AllBinaryJava
set_option linter.unusedVariables false
set_option maxHeartbeats 0
set_option maxRecDepth 20000


namespace jclass_RequestWorkFlowFactory

def jfields (this : JV) : JM JV := do
    pure JV.null

def jclinit : JM JV := do
    pure JV.null


def m_getInstance_4 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_request : JV := (JR.arg jargs 0)
    let mut l_response : JV := (JR.arg jargs 1)
    let mut l_servletConfig : JV := (JR.arg jargs 2)
    let mut l_servletContext : JV := (JR.arg jargs 3)
    let mut l_httpRequest : JV := l_request
    let mut l_requestCommand : JV := (<- JR.call l_httpRequest "getPathInfo_0" #[])
    let mut l_index : JV := (JR.asI (<- JR.call l_requestCommand "indexOf_1" #[(<- JR.getField (<- JR.callStatic "AbPathData" "getInstance_0" #[]) "SEPARATOR")]))
    let mut l_storeName : JV := (<- JR.call l_requestCommand "substring_2" #[(JV.int 0), l_index])
    let mut l_requestName : JV := (<- JR.call l_requestCommand "substring_2" #[l_index, (<- JR.call l_requestCommand "length_0" #[])])
    return (<- JR.call (<- JR.call (<- JR.callStatic "WorkFlowEntityFactory" "getInstance_0" #[]) "create2_0" #[]) "get_2" #[l_requestName, l_storeName])


def m_getInstance_2 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_hashMap : JV := (JR.arg jargs 0)
    let mut l_pageContext : JV := (JR.arg jargs 1)
    let mut l_workFlowName : JV := (<- JR.call (<- JR.call l_pageContext "getRequest_0" #[]) "getParameter_1" #[(<- JR.getField (<- JR.callStatic "WorkFlowData" "getInstance_0" #[]) "NAME")])
    let mut l_weblisketSession : JV := (<- JR.new "WeblisketSession" #[l_hashMap, l_pageContext])
    let mut l_storeName : JV := (<- JR.call l_weblisketSession "getStoreName_0" #[])
    return (<- JR.call (<- JR.call (<- JR.callStatic "WorkFlowEntityFactory" "getInstance_0" #[]) "create2_0" #[]) "get_2" #[l_workFlowName, l_storeName])


def jinit_0 (this : JV) (jargs : Array JV) : JM JV := do
    let _ <- JR.superInit "Object" this #[]
    let _ <- jfields this
    pure this

initialize JR.registerClass {
    name := "RequestWorkFlowFactory",
    javaName := "org.allbinary.logic.control.workflow.RequestWorkFlowFactory",
    super := "Object",
    interfaces := #[],
    isInterface := false,
    fields := #[],
    statics := #[],
    methods := #[
        ("getInstance_4", #["ServletRequest", "ServletResponse", "ServletConfig", "ServletContext"], true, m_getInstance_4), 
        ("getInstance_2", #["HashMap", "PageContext"], true, m_getInstance_2), 
        ("jinit_0", #[], false, jinit_0)],
    fieldInit := jfields,
    clinit := jclinit }

end jclass_RequestWorkFlowFactory


