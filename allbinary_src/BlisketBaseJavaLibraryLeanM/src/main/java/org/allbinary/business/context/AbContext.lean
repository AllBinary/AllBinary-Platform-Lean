-- Generated Code Do Not Modify
-- package org.allbinary.business.context
import AllBinaryJava
set_option linter.unusedVariables false
set_option maxHeartbeats 0
set_option maxRecDepth 20000


namespace jclass_AbContext

def jfields (this : JV) : JM JV := do
    JR.setField this "logUtil" (<- JR.callStatic "LogUtil" "getInstance_0" #[])
    JR.setField this "commonStrings" (<- JR.callStatic "CommonStrings" "getInstance_0" #[])
    pure JV.null

def jclinit : JM JV := do
    pure JV.null


def m_getWeblisketSession_0 (this : JV) (jargs : Array JV) : JM JV := do
    return (<- JR.new "WeblisketSession" #[(<- JR.getField this "propertiesHashMap"), (<- JR.getField this "pageContext")])


def m_getPageContext_0 (this : JV) (jargs : Array JV) : JM JV := do
    return (<- JR.getField this "pageContext")


def m_getPropertiesHashMap_0 (this : JV) (jargs : Array JV) : JM JV := do
    return (<- JR.getField this "propertiesHashMap")


def jinit_2 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_propertiesHashMap : JV := (JR.arg jargs 0)
    let mut l_pageContext : JV := (JR.arg jargs 1)
    let _ <- JR.superInit "Object" this #[]
    let _ <- jfields this
    if JR.truth (<- JR.call (<- JR.getStatic "LogConfigTypes" "LOGGING") "contains_1" #[(<- JR.getField (<- JR.callStatic "LogConfigTypeFactory" "getInstance_0" #[]) "VIEW")]) then
        let _ := (<- JR.call (<- JR.getField this "logUtil") "putF_3" #[(<- JR.concat (JV.str "Properties HashMap: ") (<- JR.call l_propertiesHashMap "toString_0" #[])), this, (<- JR.getField (<- JR.getField this "commonStrings") "CONSTRUCTOR")])
        pure ()
    JR.setField this "propertiesHashMap" l_propertiesHashMap
    JR.setField this "pageContext" l_pageContext
    pure this

initialize JR.registerClass {
    name := "AbContext",
    javaName := "org.allbinary.business.context.AbContext",
    super := "Object",
    interfaces := #[],
    isInterface := false,
    fields := #[("logUtil", JV.null), ("commonStrings", JV.null), ("propertiesHashMap", JV.null), ("pageContext", JV.null)],
    statics := #[],
    methods := #[
        ("getWeblisketSession_0", #[], false, m_getWeblisketSession_0), 
        ("getPageContext_0", #[], false, m_getPageContext_0), 
        ("getPropertiesHashMap_0", #[], false, m_getPropertiesHashMap_0), 
        ("jinit_2", #["HashMap", "PageContext"], false, jinit_2)],
    fieldInit := jfields,
    clinit := jclinit }

end jclass_AbContext


