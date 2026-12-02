-- Generated Code Do Not Modify
-- package org.allbinary.logic.communication.ftp.configuration
import AllBinaryJava
set_option linter.unusedVariables false
set_option maxHeartbeats 0
set_option maxRecDepth 20000


namespace jclass_FtpConfigurationView

def jfields (this : JV) : JM JV := do
    pure JV.null

def jclinit : JM JV := do
    pure JV.null


def m_toXmlNode_1 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_document : JV := (JR.arg jargs 0)
    let mut l_ftpConfigurationMapping : JV := (<- JR.new "FtpConfigurationMapping" #[(<- JR.call this "getFtpConfigurationInterface_0" #[])])
    let mut l_hashMap : JV := (<- JR.call l_ftpConfigurationMapping "toHashMap_0" #[])
    let mut l_node : JV := (<- JR.callStatic "ModDomHelper" "createNameValueNodes_3" #[l_document, (<- JR.getStatic "FtpConfigurationData" "NAME"), l_hashMap])
    return l_node


def m_getFtpConfigurationInterface_0 (this : JV) (jargs : Array JV) : JM JV := do
    return (<- JR.getField this "ftpConfigurationInterface")


def m_setFtpConfigurationInterface_1 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_ftpConfigurationInterface : JV := (JR.arg jargs 0)
    JR.setField this "ftpConfigurationInterface" l_ftpConfigurationInterface
    pure JV.null


def jinit_1_Node (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_node : JV := (JR.arg jargs 0)
    let _ <- JR.superInit "Object" this #[]
    let _ <- jfields this
    let _ := (<- JR.call this "setFtpConfigurationInterface_1" #[(<- JR.new "FtpConfiguration" #[])])
    let mut l_chileNodeList : JV := (<- JR.call l_node "getChildNodes_0" #[])
    let mut l_server : JV := (<- JR.callStatic "DomNodeHelper" "getTextNodeValue_2" #[(<- JR.getStatic "FtpConfigurationData" "SERVER"), l_chileNodeList])
    let _ := (<- JR.call (<- JR.call this "getFtpConfigurationInterface_0" #[]) "setServer_1" #[l_server])
    let mut l_userName : JV := (<- JR.callStatic "DomNodeHelper" "getTextNodeValue_2" #[(<- JR.getStatic "FtpConfigurationData" "USERNAME"), l_chileNodeList])
    let _ := (<- JR.call (<- JR.call this "getFtpConfigurationInterface_0" #[]) "setUserName_1" #[l_userName])
    let mut l_password : JV := (<- JR.callStatic "DomNodeHelper" "getTextNodeValue_2" #[(<- JR.getStatic "FtpConfigurationData" "PASSWORD"), l_chileNodeList])
    let _ := (<- JR.call (<- JR.call this "getFtpConfigurationInterface_0" #[]) "setPassword_1" #[l_password])
    let mut l_path : JV := (<- JR.callStatic "DomNodeHelper" "getTextNodeValue_2" #[(<- JR.getStatic "FtpConfigurationData" "PATH"), l_chileNodeList])
    let _ := (<- JR.call (<- JR.call this "getFtpConfigurationInterface_0" #[]) "setPath_1" #[l_path])
    pure this


def jinit_1_FtpConfigurationInterface (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_ftpConfigurationInterface : JV := (JR.arg jargs 0)
    let _ <- JR.superInit "Object" this #[]
    let _ <- jfields this
    let _ := (<- JR.call this "setFtpConfigurationInterface_1" #[l_ftpConfigurationInterface])
    pure this

initialize JR.registerClass {
    name := "FtpConfigurationView",
    javaName := "org.allbinary.logic.communication.ftp.configuration.FtpConfigurationView",
    super := "Object",
    interfaces := #["DomNodeInterface"],
    isInterface := false,
    fields := #[("ftpConfigurationInterface", JV.null)],
    statics := #[],
    methods := #[
        ("toXmlNode_1", #["Document"], false, m_toXmlNode_1), 
        ("getFtpConfigurationInterface_0", #[], false, m_getFtpConfigurationInterface_0), 
        ("setFtpConfigurationInterface_1", #["FtpConfigurationInterface"], false, m_setFtpConfigurationInterface_1), 
        ("jinit_1", #["Node"], false, jinit_1_Node), 
        ("jinit_1", #["FtpConfigurationInterface"], false, jinit_1_FtpConfigurationInterface)],
    fieldInit := jfields,
    clinit := jclinit }

end jclass_FtpConfigurationView


