-- Generated Code Do Not Modify
-- package org.allbinary.logic.visual.dhtml.style.css.property
import AllBinaryJava
set_option linter.unusedVariables false
set_option maxHeartbeats 0
set_option maxRecDepth 20000


namespace jclass_CssProperty

def jfields (this : JV) : JM JV := do
    JR.setField this "logUtil" (<- JR.callStatic "LogUtil" "getInstance_0" #[])
    pure JV.null

def jclinit : JM JV := do
    pure JV.null


def m_getName_0 (this : JV) (jargs : Array JV) : JM JV := do
    return (<- JR.getField this "propertyName")


def m_toHashMap_0 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_hashMap : JV := (<- JR.call (<- JR.callStatic "StdUtil" "getInstance_0" #[]) "createHashMap_0" #[])
    let _ := (<- JR.call l_hashMap "put_2" #[(<- JR.getField (<- JR.callStatic "CssPropertyData" "getInstance_0" #[]) "NAME"), (<- JR.getField this "propertyName")])
    return l_hashMap


def m_toXmlNode_1 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_document : JV := (JR.arg jargs 0)
    let mut l_hashMap : JV := (<- JR.call this "toHashMap_0" #[])
    if JR.truth (<- JR.call (<- JR.getStatic "LogConfigTypes" "LOGGING") "contains_1" #[(<- JR.getField (<- JR.callStatic "LogConfigTypeFactory" "getInstance_0" #[]) "VIEW")]) then
        let _ := (<- JR.call (<- JR.getField this "logUtil") "putF_3" #[(<- JR.concat (JV.str "CssView HashMap: ") (<- JR.call l_hashMap "toString_0" #[])), this, (JV.str "toXmlNode()")])
        pure ()
    let mut l_node : JV := (<- JR.callStatic "ModDomHelper" "createNameValueNodes_3" #[l_document, (<- JR.getField (<- JR.callStatic "CssPropertyData" "getInstance_0" #[]) "NAME"), (<- JR.getField this "propertyName")])
    let _ := (<- JR.call l_node "appendChild_1" #[(<- JR.call (<- JR.getField this "cssPropertyValues") "toXmlNode_1" #[l_document])])
    return l_node


def jinit_1_String (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_name : JV := (JR.arg jargs 0)
    let _ <- JR.superInit "Object" this #[]
    let _ <- jfields this
    JR.setField this "propertyName" l_name
    JR.setField this "cssPropertyValues" (<- JR.new "CssPropertyValues" #[])
    pure this


def jinit_1_Node (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_node : JV := (JR.arg jargs 0)
    let _ <- JR.superInit "Object" this #[]
    let _ <- jfields this
    let mut l_propertyNode : JV := (<- JR.callStatic "DomSearchHelper" "getNode_2" #[(<- JR.getStatic "DomData" "VALUE"), (<- JR.call l_node "getChildNodes_0" #[])])
    JR.setField this "propertyName" (<- JR.callStatic "DomNodeHelper" "getTextNodeValue_1" #[l_propertyNode])
    if JR.truth (<- JR.call (<- JR.getStatic "LogConfigTypes" "LOGGING") "contains_1" #[(<- JR.getField (<- JR.callStatic "LogConfigTypeFactory" "getInstance_0" #[]) "STYLE")]) then
        let _ := (<- JR.call (<- JR.getField this "logUtil") "putF_3" #[(<- JR.concat (JV.str "Name: ") (<- JR.call this "getName_0" #[])), this, (JV.str "CssProperty()")])
        pure ()
    let mut l_propertyValuesNode : JV := (<- JR.callStatic "DomSearchHelper" "getNode_2" #[(<- JR.getField (<- JR.callStatic "CssPropertyData" "getInstance_0" #[]) "VALUES"), (<- JR.call l_node "getChildNodes_0" #[])])
    JR.setField this "cssPropertyValues" (<- JR.new "CssPropertyValues" #[l_propertyValuesNode])
    pure this

initialize JR.registerClass {
    name := "CssProperty",
    javaName := "org.allbinary.logic.visual.dhtml.style.css.property.CssProperty",
    super := "Object",
    interfaces := #["DomNodeInterface"],
    isInterface := false,
    fields := #[("logUtil", JV.null), ("propertyName", JV.null), ("cssPropertyValues", JV.null)],
    statics := #[],
    methods := #[
        ("getName_0", #[], false, m_getName_0), 
        ("toHashMap_0", #[], false, m_toHashMap_0), 
        ("toXmlNode_1", #["Document"], false, m_toXmlNode_1), 
        ("jinit_1", #["String"], false, jinit_1_String), 
        ("jinit_1", #["Node"], false, jinit_1_Node)],
    fieldInit := jfields,
    clinit := jclinit }

end jclass_CssProperty


