-- Generated Code Do Not Modify
-- package org.allbinary.logic.visual.theme
import AllBinaryJava
set_option linter.unusedVariables false
set_option maxHeartbeats 0
set_option maxRecDepth 20000


namespace jclass_ThemePropertiesView

def jfields (this : JV) : JM JV := do
    pure JV.null

def jclinit : JM JV := do
    pure JV.null


def m_toXmlNode_1 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_document : JV := (JR.arg jargs 0)
    let mut l_node : JV := (<- JR.callStatic "ModDomHelper" "createNameValueNodes_3" #[l_document, (<- JR.getField (<- JR.callStatic "ThemeData" "getInstance_0" #[]) "NAME"), (<- JR.call (<- JR.getField this "themeInterface") "toHashMap_0" #[])])
    return l_node


def jinit_1 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_themeInterface : JV := (JR.arg jargs 0)
    let _ <- JR.superInit "Object" this #[]
    let _ <- jfields this
    JR.setField this "themeInterface" l_themeInterface
    pure this

initialize JR.registerClass {
    name := "ThemePropertiesView",
    javaName := "org.allbinary.logic.visual.theme.ThemePropertiesView",
    super := "Object",
    interfaces := #["DomNodeInterface"],
    isInterface := false,
    fields := #[("themeInterface", JV.null)],
    statics := #[],
    methods := #[
        ("toXmlNode_1", #["Document"], false, m_toXmlNode_1), 
        ("jinit_1", #["ThemeInterface"], false, jinit_1)],
    fieldInit := jfields,
    clinit := jclinit }

end jclass_ThemePropertiesView


