-- Generated Code Do Not Modify
-- package org.allbinary.input.automation.module.configuration
import AllBinaryJava
set_option linter.unusedVariables false
set_option maxHeartbeats 0
set_option maxRecDepth 20000


namespace jclass_InputAutomationModuleConfigurations

def jfields (this : JV) : JM JV := do
    JR.setField this "logUtil" (<- JR.callStatic "LogUtil" "getInstance_0" #[])
    pure JV.null

def jclinit : JM JV := do
    pure JV.null


def m_add_1 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_inputAutomationModuleConfiguration : JV := (JR.arg jargs 0)
    let _ := (<- JR.call (<- JR.call this "getHashMap_0" #[]) "put_2" #[(<- JR.call l_inputAutomationModuleConfiguration "getClassName_0" #[]), l_inputAutomationModuleConfiguration])
    pure JV.null


def m_remove_1 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_inputAutomationModuleConfiguration : JV := (JR.arg jargs 0)
    let _ := (<- JR.call (<- JR.call this "getHashMap_0" #[]) "remove_1" #[(<- JR.call l_inputAutomationModuleConfiguration "getClassName_0" #[])])
    pure JV.null


def m_getHashMap_0 (this : JV) (jargs : Array JV) : JM JV := do
    return (<- JR.getField this "hashMap")


def m_setHashMap_1 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_hashMap : JV := (JR.arg jargs 0)
    JR.setField this "hashMap" l_hashMap
    pure JV.null


def jinit_2_AbeClientInformationInterface_File (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_abeClientInformation : JV := (JR.arg jargs 0)
    let mut l_file : JV := (JR.arg jargs 1)
    let _ <- JR.superInit "Object" this #[]
    let _ <- jfields this
    let _ := (<- JR.call this "setHashMap_1" #[(<- JR.new "HashMap" #[])])
    let mut l_bytes : JV := (<- JR.newArray "B" 1 #[(JV.int 100000)])
    let mut l_idFile : JV := (<- JR.new "FileInputStream" #[l_file])
    let mut l_length : JV := (JR.asI (<- JR.call l_idFile "read_1" #[l_bytes]))
    let mut l_data : JV := (<- JR.new "String" #[l_bytes])
    let mut l_endIndex : JV := (JR.asI (<- JR.call l_data "lastIndexOf_1" #[(JV.char 62)]))
    let mut l_document : JV := (<- JR.callStatic "DomDocumentHelper" "create_1" #[(<- JR.call l_data "substring_2" #[(JV.int 0), (<- JR.add l_endIndex (JV.int 1))])])
    let mut l_nodeList : JV := (<- JR.call l_document "getElementsByTagName_1" #[(<- JR.getStatic "NewInputAutomationModulesData" "NAME")])
    if JR.truth (<- JR.gt (<- JR.call l_nodeList "getLength_0" #[]) (JV.int 0)) then
        let mut l_nameNodeList : JV := (<- JR.call l_document "getElementsByTagName_1" #[(<- JR.getStatic "InputAutomationModuleData" "NAME")])
        let _ := (<- JR.call (<- JR.getField this "logUtil") "putF_3" #[(<- JR.concat (JV.str "Number Of Module(s) Specified: ") (<- JR.call l_nameNodeList "getLength_0" #[])), this, (JV.str "Contructor")])
        if true then
            let mut l_index : JV := (JR.asI (JV.int 0))
            repeat
                if !(JR.truth (<- JR.lt l_index (<- JR.call l_nameNodeList "getLength_0" #[]))) then break
                let mut l_node : JV := (<- JR.call l_nameNodeList "item_1" #[l_index])
                let _ := (<- JR.call this "add_1" #[(<- JR.new "InputAutomationModuleConfiguration" #[l_abeClientInformation, l_node])])
                l_index := (JR.inc l_index)
                pure ()
            pure ()
        pure ()
    pure this


def jinit_2_AbeClientInformationInterface_Document (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_abeClientInformation : JV := (JR.arg jargs 0)
    let mut l_document : JV := (JR.arg jargs 1)
    let _ <- JR.superInit "Object" this #[]
    let _ <- jfields this
    let _ := (<- JR.call this "setHashMap_1" #[(<- JR.new "HashMap" #[])])
    let mut l_nameNodeList : JV := (<- JR.call l_document "getElementsByTagName_1" #[(<- JR.getStatic "InputAutomationModuleData" "NAME")])
    let _ := (<- JR.call (<- JR.getField this "logUtil") "putF_3" #[(<- JR.concat (JV.str "Number Of Module(s) Specified: ") (<- JR.call l_nameNodeList "getLength_0" #[])), this, (JV.str "Contructor")])
    if true then
        let mut l_index : JV := (JR.asI (JV.int 0))
        repeat
            if !(JR.truth (<- JR.lt l_index (<- JR.call l_nameNodeList "getLength_0" #[]))) then break
            let mut l_node : JV := (<- JR.call l_nameNodeList "item_1" #[l_index])
            let _ := (<- JR.call this "add_1" #[(<- JR.new "InputAutomationModuleConfiguration" #[l_abeClientInformation, l_node])])
            l_index := (JR.inc l_index)
            pure ()
        pure ()
    pure this


def jinit_1 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_inputAutomationModuleConfigurationList : JV := (JR.arg jargs 0)
    let _ <- JR.superInit "Object" this #[]
    let _ <- jfields this
    let _ := (<- JR.call this "setHashMap_1" #[(<- JR.new "HashMap" #[])])
    let mut l_size : JV := (JR.asI (<- JR.call l_inputAutomationModuleConfigurationList "size_0" #[]))
    let mut l_inputAutomationModuleConfiguration : JV := JV.null
    if true then
        let mut l_index : JV := (JR.asI (JV.int 0))
        repeat
            if !(JR.truth (<- JR.lt l_index l_size)) then break
            l_inputAutomationModuleConfiguration := (<- JR.call l_inputAutomationModuleConfigurationList "get_1" #[l_index])
            let _ := (<- JR.call this "add_1" #[l_inputAutomationModuleConfiguration])
            l_index := (JR.inc l_index)
            pure ()
        pure ()
    pure this


def jinit_0 (this : JV) (jargs : Array JV) : JM JV := do
    let _ <- JR.superInit "Object" this #[]
    let _ <- jfields this
    let _ := (<- JR.call this "setHashMap_1" #[(<- JR.new "HashMap" #[])])
    pure this

initialize JR.registerClass {
    name := "InputAutomationModuleConfigurations",
    javaName := "org.allbinary.input.automation.module.configuration.InputAutomationModuleConfigurations",
    super := "Object",
    interfaces := #[],
    isInterface := false,
    fields := #[("logUtil", JV.null), ("hashMap", JV.null)],
    statics := #[],
    methods := #[
        ("add_1", #["InputAutomationModuleConfiguration"], false, m_add_1), 
        ("remove_1", #["InputAutomationModuleConfiguration"], false, m_remove_1), 
        ("getHashMap_0", #[], false, m_getHashMap_0), 
        ("setHashMap_1", #["HashMap"], false, m_setHashMap_1), 
        ("jinit_2", #["AbeClientInformationInterface", "File"], false, jinit_2_AbeClientInformationInterface_File), 
        ("jinit_2", #["AbeClientInformationInterface", "Document"], false, jinit_2_AbeClientInformationInterface_Document), 
        ("jinit_1", #["List"], false, jinit_1), 
        ("jinit_0", #[], false, jinit_0)],
    fieldInit := jfields,
    clinit := jclinit }

end jclass_InputAutomationModuleConfigurations


