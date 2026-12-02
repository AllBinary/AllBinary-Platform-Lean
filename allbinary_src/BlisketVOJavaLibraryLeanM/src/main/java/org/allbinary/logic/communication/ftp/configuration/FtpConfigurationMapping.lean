-- Generated Code Do Not Modify
-- package org.allbinary.logic.communication.ftp.configuration
import AllBinaryJava
set_option linter.unusedVariables false
set_option maxHeartbeats 0
set_option maxRecDepth 20000


namespace jclass_FtpConfigurationMapping

def jfields (this : JV) : JM JV := do
    pure JV.null

def jclinit : JM JV := do
    pure JV.null


def m_toHashMap_0 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_hashMap : JV := (<- JR.call (<- JR.callStatic "StdUtil" "getInstance_0" #[]) "createHashMap_0" #[])
    let _ := (<- JR.call l_hashMap "put_2" #[(<- JR.getStatic "FtpConfigurationData" "SERVER"), (<- JR.call (<- JR.getField this "ftpConfigurationInterface") "getServer_0" #[])])
    let _ := (<- JR.call l_hashMap "put_2" #[(<- JR.getStatic "FtpConfigurationData" "USERNAME"), (<- JR.call (<- JR.getField this "ftpConfigurationInterface") "getUserName_0" #[])])
    let _ := (<- JR.call l_hashMap "put_2" #[(<- JR.getStatic "FtpConfigurationData" "PASSWORD"), (<- JR.call (<- JR.getField this "ftpConfigurationInterface") "getPassword_0" #[])])
    let _ := (<- JR.call l_hashMap "put_2" #[(<- JR.getStatic "FtpConfigurationData" "PATH"), (<- JR.call (<- JR.getField this "ftpConfigurationInterface") "getPath_0" #[])])
    return l_hashMap


def m_getKey_0 (this : JV) (jargs : Array JV) : JM JV := do
    return (<- JR.getStatic "FtpConfigurationData" "NAME")


def m_toVector_0 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_vector : JV := (<- JR.new "BasicArrayListD" #[])
    let _ := (<- JR.call l_vector "add_1" #[(<- JR.call (<- JR.getField this "ftpConfigurationInterface") "getServer_0" #[])])
    let _ := (<- JR.call l_vector "add_1" #[(<- JR.call (<- JR.getField this "ftpConfigurationInterface") "getUserName_0" #[])])
    let _ := (<- JR.call l_vector "add_1" #[(<- JR.call (<- JR.getField this "ftpConfigurationInterface") "getPassword_0" #[])])
    let _ := (<- JR.call l_vector "add_1" #[(<- JR.call (<- JR.getField this "ftpConfigurationInterface") "getPath_0" #[])])
    return l_vector


def jinit_1 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_ftpConfigurationInterface : JV := (JR.arg jargs 0)
    let _ <- JR.superInit "Object" this #[]
    let _ <- jfields this
    JR.setField this "ftpConfigurationInterface" l_ftpConfigurationInterface
    pure this

initialize JR.registerClass {
    name := "FtpConfigurationMapping",
    javaName := "org.allbinary.logic.communication.ftp.configuration.FtpConfigurationMapping",
    super := "Object",
    interfaces := #["TableMappingInterface"],
    isInterface := false,
    fields := #[("ftpConfigurationInterface", JV.null)],
    statics := #[],
    methods := #[
        ("toHashMap_0", #[], false, m_toHashMap_0), 
        ("getKey_0", #[], false, m_getKey_0), 
        ("toVector_0", #[], false, m_toVector_0), 
        ("jinit_1", #["FtpConfigurationInterface"], false, jinit_1)],
    fieldInit := jfields,
    clinit := jclinit }

end jclass_FtpConfigurationMapping


