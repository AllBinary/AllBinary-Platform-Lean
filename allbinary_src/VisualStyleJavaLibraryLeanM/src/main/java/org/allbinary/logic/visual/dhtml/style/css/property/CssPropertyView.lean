-- Generated Code Do Not Modify
-- package org.allbinary.logic.visual.dhtml.style.css.property
import AllBinaryJava
set_option linter.unusedVariables false
set_option maxHeartbeats 0
set_option maxRecDepth 20000


namespace jclass_CssPropertyView

def jfields (this : JV) : JM JV := do
    JR.setField this "commonStrings" (<- JR.callStatic "CommonStrings" "getInstance_0" #[])
    pure JV.null

def jclinit : JM JV := do
    pure JV.null


def m_getProperty_0 (this : JV) (jargs : Array JV) : JM JV := do
    return (<- JR.getField this "cssProperty")


def m_toXmlNode_1 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_document : JV := (JR.arg jargs 0)
    return (<- JR.call (<- JR.getField this "cssProperty") "toXmlNode_1" #[l_document])


def jinit_1_String (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_name : JV := (JR.arg jargs 0)
    let _ <- JR.superInit "Object" this #[]
    let _ <- jfields this
    JR.setField this "cssProperty" (<- JR.new "CssProperty" #[l_name])
    pure this


def jinit_1_Node (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_node : JV := (JR.arg jargs 0)
    let _ <- JR.superInit "Object" this #[]
    let _ <- jfields this
    JR.setField this "cssProperty" (<- JR.new "CssProperty" #[l_node])
    pure this


def jinit_1_CssProperty (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_cssProperty : JV := (JR.arg jargs 0)
    let _ <- JR.superInit "Object" this #[]
    let _ <- jfields this
    JR.setField this "cssProperty" l_cssProperty
    pure this

initialize JR.registerClass {
    name := "CssPropertyView",
    javaName := "org.allbinary.logic.visual.dhtml.style.css.property.CssPropertyView",
    super := "Object",
    interfaces := #["DomNodeInterface"],
    isInterface := false,
    fields := #[("commonStrings", JV.null), ("cssProperty", JV.null)],
    statics := #[],
    methods := #[
        ("getProperty_0", #[], false, m_getProperty_0), 
        ("toXmlNode_1", #["Document"], false, m_toXmlNode_1), 
        ("jinit_1", #["String"], false, jinit_1_String), 
        ("jinit_1", #["Node"], false, jinit_1_Node), 
        ("jinit_1", #["CssProperty"], false, jinit_1_CssProperty)],
    fieldInit := jfields,
    clinit := jclinit }

end jclass_CssPropertyView


