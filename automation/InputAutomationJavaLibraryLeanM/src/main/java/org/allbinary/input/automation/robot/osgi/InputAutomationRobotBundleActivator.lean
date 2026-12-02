-- Generated Code Do Not Modify
-- package org.allbinary.input.automation.robot.osgi
import AllBinaryJava
set_option linter.unusedVariables false
set_option maxHeartbeats 0
set_option maxRecDepth 20000


namespace jclass_InputAutomationRobotBundleActivator

def jfields (this : JV) : JM JV := do
    JR.setField this "logUtil" (<- JR.callStatic "LogUtil" "getInstance_0" #[])
    JR.setField this "commonStrings" (<- JR.callStatic "CommonStrings" "getInstance_0" #[])
    pure JV.null

def jclinit : JM JV := do
    pure JV.null


def m_init_0 (this : JV) (jargs : Array JV) : JM JV := do
    throw (<- JR.new "RuntimeException" #[])


def m_registerAsService_1 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_bundleContext : JV := (JR.arg jargs 0)
    let _ := (<- JR.callStatic "OSGIActivatorUtil" "registerAsService_3" #[l_bundleContext, (<- JR.call this "getServiceFactory_0" #[]), (<- JR.call (<- JR.classOf "InputAutomationRobotServiceInterface") "getName_0" #[])])
    pure JV.null


def m_getInputAutomationRobotChangeListener_1 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_context : JV := (JR.arg jargs 0)
    let mut l_serviceReference : JV := (<- JR.call l_context "getServiceReference_1" #[(<- JR.call (<- JR.classOf "InputAutomationRobotChangeListener") "getName_0" #[])])
    if JR.truth (<- JR.ne l_serviceReference JV.null) then
        let mut l_inputAutomationRobotChangeListener : JV := (<- JR.call l_context "getService_1" #[l_serviceReference])
        if JR.truth (<- JR.eq l_inputAutomationRobotChangeListener JV.null) then
            throw (<- JR.new "Exception" #[(JV.str "No Service For ServiceReference")])
        return l_inputAutomationRobotChangeListener
    else
        let _ := (<- JR.call (<- JR.getField this "logUtil") "putF_3" #[(<- JR.concat (JV.str "No ServiceReference: ") (<- JR.call (<- JR.classOf "InputAutomationRobotChangeListener") "getName_0" #[])), this, (JV.str "getInputAutomationRobotChangeListener")])
        return JV.null
    pure JV.null


def m_addRobots_1 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_context : JV := (JR.arg jargs 0)
    try
        let _ := (<- JR.call (<- JR.getField this "logUtil") "putF_3" #[(<- JR.getField (<- JR.getField this "commonStrings") "START"), this, (JV.str "addRobots")])
        let mut l_inputAutomationRobotChangeListener : JV := (<- JR.call this "getInputAutomationRobotChangeListener_1" #[l_context])
        if JR.truth (<- JR.ne l_inputAutomationRobotChangeListener JV.null) then
            if true then
                let mut l_index : JV := (JR.asI (JV.int 0))
                repeat
                    if !(JR.truth (<- JR.lt l_index (<- JR.alen (<- JR.call this "getInputRobotInterface_0" #[])))) then break
                    let mut l_inputAutomationRobotChangeEvent : JV := (<- JR.callStatic "InputAutomationRobotUtil" "getChangeEvent_1" #[(<- JR.aget (<- JR.call this "getInputRobotInterface_0" #[]) l_index)])
                    let _ := (<- JR.call l_inputAutomationRobotChangeListener "onAdd_1" #[l_inputAutomationRobotChangeEvent])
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


def m_removeRobots_1 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_context : JV := (JR.arg jargs 0)
    try
        let _ := (<- JR.call (<- JR.getField this "logUtil") "putF_3" #[(<- JR.getField (<- JR.getField this "commonStrings") "START"), this, (JV.str "removeRobots")])
        let mut l_inputAutomationRobotChangeListener : JV := (<- JR.call this "getInputAutomationRobotChangeListener_1" #[l_context])
        if JR.truth (<- JR.ne l_inputAutomationRobotChangeListener JV.null) then
            if true then
                let mut l_index : JV := (JR.asI (JV.int 0))
                repeat
                    if !(JR.truth (<- JR.lt l_index (<- JR.alen (<- JR.call this "getInputRobotInterface_0" #[])))) then break
                    let mut l_inputAutomationRobotChangeEvent : JV := (<- JR.callStatic "InputAutomationRobotUtil" "getChangeEvent_1" #[(<- JR.aget (<- JR.call this "getInputRobotInterface_0" #[]) l_index)])
                    let _ := (<- JR.call l_inputAutomationRobotChangeListener "onRemove_1" #[l_inputAutomationRobotChangeEvent])
                    l_index := (JR.inc l_index)
                    pure ()
                pure ()
            pure ()
        pure ()
    catch jex1 =>
        if (<- JR.isInstanceOfAny jex1 #["Exception"]) then
            let mut l_e : JV := jex1
            let _ := (<- JR.call (<- JR.getField this "logUtil") "putF_3" #[(<- JR.getField (<- JR.getField this "commonStrings") "EXCEPTION"), this, (JV.str "removeRobots")])
            pure ()
        else
            throw jex1
    pure JV.null


def m_start_1 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_context : JV := (JR.arg jargs 0)
    let _ := (<- JR.call (<- JR.getField this "logUtil") "putF_3" #[(<- JR.getField (<- JR.getField this "commonStrings") "START"), this, (<- JR.getField (<- JR.getField this "commonStrings") "START")])
    let _ := (<- JR.call this "addRobots_1" #[l_context])
    let _ := (<- JR.call this "registerAsService_1" #[l_context])
    pure JV.null


def m_stop_1 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_context : JV := (JR.arg jargs 0)
    let _ := (<- JR.call (<- JR.getField this "logUtil") "putF_3" #[(JV.str "Stop"), this, (<- JR.getField (<- JR.getField this "commonStrings") "START")])
    let _ := (<- JR.call this "removeRobots_1" #[l_context])
    pure JV.null


def m_getServiceFactory_0 (this : JV) (jargs : Array JV) : JM JV := do
    return (<- JR.getField this "serviceFactory")


def m_setServiceFactory_1 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_serviceObject : JV := (JR.arg jargs 0)
    JR.setField this "serviceFactory" l_serviceObject
    pure JV.null


def m_getInputRobotInterface_0 (this : JV) (jargs : Array JV) : JM JV := do
    return (<- JR.getField this "inputRobotInterface")


def m_setInputRobotInterface_1 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_inputRobotInterface : JV := (JR.arg jargs 0)
    JR.setField this "inputRobotInterface" l_inputRobotInterface
    pure JV.null


def jinit_0 (this : JV) (jargs : Array JV) : JM JV := do
    let _ <- JR.superInit "Object" this #[]
    let _ <- jfields this
    let _ := (<- JR.call this "init_0" #[])
    pure this

initialize JR.registerClass {
    name := "InputAutomationRobotBundleActivator",
    javaName := "org.allbinary.input.automation.robot.osgi.InputAutomationRobotBundleActivator",
    super := "Object",
    interfaces := #["BundleActivator"],
    isInterface := false,
    fields := #[("logUtil", JV.null), ("commonStrings", JV.null), ("inputRobotInterface", JV.null), ("serviceFactory", JV.null)],
    statics := #[],
    methods := #[
        ("init_0", #[], false, m_init_0), 
        ("registerAsService_1", #["BundleContext"], false, m_registerAsService_1), 
        ("getInputAutomationRobotChangeListener_1", #["BundleContext"], false, m_getInputAutomationRobotChangeListener_1), 
        ("addRobots_1", #["BundleContext"], false, m_addRobots_1), 
        ("removeRobots_1", #["BundleContext"], false, m_removeRobots_1), 
        ("start_1", #["BundleContext"], false, m_start_1), 
        ("stop_1", #["BundleContext"], false, m_stop_1), 
        ("getServiceFactory_0", #[], false, m_getServiceFactory_0), 
        ("setServiceFactory_1", #["ServiceFactory"], false, m_setServiceFactory_1), 
        ("getInputRobotInterface_0", #[], false, m_getInputRobotInterface_0), 
        ("setInputRobotInterface_1", #["InputRobotInterfaceArr"], false, m_setInputRobotInterface_1), 
        ("jinit_0", #[], false, jinit_0)],
    fieldInit := jfields,
    clinit := jclinit }

end jclass_InputAutomationRobotBundleActivator


