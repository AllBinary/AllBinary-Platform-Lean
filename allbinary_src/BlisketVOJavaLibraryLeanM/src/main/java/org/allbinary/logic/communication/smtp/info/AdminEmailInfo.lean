-- Generated Code Do Not Modify
-- package org.allbinary.logic.communication.smtp.info
import AllBinaryJava
set_option linter.unusedVariables false
set_option maxHeartbeats 0
set_option maxRecDepth 20000


namespace jclass_AdminEmailInfo

def jfields (this : JV) : JM JV := do
    JR.setField this "logUtil_AdminEmailInfo" (<- JR.callStatic "LogUtil" "getInstance_0" #[])
    pure JV.null

def jclinit : JM JV := do
    pure JV.null


def m_init_0 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_adminConfigurationInterface : JV := (<- JR.new "AdminConfiguration" #[])
    let mut l_contextConfigurationInterface : JV := (<- JR.call l_adminConfigurationInterface "getContextConfigurationInterface_0" #[])
    let mut l_emailServerConfigurationInterface : JV := (<- JR.call l_contextConfigurationInterface "getEmailServerConfigurationInterface_0" #[])
    let _ := (<- JR.callInherited this "AdminEmailInfo" "setEmailServerConfigurationInterface_1" #[l_emailServerConfigurationInterface])
    pure JV.null


def jinit_2 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_subject : JV := (JR.arg jargs 0)
    let mut l_textBody : JV := (JR.arg jargs 1)
    let _ <- JR.superInit "BasicEmailInfo" this #[l_subject, l_textBody]
    let _ <- jfields this
    if JR.truth (<- JR.call (<- JR.getStatic "LogConfigTypes" "LOGGING") "contains_1" #[(<- JR.getField (<- JR.callStatic "LogConfigTypeFactory" "getInstance_0" #[]) "EMAILLOGGING")]) then
        let mut l_commonStrings : JV := (<- JR.callStatic "CommonStrings" "getInstance_0" #[])
        let _ := (<- JR.call (<- JR.getField this "logUtil_AdminEmailInfo") "putF_3" #[(<- JR.getField l_commonStrings "START"), this, (<- JR.getField l_commonStrings "CONSTRUCTOR")])
        pure ()
    let _ := (<- JR.call this "init_0" #[])
    pure this

initialize JR.registerClass {
    name := "AdminEmailInfo",
    javaName := "org.allbinary.logic.communication.smtp.info.AdminEmailInfo",
    super := "BasicEmailInfo",
    interfaces := #[],
    isInterface := false,
    fields := #[("logUtil_AdminEmailInfo", JV.null)],
    statics := #[],
    methods := #[
        ("init_0", #[], false, m_init_0), 
        ("jinit_2", #["String", "String"], false, jinit_2)],
    fieldInit := jfields,
    clinit := jclinit }

end jclass_AdminEmailInfo


