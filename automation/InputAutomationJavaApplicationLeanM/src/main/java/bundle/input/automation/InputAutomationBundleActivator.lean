-- Generated Code Do Not Modify
-- package bundle.input.automation
import AllBinaryJava
set_option linter.unusedVariables false
set_option maxHeartbeats 0
set_option maxRecDepth 20000


namespace jclass_InputAutomationBundleActivator

def jfields (this : JV) : JM JV := do
    JR.setField this "logUtil" (<- JR.callStatic "LogUtil" "getInstance_0" #[])
    JR.setField this "commonStrings" (<- JR.callStatic "CommonStrings" "getInstance_0" #[])
    pure JV.null

def jclinit : JM JV := do
    pure JV.null


def m_getBundleContext_0 (this : JV) (jargs : Array JV) : JM JV := do
    return (<- JR.getStatic "InputAutomationBundleActivator" "bundleContext")


def m_start_1 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_bundleContext : JV := (JR.arg jargs 0)
    try
        let _ := (<- JR.call (<- JR.getField this "logUtil") "putF_3" #[(<- JR.getField (<- JR.getField this "commonStrings") "START"), this, (<- JR.getField (<- JR.getField this "commonStrings") "START")])
        JR.setStatic "InputAutomationBundleActivator" "bundleContext" l_bundleContext
        JR.setStatic "InputAutomationBundleActivator" "moduleManagementThread" (<- JR.new "Thread" #[(<- JR.new "InputAutomationNewBundleRunnable" #[this])])
        let _ := (<- JR.call (<- JR.getStatic "InputAutomationBundleActivator" "moduleManagementThread") "start_0" #[])
        let _ := (<- JR.callStatic "InputAutomationJFrame" "create_1" #[this])
        pure ()
    catch jex0 =>
        if (<- JR.isInstanceOfAny jex0 #["Exception"]) then
            let mut l_e : JV := jex0
            let _ := (<- JR.call (<- JR.getField this "logUtil") "put_4" #[(<- JR.getField (<- JR.getField this "commonStrings") "EXCEPTION"), this, (<- JR.getField (<- JR.getField this "commonStrings") "START"), l_e])
            throw l_e
        else
            throw jex0
    pure JV.null


def m_registerAsService_0 (this : JV) (jargs : Array JV) : JM JV := do
    let _ := (<- JR.callStatic "OSGIActivatorUtil" "registerAsService_3" #[(<- JR.callStatic "InputAutomationBundleActivator" "getBundleContext_0" #[]), (<- JR.callStatic "InputAutomationServiceFactory" "getInstance_0" #[]), (<- JR.call (<- JR.classOf "InputAutomationConfigurationModuleChangeListener") "getName_0" #[])])
    let _ := (<- JR.callStatic "OSGIActivatorUtil" "registerAsService_3" #[(<- JR.callStatic "InputAutomationBundleActivator" "getBundleContext_0" #[]), (<- JR.callStatic "InputAutomationServiceFactory" "getInstance_0" #[]), (<- JR.call (<- JR.classOf "InputAutomationRobotChangeListener") "getName_0" #[])])
    pure JV.null


def m_useServices_0 (this : JV) (jargs : Array JV) : JM JV := do
    let _ := (<- JR.call (<- JR.new "InputAutomationRobotServiceConsumer" #[(<- JR.callStatic "InputAutomationBundleActivator" "getBundleContext_0" #[])]) "process_0" #[])
    let _ := (<- JR.call (<- JR.new "InputAutomationModuleServiceConsumer" #[(<- JR.callStatic "InputAutomationBundleActivator" "getBundleContext_0" #[])]) "process_0" #[])
    pure JV.null


def m_stop_1 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_context : JV := (JR.arg jargs 0)
    let _ := (<- JR.call (<- JR.getField this "logUtil") "putF_3" #[(<- JR.getField (<- JR.getField this "commonStrings") "START"), this, (JV.str "stop")])
    if JR.truth (<- JR.ne (<- JR.callStatic "InputAutomationJFrame" "getInstance_0" #[]) JV.null) then
        let _ := (<- JR.callStatic "InputAutomationJFrame" "destroy_0" #[])
        pure ()
    else
        let _ := (<- JR.call (<- JR.getField this "logUtil") "putF_3" #[(JV.str "Nothing to stop"), this, (JV.str "stop")])
        pure ()
    pure JV.null


def jinit_0 (this : JV) (jargs : Array JV) : JM JV := do
    let _ <- JR.superInit "Object" this #[]
    let _ <- jfields this
    pure this

initialize JR.registerClass {
    name := "InputAutomationBundleActivator",
    javaName := "bundle.input.automation.InputAutomationBundleActivator",
    super := "Object",
    interfaces := #["BundleActivator", "InputAutomationBundleActivatorListenerInterface"],
    isInterface := false,
    fields := #[("logUtil", JV.null), ("commonStrings", JV.null)],
    statics := #[("moduleManagementThread", JV.null), ("bundleContext", JV.null)],
    methods := #[
        ("getBundleContext_0", #[], true, m_getBundleContext_0), 
        ("start_1", #["BundleContext"], false, m_start_1), 
        ("registerAsService_0", #[], false, m_registerAsService_0), 
        ("useServices_0", #[], false, m_useServices_0), 
        ("stop_1", #["BundleContext"], false, m_stop_1), 
        ("jinit_0", #[], false, jinit_0)],
    fieldInit := jfields,
    clinit := jclinit }

end jclass_InputAutomationBundleActivator


