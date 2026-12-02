-- Generated Code Do Not Modify
-- package org.allbinary.logic.communication.smtp.configuration.user
import AllBinaryJava
set_option linter.unusedVariables false
set_option maxHeartbeats 0
set_option maxRecDepth 20000


namespace jclass_UserEmailConfiguration

def jfields (this : JV) : JM JV := do
    JR.setField this "logUtil" (<- JR.callStatic "LogUtil" "getInstance_0" #[])
    JR.setField this "commonStrings" (<- JR.callStatic "CommonStrings" "getInstance_0" #[])
    pure JV.null

def jclinit : JM JV := do
    pure JV.null


def m_getUserEmailEventsConfigurationInterface_0 (this : JV) (jargs : Array JV) : JM JV := do
    return (<- JR.getField this "userEmailEventsConfigurationInterface")


def m_setUserEmailEventsConfigurationInterface_1 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_userEmailEventsConfigurationInterface : JV := (JR.arg jargs 0)
    JR.setField this "userEmailEventsConfigurationInterface" l_userEmailEventsConfigurationInterface
    pure JV.null


def jinit_0 (this : JV) (jargs : Array JV) : JM JV := do
    let _ <- JR.superInit "Object" this #[]
    let _ <- jfields this
    if JR.truth (<- JR.call (<- JR.getStatic "LogConfigTypes" "LOGGING") "contains_1" #[(<- JR.getField (<- JR.callStatic "LogConfigTypeFactory" "getInstance_0" #[]) "EMAILLOGGING")]) then
        let _ := (<- JR.call (<- JR.getField this "logUtil") "putF_3" #[(<- JR.getField (<- JR.getField this "commonStrings") "CONSTRUCTOR"), this, (<- JR.getField (<- JR.getField this "commonStrings") "CONSTRUCTOR")])
        pure ()
    let _ := (<- JR.call this "setUserEmailEventsConfigurationInterface_1" #[(<- JR.new "UserEmailEventsConfiguration" #[])])
    pure this


def jinit_1 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_hashMap : JV := (JR.arg jargs 0)
    let _ <- JR.superInit "Object" this #[]
    let _ <- jfields this
    if JR.truth (<- JR.call (<- JR.getStatic "LogConfigTypes" "LOGGING") "contains_1" #[(<- JR.getField (<- JR.callStatic "LogConfigTypeFactory" "getInstance_0" #[]) "EMAILLOGGING")]) then
        let _ := (<- JR.call (<- JR.getField this "logUtil") "putF_3" #[(<- JR.getField (<- JR.getField this "commonStrings") "CONSTRUCTOR"), this, (<- JR.getField (<- JR.getField this "commonStrings") "CONSTRUCTOR")])
        pure ()
    let _ := (<- JR.call this "setUserEmailEventsConfigurationInterface_1" #[(<- JR.new "UserEmailEventsConfiguration" #[l_hashMap])])
    pure this

initialize JR.registerClass {
    name := "UserEmailConfiguration",
    javaName := "org.allbinary.logic.communication.smtp.configuration.user.UserEmailConfiguration",
    super := "Object",
    interfaces := #["UserEmailConfigurationInterface"],
    isInterface := false,
    fields := #[("logUtil", JV.null), ("commonStrings", JV.null), ("userEmailEventsConfigurationInterface", JV.null)],
    statics := #[],
    methods := #[
        ("getUserEmailEventsConfigurationInterface_0", #[], false, m_getUserEmailEventsConfigurationInterface_0), 
        ("setUserEmailEventsConfigurationInterface_1", #["UserEmailEventsConfigurationInterface"], false, m_setUserEmailEventsConfigurationInterface_1), 
        ("jinit_0", #[], false, jinit_0), 
        ("jinit_1", #["HashMap"], false, jinit_1)],
    fieldInit := jfields,
    clinit := jclinit }

end jclass_UserEmailConfiguration


