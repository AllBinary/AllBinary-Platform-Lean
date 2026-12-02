-- Generated Code Do Not Modify
-- package org.allbinary.logic.communication.smtp.configuration.server
import AllBinaryJava
set_option linter.unusedVariables false
set_option maxHeartbeats 0
set_option maxRecDepth 20000


namespace jclass_EmailServerConfigurationMapping

def jfields (this : JV) : JM JV := do
    pure JV.null

def jclinit : JM JV := do
    pure JV.null


def m_toHashMap_0 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_hashMap : JV := (<- JR.call (<- JR.callStatic "StdUtil" "getInstance_0" #[]) "createHashMap_0" #[])
    let _ := (<- JR.call l_hashMap "put_2" #[(<- JR.getStatic "EmailServerConfigurationData" "SERVER"), (<- JR.call (<- JR.getField this "emailServerConfigurationInterface") "getSmtpServer_0" #[])])
    let _ := (<- JR.call l_hashMap "put_2" #[(<- JR.getStatic "EmailServerConfigurationData" "ACCOUNT"), (<- JR.call (<- JR.getField this "emailServerConfigurationInterface") "getAccountName_0" #[])])
    let _ := (<- JR.call l_hashMap "put_2" #[(<- JR.getStatic "EmailServerConfigurationData" "PASSWORD"), (<- JR.call (<- JR.getField this "emailServerConfigurationInterface") "getPassword_0" #[])])
    return l_hashMap


def m_getKey_0 (this : JV) (jargs : Array JV) : JM JV := do
    return (<- JR.getStatic "EmailServerConfigurationData" "NAME")


def m_toVector_0 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_vector : JV := (<- JR.new "BasicArrayListD" #[])
    let _ := (<- JR.call l_vector "add_1" #[(<- JR.call (<- JR.getField this "emailServerConfigurationInterface") "getSmtpServer_0" #[])])
    return l_vector


def jinit_1 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_emailServerConfigurationInterface : JV := (JR.arg jargs 0)
    let _ <- JR.superInit "Object" this #[]
    let _ <- jfields this
    JR.setField this "emailServerConfigurationInterface" l_emailServerConfigurationInterface
    pure this

initialize JR.registerClass {
    name := "EmailServerConfigurationMapping",
    javaName := "org.allbinary.logic.communication.smtp.configuration.server.EmailServerConfigurationMapping",
    super := "Object",
    interfaces := #["TableMappingInterface"],
    isInterface := false,
    fields := #[("emailServerConfigurationInterface", JV.null)],
    statics := #[],
    methods := #[
        ("toHashMap_0", #[], false, m_toHashMap_0), 
        ("getKey_0", #[], false, m_getKey_0), 
        ("toVector_0", #[], false, m_toVector_0), 
        ("jinit_1", #["EmailServerConfigurationInterface"], false, jinit_1)],
    fieldInit := jfields,
    clinit := jclinit }

end jclass_EmailServerConfigurationMapping


