-- Generated Code Do Not Modify
-- package org.allbinary.input.automation.configuration
import AllBinaryJava
set_option linter.unusedVariables false
set_option maxHeartbeats 0
set_option maxRecDepth 20000


namespace jclass_InputAutomationConfigurationFactory

def jfields (this : JV) : JM JV := do
    JR.setField this "logUtil" (<- JR.callStatic "LogUtil" "getInstance_0" #[])
    JR.setField this "inputAutomationConfiguration" JV.null
    pure JV.null

def jclinit : JM JV := do
    JR.setStatic "InputAutomationConfigurationFactory" "instance" (<- JR.new "InputAutomationConfigurationFactory" #[])
    pure JV.null


def m_getInstance_0 (this : JV) (jargs : Array JV) : JM JV := do
    return (<- JR.getStatic "InputAutomationConfigurationFactory" "instance")


def m_init_1 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_abeClientInformation : JV := (JR.arg jargs 0)
    let mut l_logUtil : JV := (<- JR.callStatic "LogUtil" "getInstance_0" #[])
    let mut l_commonStrings : JV := (<- JR.callStatic "CommonStrings" "getInstance_0" #[])
    let mut l_INPUT_AUTOMATION_CONFIGURATION : JV := (JV.str "InputAutomationConfiguration")
    let mut l_file : JV := (<- JR.callStatic "InputAutomationConfiguration" "getFile_0" #[])
    if JR.truth (<- JR.call l_file "isFile_0" #[]) then
        let _ := (<- JR.call l_logUtil "putF_3" #[(JV.str "LoadingConfiguration"), l_INPUT_AUTOMATION_CONFIGURATION, (<- JR.getField l_commonStrings "INIT")])
        let mut l_jaxbContext : JV := (<- JR.callStatic "JAXBContext" "newInstance_1" #[(<- JR.classOf "InputAutomationConfiguration")])
        let mut l_unmarshaller : JV := (<- JR.call l_jaxbContext "createUnmarshaller_0" #[])
        let mut l_root : JV := (<- JR.call l_unmarshaller "unmarshal_2" #[(<- JR.new "StreamSource" #[(<- JR.new "FileInputStream" #[l_file])]), (<- JR.classOf "InputAutomationConfiguration")])
        JR.setField this "inputAutomationConfiguration" (<- JR.call l_root "getValue_0" #[])
        let mut l_inputAutomationModuleConfigurationList : JV := (<- JR.call (<- JR.getField this "inputAutomationConfiguration") "getInputAutomationModuleConfigurationList_0" #[])
        let _ := (<- JR.call l_logUtil "putF_3" #[(<- JR.concat (<- JR.concat (<- JR.concat (JV.str "isInstalled: ") (<- JR.call (<- JR.getField this "inputAutomationConfiguration") "isInstalled_0" #[])) (JV.str " inputAutomationModuleConfigurationList: ")) l_inputAutomationModuleConfigurationList), l_INPUT_AUTOMATION_CONFIGURATION, (<- JR.getField l_commonStrings "INIT")])
        if JR.truth (<- JR.ne l_inputAutomationModuleConfigurationList JV.null) then
            let mut l_size : JV := (JR.asI (<- JR.call l_inputAutomationModuleConfigurationList "size_0" #[]))
            let mut l_inputAutomationModuleConfiguration : JV := JV.null
            if true then
                let mut l_index : JV := (JR.asI (JV.int 0))
                repeat
                    if !(JR.truth (<- JR.lt l_index l_size)) then break
                    l_inputAutomationModuleConfiguration := (<- JR.call l_inputAutomationModuleConfigurationList "get_1" #[l_index])
                    let _ := (<- JR.call l_inputAutomationModuleConfiguration "init_1" #[l_abeClientInformation])
                    l_index := (JR.inc l_index)
                    pure ()
                pure ()
            pure ()
        let _ := (<- JR.call l_logUtil "putF_3" #[(JV.str "LoadedConfiguration"), l_INPUT_AUTOMATION_CONFIGURATION, (<- JR.getField l_commonStrings "INIT")])
        pure ()
    else
        let _ := (<- JR.call l_logUtil "putF_3" #[(JV.str "New Configuration"), l_INPUT_AUTOMATION_CONFIGURATION, (<- JR.getField l_commonStrings "INIT")])
        JR.setField this "inputAutomationConfiguration" (<- JR.new "InputAutomationConfiguration" #[])
        pure ()
    pure JV.null


def jinit_0 (this : JV) (jargs : Array JV) : JM JV := do
    let _ <- JR.superInit "Object" this #[]
    let _ <- jfields this
    pure this

initialize JR.registerClass {
    name := "InputAutomationConfigurationFactory",
    javaName := "org.allbinary.input.automation.configuration.InputAutomationConfigurationFactory",
    super := "Object",
    interfaces := #[],
    isInterface := false,
    fields := #[("logUtil", JV.null), ("inputAutomationConfiguration", JV.null)],
    statics := #[("instance", JV.null)],
    methods := #[
        ("getInstance_0", #[], true, m_getInstance_0), 
        ("init_1", #["AbeClientInformationInterface"], false, m_init_1), 
        ("jinit_0", #[], false, jinit_0)],
    fieldInit := jfields,
    clinit := jclinit }

end jclass_InputAutomationConfigurationFactory


