-- Generated Code Do Not Modify
-- package org.allbinary.logic.communication.ftp.configuration
import AllBinaryJava
set_option linter.unusedVariables false
set_option maxHeartbeats 0
set_option maxRecDepth 20000


namespace jclass_FtpConfiguration

def jfields (this : JV) : JM JV := do
    pure JV.null

def jclinit : JM JV := do
    pure JV.null


def m_getServer_0 (this : JV) (jargs : Array JV) : JM JV := do
    return (<- JR.getField this "ftpServer")


def m_getPath_0 (this : JV) (jargs : Array JV) : JM JV := do
    return (<- JR.getField this "ftpPath")


def m_getUserName_0 (this : JV) (jargs : Array JV) : JM JV := do
    return (<- JR.getField this "ftpUserName")


def m_getPassword_0 (this : JV) (jargs : Array JV) : JM JV := do
    return (<- JR.getField this "ftpPassword")


def m_setServer_1 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_value : JV := (JR.arg jargs 0)
    JR.setField this "ftpServer" l_value
    pure JV.null


def m_setPath_1 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_value : JV := (JR.arg jargs 0)
    JR.setField this "ftpPath" l_value
    pure JV.null


def m_setUserName_1 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_value : JV := (JR.arg jargs 0)
    JR.setField this "ftpUserName" l_value
    pure JV.null


def m_setPassword_1 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_value : JV := (JR.arg jargs 0)
    JR.setField this "ftpPassword" l_value
    pure JV.null


def jinit_0 (this : JV) (jargs : Array JV) : JM JV := do
    let _ <- JR.superInit "Object" this #[]
    let _ <- jfields this
    pure this


def jinit_1 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_hashMap : JV := (JR.arg jargs 0)
    let _ <- JR.superInit "Object" this #[]
    let _ <- jfields this
    JR.setField this "ftpServer" (<- JR.call l_hashMap "get_1" #[(<- JR.getStatic "FtpConfigurationData" "SERVER")])
    JR.setField this "ftpPath" (<- JR.call l_hashMap "get_1" #[(<- JR.getStatic "FtpConfigurationData" "PATH")])
    JR.setField this "ftpUserName" (<- JR.call l_hashMap "get_1" #[(<- JR.getStatic "FtpConfigurationData" "USERNAME")])
    JR.setField this "ftpPassword" (<- JR.call l_hashMap "get_1" #[(<- JR.getStatic "FtpConfigurationData" "PASSWORD")])
    pure this

initialize JR.registerClass {
    name := "FtpConfiguration",
    javaName := "org.allbinary.logic.communication.ftp.configuration.FtpConfiguration",
    super := "Object",
    interfaces := #["FtpConfigurationInterface"],
    isInterface := false,
    fields := #[("ftpServer", JV.null), ("ftpPath", JV.null), ("ftpUserName", JV.null), ("ftpPassword", JV.null)],
    statics := #[],
    methods := #[
        ("getServer_0", #[], false, m_getServer_0), 
        ("getPath_0", #[], false, m_getPath_0), 
        ("getUserName_0", #[], false, m_getUserName_0), 
        ("getPassword_0", #[], false, m_getPassword_0), 
        ("setServer_1", #["String"], false, m_setServer_1), 
        ("setPath_1", #["String"], false, m_setPath_1), 
        ("setUserName_1", #["String"], false, m_setUserName_1), 
        ("setPassword_1", #["String"], false, m_setPassword_1), 
        ("jinit_0", #[], false, jinit_0), 
        ("jinit_1", #["HashMap"], false, jinit_1)],
    fieldInit := jfields,
    clinit := jclinit }

end jclass_FtpConfiguration


