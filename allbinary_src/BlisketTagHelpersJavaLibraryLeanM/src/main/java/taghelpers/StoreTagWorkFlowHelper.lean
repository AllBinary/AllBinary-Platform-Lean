-- Generated Code Do Not Modify
-- package taghelpers
import AllBinaryJava
set_option linter.unusedVariables false
set_option maxHeartbeats 0
set_option maxRecDepth 20000


namespace jclass_StoreTagWorkFlowHelper

def jfields (this : JV) : JM JV := do
    JR.setField this "logUtil" (<- JR.callStatic "LogUtil" "getInstance_0" #[])
    JR.setField this "abeClientInformation" (<- JR.callStatic "ServiceClientInformationInterfaceFactory" "getInstance_0" #[])
    pure JV.null

def jclinit : JM JV := do
    pure JV.null


def m_process_0 (this : JV) (jargs : Array JV) : JM JV := do
    try
        if JR.truth (<- JR.call (<- JR.getStatic "LogConfigTypes" "LOGGING") "contains_1" #[(<- JR.getField (<- JR.callStatic "LogConfigTypeFactory" "getInstance_0" #[]) "TAGHELPER")]) then
            let _ := (<- JR.call (<- JR.getField this "logUtil") "putF_3" #[(JV.str "Process"), this, (<- JR.getField (<- JR.getInherited this "StoreTagWorkFlowHelper" "commonStrings") "PROCESS")])
            pure ()
        return (<- JR.call (<- JR.getField this "storeWorkFlowInterface") "process_0" #[])
    catch jex0 =>
        if (<- JR.isInstanceOfAny jex0 #["Exception"]) then
            let mut l_e : JV := jex0
            let mut l_error : JV := (JV.str "Failed to process workflow: ")
            if JR.truth (<- JR.call (<- JR.getStatic "LogConfigTypes" "LOGGING") "contains_1" #[(<- JR.getField (<- JR.callStatic "LogConfigTypeFactory" "getInstance_0" #[]) "SQLTAGSERROR")]) then
                let _ := (<- JR.call (<- JR.getField this "logUtil") "put_4" #[(<- JR.getField (<- JR.getInherited this "StoreTagWorkFlowHelper" "commonStrings") "EXCEPTION"), this, (JV.str "view()"), l_e])
                pure ()
            throw l_e
        else
            throw jex0
    pure JV.null


def jinit_2 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_hashMap : JV := (JR.arg jargs 0)
    let mut l_pageContext : JV := (JR.arg jargs 1)
    let _ <- JR.superInit "TagHelper" this #[]
    let _ <- jfields this
    if JR.truth (<- JR.call (<- JR.getStatic "LogConfigTypes" "LOGGING") "contains_1" #[(<- JR.getField (<- JR.callStatic "LogConfigTypeFactory" "getInstance_0" #[]) "TAGHELPER")]) then
        let _ := (<- JR.call (<- JR.getField this "logUtil") "putF_3" #[(<- JR.concat (JV.str "Properties: ") (<- JR.call l_hashMap "toString_0" #[])), this, (JV.str "StoreTagWorkFlowHelper()")])
        pure ()
    JR.setField this "storeWorkFlowInterface" (<- JR.call (<- JR.callStatic "StoreTagWorkFlowFactory" "getInstance_0" #[]) "getInstance_3" #[(<- JR.getField this "abeClientInformation"), l_hashMap, l_pageContext])
    pure this

initialize JR.registerClass {
    name := "StoreTagWorkFlowHelper",
    javaName := "taghelpers.StoreTagWorkFlowHelper",
    super := "TagHelper",
    interfaces := #[],
    isInterface := false,
    fields := #[("logUtil", JV.null), ("abeClientInformation", JV.null), ("storeWorkFlowInterface", JV.null)],
    statics := #[],
    methods := #[
        ("process_0", #[], false, m_process_0), 
        ("jinit_2", #["HashMap", "PageContext"], false, jinit_2)],
    fieldInit := jfields,
    clinit := jclinit }

end jclass_StoreTagWorkFlowHelper


