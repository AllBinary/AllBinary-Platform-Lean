-- Generated Code Do Not Modify
-- package org.allbinary.input.automation.module
import AllBinaryJava
set_option linter.unusedVariables false
set_option maxHeartbeats 0
set_option maxRecDepth 20000


namespace jclass_InputAutomationModuleFactoryFactory

def jfields (this : JV) : JM JV := do
    JR.setField this "logUtil" (<- JR.callStatic "LogUtil" "getInstance_0" #[])
    pure JV.null

def jclinit : JM JV := do
    pure JV.null


def m_add_1 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_inputAutomationModuleConfiguration : JV := (JR.arg jargs 0)
    let mut l_inputAutomationModuleInterface : JV := (<- JR.call l_inputAutomationModuleConfiguration "getInputAutomationModuleInterface_0" #[])
    let _ := (<- JR.call (<- JR.getField this "hashMap") "put_2" #[(<- JR.call l_inputAutomationModuleConfiguration "getName_0" #[]), l_inputAutomationModuleInterface])
    let _ := (<- JR.call (<- JR.getField this "defaultListModelHelper") "add_1" #[(<- JR.call l_inputAutomationModuleConfiguration "getName_0" #[])])
    let mut l_helpSet : JV := (<- JR.call l_inputAutomationModuleInterface "getHelpSet_0" #[])
    if JR.truth (JR.not (<- JR.callStatic "JavaHelpSetNotifier" "isNotified_1" #[l_helpSet])) then
        let mut l_helpSetEvent : JV := (<- JR.new "HelpSetEvent" #[this, l_helpSet, (<- JR.getStatic "HelpSetEvent" "HELPSET_ADDED")])
        let _ := (<- JR.call (<- JR.getField this "helpSetListenerInterface") "helpSetAdded_1" #[l_helpSetEvent])
        pure ()
    pure JV.null


def m_getListModel_0 (this : JV) (jargs : Array JV) : JM JV := do
    return (<- JR.call (<- JR.getField this "defaultListModelHelper") "getListModel_0" #[])


def m_getInstance_1 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_moduleName : JV := (JR.arg jargs 0)
    let mut l_commonStrings : JV := (<- JR.callStatic "CommonStrings" "getInstance_0" #[])
    let _ := (<- JR.call (<- JR.getField this "logUtil") "putF_3" #[(<- JR.concat (JV.str "Getting Module: ") l_moduleName), this, (<- JR.getField l_commonStrings "GET_INSTANCE")])
    let mut l_inputAutomationModuleFactoryInterface : JV := (<- JR.call (<- JR.getField this "hashMap") "get_1" #[l_moduleName])
    if JR.truth (<- JR.eq l_inputAutomationModuleFactoryInterface JV.null) then
        let _ := (<- JR.call (<- JR.getField this "logUtil") "putF_3" #[(<- JR.concat (<- JR.concat (JV.str "Module: ") l_moduleName) (JV.str " was null")), this, (<- JR.getField l_commonStrings "GET_INSTANCE")])
        pure ()
    return l_inputAutomationModuleFactoryInterface


def jinit_2 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_inputAutomationModuleConfigurations : JV := (JR.arg jargs 0)
    let mut l_helpSetListenerInterface : JV := (JR.arg jargs 1)
    let _ <- JR.superInit "Object" this #[]
    let _ <- jfields this
    JR.setField this "helpSetListenerInterface" l_helpSetListenerInterface
    JR.setField this "defaultListModelHelper" (<- JR.new "DefaultListModelHelper" #[])
    JR.setField this "hashMap" (<- JR.call (<- JR.callStatic "StdUtil" "getInstance_0" #[]) "createHashMap_0" #[])
    let mut l_collection : JV := (<- JR.call (<- JR.call l_inputAutomationModuleConfigurations "getHashMap_0" #[]) "values_0" #[])
    let mut l_iterator : JV := (<- JR.call l_collection "iterator_0" #[])
    let mut l_inputAutomationModuleConfiguration : JV := JV.null
    repeat
        if !(JR.truth (<- JR.call l_iterator "hasNext_0" #[])) then break
        l_inputAutomationModuleConfiguration := (<- JR.call l_iterator "next_0" #[])
        let _ := (<- JR.call this "add_1" #[l_inputAutomationModuleConfiguration])
        pure ()
    let _ := (<- JR.call (<- JR.getField this "defaultListModelHelper") "initDefaultModelList_0" #[])
    let _ := (<- JR.call (<- JR.getField this "logUtil") "putF_3" #[(<- JR.concat (<- JR.concat (<- JR.concat (<- JR.concat (JV.str "Loaded ") (<- JR.call (<- JR.getField this "hashMap") "size_0" #[])) (JV.str "/")) (<- JR.call (<- JR.call (<- JR.getField this "defaultListModelHelper") "getListModel_0" #[]) "getSize_0" #[])) (JV.str " Input Automation Modules")), this, (JV.str "Contructor")])
    pure this

initialize JR.registerClass {
    name := "InputAutomationModuleFactoryFactory",
    javaName := "org.allbinary.input.automation.module.InputAutomationModuleFactoryFactory",
    super := "Object",
    interfaces := #[],
    isInterface := false,
    fields := #[("logUtil", JV.null), ("hashMap", JV.null), ("defaultListModelHelper", JV.null), ("helpSetListenerInterface", JV.null)],
    statics := #[],
    methods := #[
        ("add_1", #["InputAutomationModuleConfiguration"], false, m_add_1), 
        ("getListModel_0", #[], false, m_getListModel_0), 
        ("getInstance_1", #["String"], false, m_getInstance_1), 
        ("jinit_2", #["InputAutomationModuleConfigurations", "HelpSetListener"], false, jinit_2)],
    fieldInit := jfields,
    clinit := jclinit }

end jclass_InputAutomationModuleFactoryFactory


