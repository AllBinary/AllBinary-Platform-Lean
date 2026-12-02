-- Generated Code Do Not Modify
-- package org.allbinary.logic.visual.transform.template.customizer.widgets.title
import AllBinaryJava
set_option linter.unusedVariables false
set_option maxHeartbeats 0
set_option maxRecDepth 20000


namespace jclass_TitleView

def jfields (this : JV) : JM JV := do
    JR.setField this "logUtil" (<- JR.callStatic "LogUtil" "getInstance_0" #[])
    JR.setField this "commonStrings" (<- JR.callStatic "CommonStrings" "getInstance_0" #[])
    pure JV.null

def jclinit : JM JV := do
    pure JV.null


def m_getTitle_0 (this : JV) (jargs : Array JV) : JM JV := do
    return (<- JR.getField this "title")


def m_getFormData_1 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_hashMap : JV := (JR.arg jargs 0)
    JR.setField this "title" (<- JR.call l_hashMap "get_1" #[(<- JR.getField (<- JR.callStatic "TitleData" "getInstance_0" #[]) "TEXT")])
    if JR.truth (<- JR.call (<- JR.callStatic "StringValidationUtil" "getInstance_0" #[]) "isEmpty_1" #[(<- JR.getField this "title")]) then
        JR.setField this "title" (<- JR.getStatic "TitleView" "NAME")
        pure ()
    pure JV.null


def m_toHashMap_0 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_hashMap : JV := (<- JR.call (<- JR.callStatic "StdUtil" "getInstance_0" #[]) "createHashMap_0" #[])
    let _ := (<- JR.call l_hashMap "put_2" #[(<- JR.getField (<- JR.callStatic "TitleData" "getInstance_0" #[]) "TEXT"), (<- JR.call this "getTitle_0" #[])])
    return l_hashMap


def m_toXmlNode_1 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_document : JV := (JR.arg jargs 0)
    let mut l_hashMap : JV := (<- JR.call this "toHashMap_0" #[])
    if JR.truth (<- JR.call (<- JR.getStatic "LogConfigTypes" "LOGGING") "contains_1" #[(<- JR.getField (<- JR.callStatic "LogConfigTypeFactory" "getInstance_0" #[]) "VIEW")]) then
        let _ := (<- JR.call (<- JR.getField this "logUtil") "putF_3" #[(<- JR.concat (JV.str "TitleView HashMap: ") (<- JR.call l_hashMap "toString_0" #[])), this, (JV.str "toXmlNode()")])
        pure ()
    return (<- JR.callStatic "ModDomHelper" "createNameValueNodes_3" #[l_document, (<- JR.getField (<- JR.callStatic "TitleData" "getInstance_0" #[]) "NAME"), l_hashMap])


def jinit_0 (this : JV) (jargs : Array JV) : JM JV := do
    let _ <- JR.superInit "Object" this #[]
    let _ <- jfields this
    JR.setField this "title" (<- JR.getStatic "TitleView" "NAME")
    pure this


def jinit_1_Node (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_node : JV := (JR.arg jargs 0)
    let _ <- JR.superInit "Object" this #[]
    let _ <- jfields this
    let mut l_titleTextNode : JV := (<- JR.callStatic "DomSearchHelper" "getNode_2" #[(<- JR.getField (<- JR.callStatic "TitleData" "getInstance_0" #[]) "TEXT"), (<- JR.call l_node "getChildNodes_0" #[])])
    let mut l_valueNode : JV := (<- JR.callStatic "DomSearchHelper" "getNode_2" #[(<- JR.getStatic "DomData" "VALUE"), (<- JR.call l_titleTextNode "getChildNodes_0" #[])])
    JR.setField this "title" (<- JR.callStatic "DomNodeHelper" "getTextNodeValue_1" #[l_valueNode])
    if JR.truth (<- JR.call (<- JR.callStatic "StringValidationUtil" "getInstance_0" #[]) "isEmpty_1" #[(<- JR.getField this "title")]) then
        JR.setField this "title" (<- JR.getStatic "TitleView" "NAME")
        pure ()
    if JR.truth (<- JR.call (<- JR.getStatic "LogConfigTypes" "LOGGING") "contains_1" #[(<- JR.getField (<- JR.callStatic "LogConfigTypeFactory" "getInstance_0" #[]) "VIEW")]) then
        let _ := (<- JR.call (<- JR.getField this "logUtil") "putF_3" #[(<- JR.concat (JV.str "Title: ") (<- JR.call this "getTitle_0" #[])), this, (JV.str "Consructor()")])
        pure ()
    pure this


def jinit_1_HashMap (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_hashMap : JV := (JR.arg jargs 0)
    let _ <- JR.superInit "Object" this #[]
    let _ <- jfields this
    if JR.truth (<- JR.call (<- JR.getStatic "LogConfigTypes" "LOGGING") "contains_1" #[(<- JR.getField (<- JR.callStatic "LogConfigTypeFactory" "getInstance_0" #[]) "VIEW")]) then
        let _ := (<- JR.call (<- JR.getField this "logUtil") "putF_3" #[(<- JR.concat (JV.str "HashMap: ") (<- JR.call l_hashMap "toString_0" #[])), this, (<- JR.getField (<- JR.getField this "commonStrings") "CONSTRUCTOR")])
        pure ()
    let _ := (<- JR.call this "getFormData_1" #[l_hashMap])
    pure this

initialize JR.registerClass {
    name := "TitleView",
    javaName := "org.allbinary.logic.visual.transform.template.customizer.widgets.title.TitleView",
    super := "Object",
    interfaces := #["DomNodeInterface"],
    isInterface := false,
    fields := #[("logUtil", JV.null), ("commonStrings", JV.null), ("title", JV.null)],
    statics := #[("NAME", (JV.str "None"))],
    methods := #[
        ("getTitle_0", #[], false, m_getTitle_0), 
        ("getFormData_1", #["HashMap"], false, m_getFormData_1), 
        ("toHashMap_0", #[], false, m_toHashMap_0), 
        ("toXmlNode_1", #["Document"], false, m_toXmlNode_1), 
        ("jinit_0", #[], false, jinit_0), 
        ("jinit_1", #["Node"], false, jinit_1_Node), 
        ("jinit_1", #["HashMap"], false, jinit_1_HashMap)],
    fieldInit := jfields,
    clinit := jclinit }

end jclass_TitleView


