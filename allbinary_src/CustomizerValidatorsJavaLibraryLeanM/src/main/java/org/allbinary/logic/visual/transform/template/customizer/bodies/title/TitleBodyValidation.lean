-- Generated Code Do Not Modify
-- package org.allbinary.logic.visual.transform.template.customizer.bodies.title
import AllBinaryJava
set_option linter.unusedVariables false
set_option maxHeartbeats 0
set_option maxRecDepth 20000


namespace jclass_TitleBodyValidation

def jfields (this : JV) : JM JV := do
    JR.setField this "logUtil" (<- JR.callStatic "LogUtil" "getInstance_0" #[])
    pure JV.null

def jclinit : JM JV := do
    pure JV.null


def m_getFormData_1 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_hashMap : JV := (JR.arg jargs 0)
    JR.setField this "body" (<- JR.call l_hashMap "get_1" #[(<- JR.getField (<- JR.callStatic "BodyData" "getInstance_0" #[]) "NAME")])
    JR.setField this "titleValidation" (<- JR.new "TitleNotRequiredValidation" #[l_hashMap])
    pure JV.null


def m_isValid_0 (this : JV) (jargs : Array JV) : JM JV := do
    try
        let mut l_isValid : JV := (JV.bool true)
        if JR.truth (<- JR.call (<- JR.getStatic "LogConfigTypes" "LOGGING") "contains_1" #[(<- JR.getField (<- JR.callStatic "LogConfigTypeFactory" "getInstance_0" #[]) "VIEW")]) then
            let _ := (<- JR.call (<- JR.getField this "logUtil") "putF_3" #[(JV.str "TitleBodyValidation"), this, (<- JR.getField (<- JR.getInherited this "TitleBodyValidation" "commonStrings") "IS_VALID")])
            pure ()
        if JR.truth (JR.not (<- JR.call (<- JR.callStatic "StringValidationUtil" "getInstance_0" #[]) "isValidNotRequired_3" #[(<- JR.getField this "body"), (<- JR.getField (<- JR.callStatic "BodyData" "getInstance_0" #[]) "MIN"), (<- JR.getStatic "AbSqlData" "MAXBLOB")])) then
            l_isValid := (JV.bool false)
            pure ()
        if JR.truth (JR.not (<- JR.call (<- JR.call (<- JR.getField this "titleValidation") "isValid_0" #[]) "booleanValue_0" #[])) then
            l_isValid := (JV.bool false)
            pure ()
        if JR.truth (<- JR.call (<- JR.getStatic "LogConfigTypes" "LOGGING") "contains_1" #[(<- JR.getField (<- JR.callStatic "LogConfigTypeFactory" "getInstance_0" #[]) "VIEW")]) then
            let _ := (<- JR.call (<- JR.getField this "logUtil") "putF_3" #[(<- JR.concat (JV.str "TitleBodyValidation: ") l_isValid), this, (<- JR.getField (<- JR.getInherited this "TitleBodyValidation" "commonStrings") "IS_VALID")])
            pure ()
        return l_isValid
    catch jex0 =>
        if (<- JR.isInstanceOfAny jex0 #["Exception"]) then
            let mut l_e : JV := jex0
            if JR.truth (<- JR.call (<- JR.getStatic "LogConfigTypes" "LOGGING") "contains_1" #[(<- JR.getField (<- JR.callStatic "LogConfigTypeFactory" "getInstance_0" #[]) "SQLTAGSERROR")]) then
                let _ := (<- JR.call (<- JR.getField this "logUtil") "put_4" #[(JV.str "Failed to validate form"), this, (<- JR.getField (<- JR.getInherited this "TitleBodyValidation" "commonStrings") "IS_VALID"), l_e])
                pure ()
            return (JV.bool false)
        else
            throw jex0
    pure JV.null


def m_validationInfo_0 (this : JV) (jargs : Array JV) : JM JV := do
    try
        let mut l_stringBuffer : JV := (<- JR.new "StringMaker" #[])
        if true then
            let _ := (<- JR.call l_stringBuffer "append_1" #[(JV.str "Error: Data submitted is < ")])
            let _ := (<- JR.call l_stringBuffer "appendint_1" #[(<- JR.getField (<- JR.callStatic "BodyData" "getInstance_0" #[]) "MIN")])
            let _ := (<- JR.call l_stringBuffer "append_1" #[(JV.str " or > ")])
            let _ := (<- JR.call l_stringBuffer "appendint_1" #[(<- JR.getStatic "AbSqlData" "MAXBLOB")])
            pure ()
        return (<- JR.call l_stringBuffer "toString_0" #[])
    catch jex1 =>
        if (<- JR.isInstanceOfAny jex1 #["Exception"]) then
            let mut l_e : JV := jex1
            if JR.truth (<- JR.call (<- JR.getStatic "LogConfigTypes" "LOGGING") "contains_1" #[(<- JR.getField (<- JR.callStatic "LogConfigTypeFactory" "getInstance_0" #[]) "VIEWERROR")]) then
                let _ := (<- JR.call (<- JR.getField this "logUtil") "put_4" #[(JV.str "Failed to generate validation error info"), this, (JV.str "validationInfo()"), l_e])
                pure ()
            return (JV.str "Error Validating Form")
        else
            throw jex1
    pure JV.null


def m_toValidationInfoDoc_0 (this : JV) (jargs : Array JV) : JM JV := do
    return JV.null


def m_toValidationInfoNode_1 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_document : JV := (JR.arg jargs 0)
    return JV.null


def m_toXmlNode_1 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_document : JV := (JR.arg jargs 0)
    if JR.truth (<- JR.call (<- JR.getStatic "LogConfigTypes" "LOGGING") "contains_1" #[(<- JR.getField (<- JR.callStatic "LogConfigTypeFactory" "getInstance_0" #[]) "VIEW")]) then
        let _ := (<- JR.call (<- JR.getField this "logUtil") "putF_3" #[(<- JR.concat (JV.str "Title Body: ") (<- JR.getField this "body")), this, (JV.str "toXmlNode(document)")])
        pure ()
    let mut l_node : JV := (<- JR.callStatic "ModDomHelper" "createNameValueNodes_3" #[l_document, (<- JR.getField (<- JR.callStatic "BodyData" "getInstance_0" #[]) "NAME"), (<- JR.getField this "body")])
    let _ := (<- JR.call l_node "appendChild_1" #[(<- JR.call (<- JR.getField this "titleValidation") "toXmlNode_1" #[l_document])])
    return l_node


def jinit_0 (this : JV) (jargs : Array JV) : JM JV := do
    let _ <- JR.superInit "Validation" this #[]
    let _ <- jfields this
    if JR.truth (<- JR.call (<- JR.getStatic "LogConfigTypes" "LOGGING") "contains_1" #[(<- JR.getField (<- JR.callStatic "LogConfigTypeFactory" "getInstance_0" #[]) "VIEW")]) then
        let _ := (<- JR.call (<- JR.getField this "logUtil") "putF_3" #[(<- JR.getField (<- JR.getInherited this "TitleBodyValidation" "commonStrings") "START"), this, (<- JR.getField (<- JR.getInherited this "TitleBodyValidation" "commonStrings") "CONSTRUCTOR")])
        pure ()
    let mut l_stringUtil : JV := (<- JR.callStatic "StringUtil" "getInstance_0" #[])
    JR.setField this "body" (<- JR.getField l_stringUtil "EMPTY_STRING")
    JR.setField this "titleValidation" (<- JR.new "TitleNotRequiredValidation" #[])
    pure this


def jinit_1_Document (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_document : JV := (JR.arg jargs 0)
    let _ <- JR.superInit "Validation" this #[]
    let _ <- jfields this
    if JR.truth (<- JR.call (<- JR.getStatic "LogConfigTypes" "LOGGING") "contains_1" #[(<- JR.getField (<- JR.callStatic "LogConfigTypeFactory" "getInstance_0" #[]) "VIEW")]) then
        let _ := (<- JR.call (<- JR.getField this "logUtil") "putF_3" #[(<- JR.getField (<- JR.getInherited this "TitleBodyValidation" "commonStrings") "CONSTRUCTOR"), this, (JV.str "Constructor(document)")])
        pure ()
    let mut l_nodeList : JV := (<- JR.call l_document "getElementsByTagName_1" #[(<- JR.getField (<- JR.callStatic "BodyData" "getInstance_0" #[]) "NAME")])
    if true then
        let mut l_index : JV := (JR.asI (JV.int 0))
        repeat
            if !(JR.truth (<- JR.lt l_index (<- JR.call l_nodeList "getLength_0" #[]))) then break
            let mut l_aBodyNode : JV := (<- JR.call l_nodeList "item_1" #[l_index])
            let mut l_aBodyValueNode : JV := (<- JR.callStatic "DomSearchHelper" "getNode_2" #[(<- JR.getStatic "DomData" "VALUE"), (<- JR.call l_aBodyNode "getChildNodes_0" #[])])
            JR.setField this "body" (<- JR.callStatic "DomNodeHelper" "getTextNodeValue_1" #[l_aBodyValueNode])
            let mut l_titleNode : JV := (<- JR.callStatic "DomSearchHelper" "getNode_2" #[(<- JR.getField (<- JR.callStatic "TitleData" "getInstance_0" #[]) "NAME"), (<- JR.call l_aBodyNode "getChildNodes_0" #[])])
            JR.setField this "titleValidation" (<- JR.new "TitleNotRequiredValidation" #[l_titleNode])
            if JR.truth (<- JR.gt l_index (JV.int 1)) then
                if JR.truth (<- JR.call (<- JR.getStatic "LogConfigTypes" "LOGGING") "contains_1" #[(<- JR.getField (<- JR.callStatic "LogConfigTypeFactory" "getInstance_0" #[]) "VIEW")]) then
                    let _ := (<- JR.call (<- JR.getField this "logUtil") "putF_3" #[(JV.str "To Many Body Nodes"), this, (<- JR.getField (<- JR.getInherited this "TitleBodyValidation" "commonStrings") "CONSTRUCTOR")])
                    pure ()
                pure ()
            l_index := (JR.inc l_index)
            pure ()
        pure ()
    pure this


def jinit_1_HashMap (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_hashMap : JV := (JR.arg jargs 0)
    let _ <- JR.superInit "Validation" this #[]
    let _ <- jfields this
    if JR.truth (<- JR.call (<- JR.getStatic "LogConfigTypes" "LOGGING") "contains_1" #[(<- JR.getField (<- JR.callStatic "LogConfigTypeFactory" "getInstance_0" #[]) "VIEW")]) then
        let _ := (<- JR.call (<- JR.getField this "logUtil") "putF_3" #[(<- JR.getField (<- JR.getInherited this "TitleBodyValidation" "commonStrings") "START"), this, (JV.str "Constructor(hashmap)")])
        pure ()
    let _ := (<- JR.call this "getFormData_1" #[l_hashMap])
    pure this

initialize JR.registerClass {
    name := "TitleBodyValidation",
    javaName := "org.allbinary.logic.visual.transform.template.customizer.bodies.title.TitleBodyValidation",
    super := "Validation",
    interfaces := #["DomNodeInterface"],
    isInterface := false,
    fields := #[("logUtil", JV.null), ("body", JV.null), ("titleValidation", JV.null)],
    statics := #[],
    methods := #[
        ("getFormData_1", #["HashMap"], false, m_getFormData_1), 
        ("isValid_0", #[], false, m_isValid_0), 
        ("validationInfo_0", #[], false, m_validationInfo_0), 
        ("toValidationInfoDoc_0", #[], false, m_toValidationInfoDoc_0), 
        ("toValidationInfoNode_1", #["Document"], false, m_toValidationInfoNode_1), 
        ("toXmlNode_1", #["Document"], false, m_toXmlNode_1), 
        ("jinit_0", #[], false, jinit_0), 
        ("jinit_1", #["Document"], false, jinit_1_Document), 
        ("jinit_1", #["HashMap"], false, jinit_1_HashMap)],
    fieldInit := jfields,
    clinit := jclinit }

end jclass_TitleBodyValidation


