-- Generated Code Do Not Modify
-- package org.allbinary.input.automation.module.osgi
import AllBinaryJava
set_option linter.unusedVariables false
set_option maxHeartbeats 0
set_option maxRecDepth 20000


namespace jclass_InputAutomationModuleBundleActivator

def jfields (this : JV) : JM JV := do
    JR.setField this "logUtil" (<- JR.callStatic "LogUtil" "getInstance_0" #[])
    JR.setField this "commonStrings" (<- JR.callStatic "CommonStrings" "getInstance_0" #[])
    pure JV.null

def jclinit : JM JV := do
    pure JV.null


def m_init_0 (this : JV) (jargs : Array JV) : JM JV := do
    throw (<- JR.new "RuntimeException" #[])


def m_getInputAutomationConfigurationModuleChangeListener_1 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_context : JV := (JR.arg jargs 0)
    let mut l_serviceReference : JV := (<- JR.call l_context "getServiceReference_1" #[(<- JR.call (<- JR.classOf "InputAutomationConfigurationModuleChangeListener") "getName_0" #[])])
    if JR.truth (<- JR.ne l_serviceReference JV.null) then
        let mut l_inputAutomationConfigurationModuleChangeListener : JV := (<- JR.call l_context "getService_1" #[l_serviceReference])
        if JR.truth (<- JR.eq l_inputAutomationConfigurationModuleChangeListener JV.null) then
            throw (<- JR.new "Exception" #[(JV.str "No Service For ServiceReference")])
        return l_inputAutomationConfigurationModuleChangeListener
    else
        let _ := (<- JR.call (<- JR.getField this "logUtil") "putF_3" #[(<- JR.concat (JV.str "No ServiceReference: ") (<- JR.call (<- JR.classOf "InputAutomationConfigurationModuleChangeListener") "getName_0" #[])), this, (JV.str "addModules")])
        return JV.null
    pure JV.null


def m_addModules_1 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_context : JV := (JR.arg jargs 0)
    try
        let _ := (<- JR.call (<- JR.getField this "logUtil") "putF_3" #[(<- JR.getField (<- JR.getField this "commonStrings") "START"), this, (JV.str "addModules")])
        let mut l_inputAutomationConfigurationModuleChangeListener : JV := (<- JR.call this "getInputAutomationConfigurationModuleChangeListener_1" #[l_context])
        if JR.truth (<- JR.ne l_inputAutomationConfigurationModuleChangeListener JV.null) then
            if true then
                let mut l_index : JV := (JR.asI (JV.int 0))
                repeat
                    if !(JR.truth (<- JR.lt l_index (<- JR.alen (<- JR.call this "getInputAutomationModuleInterface_0" #[])))) then break
                    let mut l_inputAutomationConfigurationModuleChangeEvent : JV := (<- JR.callStatic "InputAutomationConfigurationUtil" "getChangeEvent_1" #[(<- JR.aget (<- JR.call this "getInputAutomationModuleInterface_0" #[]) l_index)])
                    let _ := (<- JR.call l_inputAutomationConfigurationModuleChangeListener "onAdd_1" #[l_inputAutomationConfigurationModuleChangeEvent])
                    l_index := (JR.inc l_index)
                    pure ()
                pure ()
            pure ()
        pure ()
    catch jex0 =>
        if (<- JR.isInstanceOfAny jex0 #["Exception"]) then
            let mut l_e : JV := jex0
            let _ := (<- JR.call (<- JR.getField this "logUtil") "putF_3" #[(<- JR.getField (<- JR.getField this "commonStrings") "EXCEPTION"), this, (JV.str "addModules")])
            pure ()
        else
            throw jex0
    pure JV.null


def m_registerAsService_1 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_bundleContext : JV := (JR.arg jargs 0)
    let _ := (<- JR.callStatic "OSGIActivatorUtil" "registerAsService_3" #[l_bundleContext, (<- JR.call this "getServiceFactory_0" #[]), (<- JR.call (<- JR.classOf "InputAutomationModuleServiceInterface") "getName_0" #[])])
    pure JV.null


def m_removeModules_1 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_context : JV := (JR.arg jargs 0)
    try
        let _ := (<- JR.call (<- JR.getField this "logUtil") "putF_3" #[(<- JR.getField (<- JR.getField this "commonStrings") "START"), this, (JV.str "removeModules")])
        let mut l_inputAutomationConfigurationModuleChangeListener : JV := (<- JR.call this "getInputAutomationConfigurationModuleChangeListener_1" #[l_context])
        if JR.truth (<- JR.ne l_inputAutomationConfigurationModuleChangeListener JV.null) then
            if true then
                let mut l_index : JV := (JR.asI (JV.int 0))
                repeat
                    if !(JR.truth (<- JR.lt l_index (<- JR.alen (<- JR.call this "getInputAutomationModuleInterface_0" #[])))) then break
                    let mut l_inputAutomationConfigurationModuleChangeEvent : JV := (<- JR.callStatic "InputAutomationConfigurationUtil" "getChangeEvent_1" #[(<- JR.aget (<- JR.call this "getInputAutomationModuleInterface_0" #[]) l_index)])
                    let _ := (<- JR.call l_inputAutomationConfigurationModuleChangeListener "onRemove_1" #[l_inputAutomationConfigurationModuleChangeEvent])
                    l_index := (JR.inc l_index)
                    pure ()
                pure ()
            pure ()
        pure ()
    catch jex1 =>
        if (<- JR.isInstanceOfAny jex1 #["Exception"]) then
            let mut l_e : JV := jex1
            let _ := (<- JR.call (<- JR.getField this "logUtil") "putF_3" #[(<- JR.getField (<- JR.getField this "commonStrings") "EXCEPTION"), this, (JV.str "removeModules")])
            pure ()
        else
            throw jex1
    pure JV.null


def m_start_1 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_context : JV := (JR.arg jargs 0)
    let _ := (<- JR.call (<- JR.getField this "logUtil") "putF_3" #[(<- JR.getField (<- JR.getField this "commonStrings") "START"), this, (<- JR.getField (<- JR.getField this "commonStrings") "START")])
    let _ := (<- JR.call this "addModules_1" #[l_context])
    let _ := (<- JR.call this "registerAsService_1" #[l_context])
    pure JV.null


def m_stop_1 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_context : JV := (JR.arg jargs 0)
    let _ := (<- JR.call (<- JR.getField this "logUtil") "putF_3" #[(<- JR.getField (<- JR.getField this "commonStrings") "START"), this, (JV.str "stop")])
    let _ := (<- JR.call this "removeModules_1" #[l_context])
    pure JV.null


def m_getInputAutomationModuleInterface_0 (this : JV) (jargs : Array JV) : JM JV := do
    return (<- JR.getField this "inputAutomationModuleInterface")


def m_setInputAutomationModuleInterface_1 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_inputAutomationModuleInterface : JV := (JR.arg jargs 0)
    JR.setField this "inputAutomationModuleInterface" l_inputAutomationModuleInterface
    pure JV.null


def m_getServiceFactory_0 (this : JV) (jargs : Array JV) : JM JV := do
    return (<- JR.getField this "serviceFactory")


def m_setServiceFactory_1 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_serviceObject : JV := (JR.arg jargs 0)
    JR.setField this "serviceFactory" l_serviceObject
    pure JV.null


def jinit_0 (this : JV) (jargs : Array JV) : JM JV := do
    let _ <- JR.superInit "Object" this #[]
    let _ <- jfields this
    let _ := (<- JR.call this "init_0" #[])
    pure this

initialize JR.registerClass {
    name := "InputAutomationModuleBundleActivator",
    javaName := "org.allbinary.input.automation.module.osgi.InputAutomationModuleBundleActivator",
    super := "Object",
    interfaces := #["BundleActivator"],
    isInterface := false,
    fields := #[("logUtil", JV.null), ("commonStrings", JV.null), ("inputAutomationModuleInterface", JV.null), ("serviceFactory", JV.null)],
    statics := #[],
    methods := #[
        ("init_0", #[], false, m_init_0), 
        ("getInputAutomationConfigurationModuleChangeListener_1", #["BundleContext"], false, m_getInputAutomationConfigurationModuleChangeListener_1), 
        ("addModules_1", #["BundleContext"], false, m_addModules_1), 
        ("registerAsService_1", #["BundleContext"], false, m_registerAsService_1), 
        ("removeModules_1", #["BundleContext"], false, m_removeModules_1), 
        ("start_1", #["BundleContext"], false, m_start_1), 
        ("stop_1", #["BundleContext"], false, m_stop_1), 
        ("getInputAutomationModuleInterface_0", #[], false, m_getInputAutomationModuleInterface_0), 
        ("setInputAutomationModuleInterface_1", #["InputAutomationModuleFactoryInterfaceArr"], false, m_setInputAutomationModuleInterface_1), 
        ("getServiceFactory_0", #[], false, m_getServiceFactory_0), 
        ("setServiceFactory_1", #["ServiceFactory"], false, m_setServiceFactory_1), 
        ("jinit_0", #[], false, jinit_0)],
    fieldInit := jfields,
    clinit := jclinit }

end jclass_InputAutomationModuleBundleActivator


