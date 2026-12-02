-- Generated Code Do Not Modify
-- package org.allbinary.logic.control.workflow
import AllBinaryJava
set_option linter.unusedVariables false
set_option maxHeartbeats 0
set_option maxRecDepth 20000


namespace jclass_StoreTagWorkFlowFactory

def jfields (this : JV) : JM JV := do
    JR.setField this "logUtil" (<- JR.callStatic "LogUtil" "getInstance_0" #[])
    pure JV.null

def jclinit : JM JV := do
    JR.setStatic "StoreTagWorkFlowFactory" "instance" (<- JR.new "StoreTagWorkFlowFactory" #[])
    pure JV.null


def m_getInstance_0 (this : JV) (jargs : Array JV) : JM JV := do
    return (<- JR.getStatic "StoreTagWorkFlowFactory" "instance")


def m_getInstance_3 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_abeClientInformation : JV := (JR.arg jargs 0)
    let mut l_propertiesHashMap : JV := (JR.arg jargs 1)
    let mut l_pageContext : JV := (JR.arg jargs 2)
    try
        let mut l_workFlowClassName : JV := (<- JR.call l_propertiesHashMap "get_1" #[(<- JR.getStatic "DynamicObjectData" "NAME")])
        if JR.truth (<- JR.call (<- JR.getStatic "LogConfigTypes" "LOGGING") "contains_1" #[(<- JR.getField (<- JR.callStatic "LogConfigTypeFactory" "getInstance_0" #[]) "TAGHELPERFACTORY")]) then
            let mut l_stringBuffer : JV := (<- JR.new "StringMaker" #[])
            let _ := (<- JR.call l_stringBuffer "append_1" #[(JV.str "Creating WorkFlow: ")])
            let _ := (<- JR.call l_stringBuffer "append_1" #[l_workFlowClassName])
            let _ := (<- JR.call l_stringBuffer "append_1" #[(JV.str "->")])
            let _ := (<- JR.call l_stringBuffer "append_1" #[(<- JR.call (<- JR.call (<- JR.getStatic "StoreTagWorkFlowFactory" "instance") "getClass_0" #[]) "getName_0" #[])])
            let mut l_commonStrings : JV := (<- JR.callStatic "CommonStrings" "getInstance_0" #[])
            let _ := (<- JR.call (<- JR.getField this "logUtil") "putF_3" #[(<- JR.call l_stringBuffer "toString_0" #[]), this, (<- JR.getField l_commonStrings "GET_INSTANCE")])
            pure ()
        let mut l_params : JV := (<- JR.newArray "L" 1 #[(JV.int 2)])
        let mut l_classes : JV := (<- JR.newArray "L" 1 #[(JV.int 2)])
        JR.aset l_classes (JV.int 0) (<- JR.call l_propertiesHashMap "getClass_0" #[])
        JR.aset l_classes (JV.int 1) (<- JR.call (<- JR.callStatic "AbeFactory" "getInstance_0" #[]) "getClass_2" #[l_abeClientInformation, (JV.str "javax.servlet.jsp.PageContext")])
        JR.aset l_params (JV.int 0) l_propertiesHashMap
        JR.aset l_params (JV.int 1) l_pageContext
        return (<- JR.call (<- JR.callStatic "AbeFactory" "getInstance_0" #[]) "getInstance_4" #[l_abeClientInformation, l_workFlowClassName, l_classes, l_params])
    catch jex0 =>
        if (<- JR.isInstanceOfAny jex0 #["LicensingException"]) then
            let mut l_e : JV := jex0
            if JR.truth (<- JR.call (<- JR.getStatic "LogConfigTypes" "LOGGING") "contains_1" #[(<- JR.getField (<- JR.callStatic "LogConfigTypeFactory" "getInstance_0" #[]) "TAGHELPERFACTORYERROR")]) then
                let mut l_workFlowClassName : JV := (<- JR.call l_propertiesHashMap "get_1" #[(<- JR.getStatic "DynamicObjectData" "NAME")])
                let mut l_stringBuffer : JV := (<- JR.new "StringMaker" #[])
                let _ := (<- JR.call l_stringBuffer "append_1" #[(JV.str "Error Creating WorkFlow: ")])
                let _ := (<- JR.call l_stringBuffer "append_1" #[l_workFlowClassName])
                let _ := (<- JR.call l_stringBuffer "append_1" #[(JV.str "->")])
                let _ := (<- JR.call l_stringBuffer "append_1" #[(<- JR.call (<- JR.call (<- JR.getStatic "StoreTagWorkFlowFactory" "instance") "getClass_0" #[]) "getName_0" #[])])
                let mut l_commonStrings : JV := (<- JR.callStatic "CommonStrings" "getInstance_0" #[])
                let _ := (<- JR.call (<- JR.getField this "logUtil") "put_4" #[(<- JR.call l_stringBuffer "toString_0" #[]), this, (<- JR.getField l_commonStrings "GET_INSTANCE"), l_e])
                pure ()
            throw l_e
        else if (<- JR.isInstanceOfAny jex0 #["Exception"]) then
            let mut l_e : JV := jex0
            if JR.truth (<- JR.call (<- JR.getStatic "LogConfigTypes" "LOGGING") "contains_1" #[(<- JR.getField (<- JR.callStatic "LogConfigTypeFactory" "getInstance_0" #[]) "TAGHELPERFACTORYERROR")]) then
                let mut l_workFlowClassName : JV := (<- JR.call l_propertiesHashMap "get_1" #[(<- JR.getStatic "DynamicObjectData" "NAME")])
                let mut l_stringBuffer : JV := (<- JR.new "StringMaker" #[])
                let _ := (<- JR.call l_stringBuffer "append_1" #[(JV.str "Error Creating WorkFlow: ")])
                let _ := (<- JR.call l_stringBuffer "append_1" #[l_workFlowClassName])
                let _ := (<- JR.call l_stringBuffer "append_1" #[(JV.str "->")])
                let _ := (<- JR.call l_stringBuffer "append_1" #[(<- JR.call (<- JR.call (<- JR.getStatic "StoreTagWorkFlowFactory" "instance") "getClass_0" #[]) "getName_0" #[])])
                let mut l_commonStrings : JV := (<- JR.callStatic "CommonStrings" "getInstance_0" #[])
                let _ := (<- JR.call (<- JR.getField this "logUtil") "put_4" #[(<- JR.call l_stringBuffer "toString_0" #[]), this, (<- JR.getField l_commonStrings "GET_INSTANCE"), l_e])
                pure ()
            throw l_e
        else
            throw jex0
    pure JV.null


def jinit_0 (this : JV) (jargs : Array JV) : JM JV := do
    let _ <- JR.superInit "Object" this #[]
    let _ <- jfields this
    pure this

initialize JR.registerClass {
    name := "StoreTagWorkFlowFactory",
    javaName := "org.allbinary.logic.control.workflow.StoreTagWorkFlowFactory",
    super := "Object",
    interfaces := #[],
    isInterface := false,
    fields := #[("logUtil", JV.null)],
    statics := #[("instance", JV.null)],
    methods := #[
        ("getInstance_0", #[], true, m_getInstance_0), 
        ("getInstance_3", #["AbeClientInformationInterface", "HashMap", "PageContext"], false, m_getInstance_3), 
        ("jinit_0", #[], false, jinit_0)],
    fieldInit := jfields,
    clinit := jclinit }

end jclass_StoreTagWorkFlowFactory


