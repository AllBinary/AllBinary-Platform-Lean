-- Generated Code Do Not Modify
-- package org.allbinary.logic.io
import AllBinaryJava
set_option linter.unusedVariables false
set_option maxHeartbeats 0
set_option maxRecDepth 20000


namespace jclass_InputOutputTypeData

def jfields (this : JV) : JM JV := do
    JR.setField this "NAME" (JV.str "INPUT_OUTPUT_TYPE_NAME")
    JR.setField this "FILE" (JV.str "INPUT_OUTPUT_TYPE_FILE")
    JR.setField this "RESPONSE" (JV.str "INPUT_OUTPUT_TYPE_RESPONSE")
    JR.setField this "DB" (JV.str "INPUT_OUTPUT_TYPE_DB")
    JR.setField this "JSP" (JV.str "jsp")
    JR.setField this "JSP_FRAGMENT" (JV.str "jspf")
    JR.setField this "PHP" (JV.str "php")
    JR.setField this "ASP" (JV.str "asp")
    JR.setField this "PL" (JV.str "pl")
    JR.setField this "DEFAULT" (<- JR.getField this "JSP")
    JR.setField this "DEFAULT_FRAGMENT" (<- JR.getField this "JSP_FRAGMENT")
    pure JV.null

def jclinit : JM JV := do
    JR.setStatic "InputOutputTypeData" "instance" (<- JR.new "InputOutputTypeData" #[])
    pure JV.null


def m_getInstance_0 (this : JV) (jargs : Array JV) : JM JV := do
    return (<- JR.getStatic "InputOutputTypeData" "instance")


def jinit_0 (this : JV) (jargs : Array JV) : JM JV := do
    let _ <- JR.superInit "Object" this #[]
    let _ <- jfields this
    pure this

initialize JR.registerClass {
    name := "InputOutputTypeData",
    javaName := "org.allbinary.logic.io.InputOutputTypeData",
    super := "Object",
    interfaces := #[],
    isInterface := false,
    fields := #[("NAME", JV.null), ("FILE", JV.null), ("RESPONSE", JV.null), ("DB", JV.null), ("JSP", JV.null), ("JSP_FRAGMENT", JV.null), ("PHP", JV.null), ("ASP", JV.null), ("PL", JV.null), ("DEFAULT", JV.null), ("DEFAULT_FRAGMENT", JV.null)],
    statics := #[("instance", JV.null)],
    methods := #[
        ("getInstance_0", #[], true, m_getInstance_0), 
        ("jinit_0", #[], false, jinit_0)],
    fieldInit := jfields,
    clinit := jclinit }

end jclass_InputOutputTypeData


