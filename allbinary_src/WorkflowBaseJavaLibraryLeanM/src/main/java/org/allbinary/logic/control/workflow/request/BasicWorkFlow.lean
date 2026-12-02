-- Generated Code Do Not Modify
-- package org.allbinary.logic.control.workflow.request
import AllBinaryJava
set_option linter.unusedVariables false
set_option maxHeartbeats 0
set_option maxRecDepth 20000


namespace jclass_BasicWorkFlow

def jfields (this : JV) : JM JV := do
    JR.setField this "logUtil" (<- JR.callStatic "LogUtil" "getInstance_0" #[])
    JR.setField this "commonStrings" (<- JR.callStatic "CommonStrings" "getInstance_0" #[])
    pure JV.null

def jclinit : JM JV := do
    pure JV.null


def m_getName_0 (this : JV) (jargs : Array JV) : JM JV := do
    return (<- JR.getField this "workFlowName")


def m_getStoreName_0 (this : JV) (jargs : Array JV) : JM JV := do
    return (<- JR.getField this "storeName")


def m_getKey_0 (this : JV) (jargs : Array JV) : JM JV := do
    return (<- JR.call this "getName_0" #[])


def m_toVector_0 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_values : JV := (<- JR.new "BasicArrayListD" #[])
    let _ := (<- JR.call l_values "add_1" #[(<- JR.getField this "workFlowName")])
    let _ := (<- JR.call l_values "add_1" #[(<- JR.getField this "storeName")])
    let _ := (<- JR.call l_values "add_1" #[(<- JR.callStatic "XmlDocumentHelper" "toString_1" #[(<- JR.getField this "workFlowDoc")])])
    let mut l_calendar : JV := (<- JR.callStatic "Calendar" "getInstance_0" #[])
    let mut l_time : JV := (<- JR.new "String" #[(<- JR.call (<- JR.new "Long" #[(<- JR.call l_calendar "getTimeInMillis_0" #[])]) "toString_0" #[])])
    let _ := (<- JR.call l_values "add_1" #[l_time])
    let _ := (<- JR.call l_values "add_1" #[l_time])
    return l_values


def m_toHashMap_0 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_hashMap : JV := (<- JR.call (<- JR.callStatic "StdUtil" "getInstance_0" #[]) "createHashMap_0" #[])
    let _ := (<- JR.call l_hashMap "put_2" #[(<- JR.getField (<- JR.callStatic "WorkFlowData" "getInstance_0" #[]) "NAME"), (<- JR.getField this "workFlowName")])
    let _ := (<- JR.call l_hashMap "put_2" #[(<- JR.getField (<- JR.callStatic "StoreFrontData" "getInstance_0" #[]) "NAME"), (<- JR.getField this "storeName")])
    let _ := (<- JR.call l_hashMap "put_2" #[(<- JR.getField (<- JR.callStatic "WorkFlowData" "getInstance_0" #[]) "DATA"), (<- JR.callStatic "XmlDocumentHelper" "toString_1" #[(<- JR.getField this "workFlowDoc")])])
    let mut l_calendar : JV := (<- JR.callStatic "Calendar" "getInstance_0" #[])
    let mut l_time : JV := (<- JR.new "String" #[(<- JR.call (<- JR.new "Long" #[(<- JR.call l_calendar "getTimeInMillis_0" #[])]) "toString_0" #[])])
    let _ := (<- JR.call l_hashMap "put_2" #[(<- JR.getField (<- JR.callStatic "EntryData" "getInstance_0" #[]) "LASTMODIFIED"), l_time])
    return l_hashMap


def m_toXmlNode_1 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_document : JV := (JR.arg jargs 0)
    try
        let mut l_hashMap : JV := (<- JR.call this "toHashMap_0" #[])
        let mut l_keySet : JV := (<- JR.call l_hashMap "keySet_0" #[])
        let mut l_node : JV := (<- JR.call l_document "createElement_1" #[(<- JR.getField (<- JR.callStatic "WorkFlowData" "getInstance_0" #[]) "WORKFLOW")])
        let mut l_nameArray : JV := (<- JR.call l_keySet "toArray_0" #[])
        let mut l_size : JV := (JR.asI (<- JR.alen l_nameArray))
        if true then
            let mut l_index : JV := (JR.asI (JV.int 0))
            repeat
                if !(JR.truth (<- JR.lt l_index l_size)) then break
                let mut l_name : JV := (<- JR.aget l_nameArray l_index)
                let mut l_value : JV := (<- JR.call l_hashMap "get_1" #[l_name])
                let _ := (<- JR.call l_node "appendChild_1" #[(<- JR.callStatic "ModDomHelper" "createNameValueNodes_3" #[l_document, l_name, l_value])])
                l_index := (JR.inc l_index)
                pure ()
            pure ()
        return l_node
    catch jex0 =>
        if (<- JR.isInstanceOfAny jex0 #["Exception"]) then
            let mut l_e : JV := jex0
            if JR.truth (<- JR.call (<- JR.getStatic "LogConfigTypes" "LOGGING") "contains_1" #[(<- JR.getField (<- JR.callStatic "LogConfigTypeFactory" "getInstance_0" #[]) "SQLTAGSERROR")]) then
                let _ := (<- JR.call (<- JR.getField this "logUtil") "put_4" #[(<- JR.getField (<- JR.getField this "commonStrings") "EXCEPTION"), this, (JV.str "toXmlNode()"), l_e])
                pure ()
            return JV.null
        else
            throw jex0
    pure JV.null


def m_toXmlDoc_0 (this : JV) (jargs : Array JV) : JM JV := do
    try
        return (<- JR.getField this "workFlowDoc")
    catch jex1 =>
        if (<- JR.isInstanceOfAny jex1 #["Exception"]) then
            let mut l_e : JV := jex1
            if JR.truth (<- JR.call (<- JR.getStatic "LogConfigTypes" "LOGGING") "contains_1" #[(<- JR.getField (<- JR.callStatic "LogConfigTypeFactory" "getInstance_0" #[]) "SQLTAGSERROR")]) then
                let _ := (<- JR.call (<- JR.getField this "logUtil") "put_4" #[(<- JR.getField (<- JR.getField this "commonStrings") "EXCEPTION"), this, (JV.str "toXmlDoc()"), l_e])
                pure ()
            return JV.null
        else
            throw jex1
    pure JV.null


def m_isValid_0 (this : JV) (jargs : Array JV) : JM JV := do
    try
        let mut l_returnBoolean : JV := (JV.bool true)
        if JR.truth (<- JR.eq (<- JR.getField this "workFlowName") JV.null) then
            l_returnBoolean := (JV.bool false)
            pure ()
        return l_returnBoolean
    catch jex2 =>
        if (<- JR.isInstanceOfAny jex2 #["Exception"]) then
            let mut l_e : JV := jex2
            if JR.truth (<- JR.call (<- JR.getStatic "LogConfigTypes" "LOGGING") "contains_1" #[(<- JR.getField (<- JR.callStatic "LogConfigTypeFactory" "getInstance_0" #[]) "SQLTAGSERROR")]) then
                let _ := (<- JR.call (<- JR.getField this "logUtil") "put_4" #[(JV.str "Failed to validate"), this, (<- JR.getField (<- JR.getField this "commonStrings") "IS_VALID"), l_e])
                pure ()
            return (JV.bool false)
        else
            throw jex2
    pure JV.null


def m_validationInfo_0 (this : JV) (jargs : Array JV) : JM JV := do
    try
        let mut l_stringBuffer : JV := (<- JR.new "StringMaker" #[])
        if JR.truth (<- JR.eq (<- JR.getField this "workFlowName") JV.null) then
            let _ := (<- JR.call l_stringBuffer "append_1" #[(JV.str "No WorkFlow name specified.")])
            pure ()
        return (<- JR.call l_stringBuffer "toString_0" #[])
    catch jex3 =>
        if (<- JR.isInstanceOfAny jex3 #["Exception"]) then
            let mut l_e : JV := jex3
            if JR.truth (<- JR.call (<- JR.getStatic "LogConfigTypes" "LOGGING") "contains_1" #[(<- JR.getField (<- JR.callStatic "LogConfigTypeFactory" "getInstance_0" #[]) "VIEWERROR")]) then
                let _ := (<- JR.call (<- JR.getField this "logUtil") "put_4" #[(JV.str "Failed to generate validation error info"), this, (JV.str "validationInfo()"), l_e])
                pure ()
            return (JV.str "Error Getting Validation Info")
        else
            throw jex3
    pure JV.null


def m_toValidationInfoDoc_0 (this : JV) (jargs : Array JV) : JM JV := do
    return JV.null


def m_toValidationInfoNode_1 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_document : JV := (JR.arg jargs 0)
    return JV.null


def jinit_0 (this : JV) (jargs : Array JV) : JM JV := do
    let _ <- JR.superInit "Object" this #[]
    let _ <- jfields this
    JR.setField this "workFlowName" (<- JR.getField (<- JR.callStatic "StringUtil" "getInstance_0" #[]) "EMPTY_STRING")
    JR.setField this "workFlowDoc" (<- JR.callStatic "DomDocumentHelper" "create_0" #[])
    let mut l_workFlowNode : JV := (<- JR.call (<- JR.getField this "workFlowDoc") "createElement_1" #[(<- JR.getField (<- JR.callStatic "WorkFlowData" "getInstance_0" #[]) "WORKFLOW")])
    let _ := (<- JR.call (<- JR.getField this "workFlowDoc") "appendChild_1" #[l_workFlowNode])
    pure this


def jinit_2 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_hashMap : JV := (JR.arg jargs 0)
    let mut l_pageContext : JV := (JR.arg jargs 1)
    let _ <- JR.superInit "Object" this #[]
    let _ <- jfields this
    let mut l_weblisketSession : JV := (<- JR.new "WeblisketSession" #[l_hashMap, l_pageContext])
    JR.setField this "storeName" (<- JR.call l_weblisketSession "getStoreName_0" #[])
    let mut l_requestHashMap : JV := (<- JR.call (<- JR.new "RequestParams" #[l_pageContext]) "toHashMap_0" #[])
    JR.setField this "workFlowName" (<- JR.call l_requestHashMap "get_1" #[(<- JR.getField (<- JR.callStatic "WorkFlowData" "getInstance_0" #[]) "NAME")])
    JR.setField this "workFlowDoc" (<- JR.callStatic "DomDocumentHelper" "create_1" #[(<- JR.call l_requestHashMap "get_1" #[(<- JR.getField (<- JR.callStatic "WorkFlowData" "getInstance_0" #[]) "DATA")])])
    pure this


def jinit_1 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_hashMap : JV := (JR.arg jargs 0)
    let _ <- JR.superInit "Object" this #[]
    let _ <- jfields this
    JR.setField this "workFlowName" (<- JR.call l_hashMap "get_1" #[(<- JR.getField (<- JR.callStatic "WorkFlowData" "getInstance_0" #[]) "NAME")])
    JR.setField this "storeName" (<- JR.call l_hashMap "get_1" #[(<- JR.getField (<- JR.callStatic "StoreFrontData" "getInstance_0" #[]) "NAME")])
    JR.setField this "workFlowDoc" (<- JR.callStatic "DomDocumentHelper" "create_1" #[(<- JR.call l_hashMap "get_1" #[(<- JR.getField (<- JR.callStatic "WorkFlowData" "getInstance_0" #[]) "DATA")])])
    pure this

initialize JR.registerClass {
    name := "BasicWorkFlow",
    javaName := "org.allbinary.logic.control.workflow.request.BasicWorkFlow",
    super := "Object",
    interfaces := #[],
    isInterface := false,
    fields := #[("logUtil", JV.null), ("commonStrings", JV.null), ("workFlowDoc", JV.null), ("workFlowName", JV.null), ("storeName", JV.null)],
    statics := #[],
    methods := #[
        ("getName_0", #[], false, m_getName_0), 
        ("getStoreName_0", #[], false, m_getStoreName_0), 
        ("getKey_0", #[], false, m_getKey_0), 
        ("toVector_0", #[], false, m_toVector_0), 
        ("toHashMap_0", #[], false, m_toHashMap_0), 
        ("toXmlNode_1", #["Document"], false, m_toXmlNode_1), 
        ("toXmlDoc_0", #[], false, m_toXmlDoc_0), 
        ("isValid_0", #[], false, m_isValid_0), 
        ("validationInfo_0", #[], false, m_validationInfo_0), 
        ("toValidationInfoDoc_0", #[], false, m_toValidationInfoDoc_0), 
        ("toValidationInfoNode_1", #["Document"], false, m_toValidationInfoNode_1), 
        ("jinit_0", #[], false, jinit_0), 
        ("jinit_2", #["HashMap", "PageContext"], false, jinit_2), 
        ("jinit_1", #["HashMap"], false, jinit_1)],
    fieldInit := jfields,
    clinit := jclinit }

end jclass_BasicWorkFlow


