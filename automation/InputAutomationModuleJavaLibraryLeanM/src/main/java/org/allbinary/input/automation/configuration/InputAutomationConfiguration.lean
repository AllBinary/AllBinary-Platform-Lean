-- Generated Code Do Not Modify
-- package org.allbinary.input.automation.configuration
import AllBinaryJava
set_option linter.unusedVariables false
set_option maxHeartbeats 0
set_option maxRecDepth 20000


namespace jclass_InputAutomationConfiguration

def jfields (this : JV) : JM JV := do
    JR.setField this "logUtil" (<- JR.callStatic "LogUtil" "getInstance_0" #[])
    pure JV.null

def jclinit : JM JV := do
    pure JV.null


def m_getFile_0 (this : JV) (jargs : Array JV) : JM JV := do
    return (<- JR.new "File" #[(<- JR.getStatic "InputAutomationConfiguration" "FILENAME")])


def m_isInstalled_0 (this : JV) (jargs : Array JV) : JM JV := do
    return (<- JR.getField this "installed")


def m_setInstalled_1 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_installed : JV := (JR.arg jargs 0)
    JR.setField this "installed" l_installed
    let _ := (<- JR.call (<- JR.getField this "logUtil") "putF_3" #[(<- JR.concat (JV.str "Installed: ") l_installed), this, (JV.str "setIntalled")])
    pure JV.null


def m_getInputAutomationModuleConfigurationList_0 (this : JV) (jargs : Array JV) : JM JV := do
    return (<- JR.getField this "inputAutomationModuleConfigurationList")


def m_save_0 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_document : JV := (<- JR.callStatic "DomDocumentHelper" "create_0" #[])
    let mut l_file : JV := (<- JR.new "File" #[(<- JR.getStatic "InputAutomationConfiguration" "FILENAME")])
    let _ := (<- JR.call (<- JR.callStatic "FileUtil" "getInstance_0" #[]) "copy_2" #[(<- JR.new "AbPath" #[(<- JR.call l_file "getAbsolutePath_0" #[]), (<- JR.getField (<- JR.callStatic "StringUtil" "getInstance_0" #[]) "EMPTY_STRING")]), (<- JR.new "AbPath" #[(<- JR.concat (<- JR.call l_file "getAbsolutePath_0" #[]) (JV.str ".bak.xml")), (<- JR.getField (<- JR.callStatic "StringUtil" "getInstance_0" #[]) "EMPTY_STRING")])])
    let mut l_jaxbContext : JV := (<- JR.callStatic "JAXBContext" "newInstance_1" #[(<- JR.classOf "InputAutomationConfiguration")])
    let mut l_marshaller : JV := (<- JR.call l_jaxbContext "createMarshaller_0" #[])
    let _ := (<- JR.call l_marshaller "setProperty_2" #[(<- JR.getStatic "Marshaller" "JAXB_FORMATTED_OUTPUT"), (JV.bool true)])
    let _ := (<- JR.call l_marshaller "marshal_2" #[this, l_document])
    let _ := (<- JR.callStatic "DomDocumentFileHelper" "save_2" #[(<- JR.callStatic "FileWrapperUtil" "wrapFile_1" #[l_file]), l_document])
    pure JV.null


def jinit_0 (this : JV) (jargs : Array JV) : JM JV := do
    let _ <- JR.superInit "Object" this #[]
    let _ <- jfields this
    pure this

initialize JR.registerClass {
    name := "InputAutomationConfiguration",
    javaName := "org.allbinary.input.automation.configuration.InputAutomationConfiguration",
    super := "Object",
    interfaces := #[],
    isInterface := false,
    fields := #[("logUtil", JV.null), ("installed", (JV.bool false)), ("inputAutomationModuleConfigurationList", JV.null)],
    statics := #[("FILENAME", (JV.str "InputAutomationConfig.xml"))],
    methods := #[
        ("getFile_0", #[], true, m_getFile_0), 
        ("isInstalled_0", #[], false, m_isInstalled_0), 
        ("setInstalled_1", #["boolean"], false, m_setInstalled_1), 
        ("getInputAutomationModuleConfigurationList_0", #[], false, m_getInputAutomationModuleConfigurationList_0), 
        ("save_0", #[], false, m_save_0), 
        ("jinit_0", #[], false, jinit_0)],
    fieldInit := jfields,
    clinit := jclinit }

end jclass_InputAutomationConfiguration


