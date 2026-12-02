-- Generated Code Do Not Modify
-- package org.allbinary.globals
import AllBinaryJava
set_option linter.unusedVariables false
set_option maxHeartbeats 0
set_option maxRecDepth 20000


namespace jclass_UrlGlobalsView

def jfields (this : JV) : JM JV := do
    pure JV.null

def jclinit : JM JV := do
    pure JV.null


def m_toXmlNode_1 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_document : JV := (JR.arg jargs 0)
    let mut l_hashMap : JV := (<- JR.call (<- JR.callStatic "StdUtil" "getInstance_0" #[]) "createHashMap_0" #[])
    let _ := (<- JR.call l_hashMap "put_2" #[(<- JR.getStatic "UrlGlobalsData" "WEBAPPPATH"), (<- JR.call (<- JR.getInherited this "UrlGlobalsView" "URLGLOBALS") "getWebappPath_0" #[])])
    let mut l_node : JV := (<- JR.callStatic "ModDomHelper" "createNameValueNodes_3" #[l_document, (<- JR.getStatic "UrlGlobalsData" "NAME"), l_hashMap])
    return l_node


def jinit_0 (this : JV) (jargs : Array JV) : JM JV := do
    let _ <- JR.superInit "Object" this #[]
    let _ <- jfields this
    pure this

initialize JR.registerClass {
    name := "UrlGlobalsView",
    javaName := "org.allbinary.globals.UrlGlobalsView",
    super := "Object",
    interfaces := #["DomNodeInterface"],
    isInterface := false,
    fields := #[],
    statics := #[],
    methods := #[
        ("toXmlNode_1", #["Document"], false, m_toXmlNode_1), 
        ("jinit_0", #[], false, jinit_0)],
    fieldInit := jfields,
    clinit := jclinit }

end jclass_UrlGlobalsView


