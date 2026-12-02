-- Generated Code Do Not Modify
-- package org.allbinary.business.context.configuration
import AllBinaryJava
set_option linter.unusedVariables false
set_option maxHeartbeats 0
set_option maxRecDepth 20000


namespace jclass_ContextConfiguration

def jfields (this : JV) : JM JV := do
    JR.setField this "logUtil" (<- JR.callStatic "LogUtil" "getInstance_0" #[])
    JR.setField this "commonStrings" (<- JR.callStatic "CommonStrings" "getInstance_0" #[])
    pure JV.null

def jclinit : JM JV := do
    pure JV.null


def m_getEmailServerConfigurationInterface_0 (this : JV) (jargs : Array JV) : JM JV := do
    return (<- JR.getField this "emailServerConfigurationInterface")


def m_setEmailServerConfigurationInterface_1 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_emailServerConfigurationInterface : JV := (JR.arg jargs 0)
    JR.setField this "emailServerConfigurationInterface" l_emailServerConfigurationInterface
    pure JV.null


def jinit_0 (this : JV) (jargs : Array JV) : JM JV := do
    let _ <- JR.superInit "Object" this #[]
    let _ <- jfields this
    let _ := (<- JR.call (<- JR.getField this "logUtil") "putF_3" #[(<- JR.getField (<- JR.getField this "commonStrings") "START"), this, (JV.str "ContextConfiguration")])
    let _ := (<- JR.call this "setEmailServerConfigurationInterface_1" #[(<- JR.new "EmailServerConfiguration" #[])])
    pure this


def jinit_1 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_hashMap : JV := (JR.arg jargs 0)
    let _ <- JR.superInit "Object" this #[]
    let _ <- jfields this
    let _ := (<- JR.call (<- JR.getField this "logUtil") "putF_3" #[(<- JR.getField (<- JR.getField this "commonStrings") "START"), this, (JV.str "ContextConfiguration(HashMap)")])
    let _ := (<- JR.call this "setEmailServerConfigurationInterface_1" #[(<- JR.new "EmailServerConfiguration" #[l_hashMap])])
    pure this

initialize JR.registerClass {
    name := "ContextConfiguration",
    javaName := "org.allbinary.business.context.configuration.ContextConfiguration",
    super := "Object",
    interfaces := #["ContextConfigurationInterface"],
    isInterface := false,
    fields := #[("logUtil", JV.null), ("commonStrings", JV.null), ("emailServerConfigurationInterface", JV.null)],
    statics := #[],
    methods := #[
        ("getEmailServerConfigurationInterface_0", #[], false, m_getEmailServerConfigurationInterface_0), 
        ("setEmailServerConfigurationInterface_1", #["EmailServerConfigurationInterface"], false, m_setEmailServerConfigurationInterface_1), 
        ("jinit_0", #[], false, jinit_0), 
        ("jinit_1", #["HashMap"], false, jinit_1)],
    fieldInit := jfields,
    clinit := jclinit }

end jclass_ContextConfiguration


