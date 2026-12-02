-- Generated Code Do Not Modify
-- package org.allbinary.logic.communication.smtp.info
import AllBinaryJava
set_option linter.unusedVariables false
set_option maxHeartbeats 0
set_option maxRecDepth 20000


namespace jclass_EmailInfo

def jfields (this : JV) : JM JV := do
    JR.setField this "logUtil" (<- JR.callStatic "LogUtil" "getInstance_0" #[])
    pure JV.null

def jclinit : JM JV := do
    pure JV.null


def m_init_3 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_basicEmailInfo : JV := (JR.arg jargs 0)
    let mut l_htmlAttachment : JV := (JR.arg jargs 1)
    let mut l_contentBase : JV := (JR.arg jargs 2)
    JR.setField this "basicEmailInfo" l_basicEmailInfo
    JR.setField this "htmlAttachment" l_htmlAttachment
    JR.setField this "contentBase" l_contentBase
    pure JV.null


def m_getBasicEmailInfo_0 (this : JV) (jargs : Array JV) : JM JV := do
    return (<- JR.getField this "basicEmailInfo")


def m_getHtmlAttachment_0 (this : JV) (jargs : Array JV) : JM JV := do
    return (<- JR.getField this "htmlAttachment")


def m_getContentBase_0 (this : JV) (jargs : Array JV) : JM JV := do
    return (<- JR.getField this "contentBase")


def m_toString_0 (this : JV) (jargs : Array JV) : JM JV := do
    return (<- JR.concat (JV.str "Email Info: \n ") (<- JR.call (<- JR.call this "getBasicEmailInfo_0" #[]) "toString_0" #[]))


def jinit_1 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_basicEmailInfo : JV := (JR.arg jargs 0)
    let _ <- JR.superInit "Object" this #[]
    let _ <- jfields this
    if JR.truth (<- JR.call (<- JR.getStatic "LogConfigTypes" "LOGGING") "contains_1" #[(<- JR.getField (<- JR.callStatic "LogConfigTypeFactory" "getInstance_0" #[]) "EMAILLOGGING")]) then
        let mut l_commonStrings : JV := (<- JR.callStatic "CommonStrings" "getInstance_0" #[])
        let _ := (<- JR.call (<- JR.getField this "logUtil") "putF_3" #[(<- JR.getField l_commonStrings "START"), this, (<- JR.getField l_commonStrings "CONSTRUCTOR")])
        pure ()
    let _ := (<- JR.call this "init_3" #[l_basicEmailInfo, JV.null, JV.null])
    pure this


def jinit_3 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_basicEmailInfo : JV := (JR.arg jargs 0)
    let mut l_htmlAttachment : JV := (JR.arg jargs 1)
    let mut l_contentBase : JV := (JR.arg jargs 2)
    let _ <- JR.superInit "Object" this #[]
    let _ <- jfields this
    if JR.truth (<- JR.call (<- JR.getStatic "LogConfigTypes" "LOGGING") "contains_1" #[(<- JR.getField (<- JR.callStatic "LogConfigTypeFactory" "getInstance_0" #[]) "EMAILLOGGING")]) then
        let mut l_commonStrings : JV := (<- JR.callStatic "CommonStrings" "getInstance_0" #[])
        let _ := (<- JR.call (<- JR.getField this "logUtil") "putF_3" #[(<- JR.getField l_commonStrings "START"), this, (<- JR.getField l_commonStrings "CONSTRUCTOR")])
        pure ()
    let _ := (<- JR.call this "init_3" #[l_basicEmailInfo, JV.null, JV.null])
    pure this

initialize JR.registerClass {
    name := "EmailInfo",
    javaName := "org.allbinary.logic.communication.smtp.info.EmailInfo",
    super := "Object",
    interfaces := #[],
    isInterface := false,
    fields := #[("logUtil", JV.null), ("basicEmailInfo", JV.null), ("htmlAttachment", JV.null), ("contentBase", JV.null)],
    statics := #[],
    methods := #[
        ("init_3", #["BasicEmailInfo", "String", "String"], false, m_init_3), 
        ("getBasicEmailInfo_0", #[], false, m_getBasicEmailInfo_0), 
        ("getHtmlAttachment_0", #[], false, m_getHtmlAttachment_0), 
        ("getContentBase_0", #[], false, m_getContentBase_0), 
        ("toString_0", #[], false, m_toString_0), 
        ("jinit_1", #["BasicEmailInfo"], false, jinit_1), 
        ("jinit_3", #["BasicEmailInfo", "String", "String"], false, jinit_3)],
    fieldInit := jfields,
    clinit := jclinit }

end jclass_EmailInfo


