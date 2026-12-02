-- Generated Code Do Not Modify
-- package org.allbinary.business.user.modules.configuration
import AllBinaryJava
set_option linter.unusedVariables false
set_option maxHeartbeats 0
set_option maxRecDepth 20000


namespace jclass_UserConfiguration

def jfields (this : JV) : JM JV := do
    pure JV.null

def jclinit : JM JV := do
    pure JV.null


def m_getUserEmailConfigurationInterface_0 (this : JV) (jargs : Array JV) : JM JV := do
    return (<- JR.getField this "userEmailConfigurationInterface")


def m_setUserEmailConfigurationInterface_1 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_userEmailConfigurationInterface : JV := (JR.arg jargs 0)
    JR.setField this "userEmailConfigurationInterface" l_userEmailConfigurationInterface
    pure JV.null


def m_getTimeCreated_0 (this : JV) (jargs : Array JV) : JM JV := do
    return (<- JR.getField this "timeCreated")


def m_getTimeLastModified_0 (this : JV) (jargs : Array JV) : JM JV := do
    return (<- JR.getField this "timeLastModified")


def m_setTimeCreated_1 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_timeCreated : JV := (JR.arg jargs 0)
    JR.setField this "timeCreated" l_timeCreated
    pure JV.null


def m_setTimeLastModified_1 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_timeLastModified : JV := (JR.arg jargs 0)
    JR.setField this "timeLastModified" l_timeLastModified
    pure JV.null


def jinit_0 (this : JV) (jargs : Array JV) : JM JV := do
    let _ <- JR.superInit "Object" this #[]
    let _ <- jfields this
    JR.setField this "userEmailConfigurationInterface" (<- JR.new "UserEmailConfiguration" #[])
    JR.setField this "timeCreated" (<- JR.new "TimeCreated" #[(JV.int 0)])
    JR.setField this "timeLastModified" (<- JR.new "TimeLastModified" #[(JV.int 0)])
    pure this


def jinit_1 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_hashMap : JV := (JR.arg jargs 0)
    let _ <- JR.superInit "Object" this #[]
    let _ <- jfields this
    JR.setField this "userEmailConfigurationInterface" (<- JR.new "UserEmailConfiguration" #[l_hashMap])
    JR.setField this "timeCreated" (<- JR.new "TimeCreated" #[(<- JR.call l_hashMap "get_1" #[(<- JR.getField (<- JR.callStatic "EntryData" "getInstance_0" #[]) "TIMECREATED")])])
    JR.setField this "timeLastModified" (<- JR.new "TimeLastModified" #[(<- JR.call l_hashMap "get_1" #[(<- JR.getField (<- JR.callStatic "EntryData" "getInstance_0" #[]) "LASTMODIFIED")])])
    pure this

initialize JR.registerClass {
    name := "UserConfiguration",
    javaName := "org.allbinary.business.user.modules.configuration.UserConfiguration",
    super := "Object",
    interfaces := #["UserConfigurationInterface"],
    isInterface := false,
    fields := #[("userEmailConfigurationInterface", JV.null), ("timeCreated", JV.null), ("timeLastModified", JV.null)],
    statics := #[],
    methods := #[
        ("getUserEmailConfigurationInterface_0", #[], false, m_getUserEmailConfigurationInterface_0), 
        ("setUserEmailConfigurationInterface_1", #["UserEmailConfigurationInterface"], false, m_setUserEmailConfigurationInterface_1), 
        ("getTimeCreated_0", #[], false, m_getTimeCreated_0), 
        ("getTimeLastModified_0", #[], false, m_getTimeLastModified_0), 
        ("setTimeCreated_1", #["TimeCreated"], false, m_setTimeCreated_1), 
        ("setTimeLastModified_1", #["TimeLastModified"], false, m_setTimeLastModified_1), 
        ("jinit_0", #[], false, jinit_0), 
        ("jinit_1", #["HashMap"], false, jinit_1)],
    fieldInit := jfields,
    clinit := jclinit }

end jclass_UserConfiguration


