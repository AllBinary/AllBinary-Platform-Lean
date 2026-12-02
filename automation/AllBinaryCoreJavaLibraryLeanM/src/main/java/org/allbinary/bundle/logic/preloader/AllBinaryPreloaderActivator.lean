-- Generated Code Do Not Modify
-- package org.allbinary.bundle.logic.preloader
import AllBinaryJava
set_option linter.unusedVariables false
set_option maxHeartbeats 0
set_option maxRecDepth 20000


namespace jclass_AllBinaryPreloaderActivator

def jfields (this : JV) : JM JV := do
    JR.setField this "logUtil" (<- JR.callStatic "LogUtil" "getInstance_0" #[])
    JR.setField this "commonStrings" (<- JR.callStatic "CommonStrings" "getInstance_0" #[])
    pure JV.null

def jclinit : JM JV := do
    pure JV.null


def m_getBundleContext_0 (this : JV) (jargs : Array JV) : JM JV := do
    return (<- JR.getStatic "AllBinaryPreloaderActivator" "context")


def m_start_1 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_context : JV := (JR.arg jargs 0)
    try
        let _ := (<- JR.call (<- JR.getField this "logUtil") "putF_3" #[(<- JR.getField (<- JR.getField this "commonStrings") "START"), this, (JV.str "start")])
        JR.setStatic "AllBinaryPreloaderActivator" "context" l_context
        let _ := (<- JR.call this "registerAsService_0" #[])
        pure ()
    catch jex0 =>
        if (<- JR.isInstanceOfAny jex0 #["Exception"]) then
            let mut l_e : JV := jex0
            let _ := (<- JR.call (<- JR.getField this "logUtil") "put_4" #[(<- JR.getField (<- JR.getField this "commonStrings") "EXCEPTION"), this, (JV.str "start"), l_e])
            throw l_e
        else
            throw jex0
    pure JV.null


def m_registerAsService_0 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_properties : JV := (<- JR.call (<- JR.callStatic "StdUtil" "getInstance_0" #[]) "createHashtable_0" #[])
    let mut l_serviceRegistration : JV := (<- JR.call (<- JR.getStatic "AllBinaryPreloaderActivator" "context") "registerService_3" #[(<- JR.getStatic "AllBinaryPreloaderActivator" "CRYPT_REGISTRY_NAME"), (<- JR.new "CryptServiceFactory" #[]), l_properties])
    let mut l_serviceReference : JV := (<- JR.call l_serviceRegistration "getReference_0" #[])
    l_serviceReference := (<- JR.call (<- JR.getStatic "AllBinaryPreloaderActivator" "context") "getServiceReference_1" #[(<- JR.getStatic "AllBinaryPreloaderActivator" "CRYPT_REGISTRY_NAME")])
    if JR.truth (<- JR.eq l_serviceReference JV.null) then
        throw (<- JR.new "Exception" #[(JV.str "No Such Service Reference")])
    pure JV.null


def m_stop_1 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_context : JV := (JR.arg jargs 0)
    let _ := (<- JR.call (<- JR.getField this "logUtil") "putF_3" #[(<- JR.getField (<- JR.getField this "commonStrings") "START"), this, (JV.str "stop")])
    pure JV.null


def jinit_0 (this : JV) (jargs : Array JV) : JM JV := do
    let _ <- JR.superInit "Object" this #[]
    let _ <- jfields this
    pure this

initialize JR.registerClass {
    name := "AllBinaryPreloaderActivator",
    javaName := "org.allbinary.bundle.logic.preloader.AllBinaryPreloaderActivator",
    super := "Object",
    interfaces := #["BundleActivator"],
    isInterface := false,
    fields := #[("logUtil", JV.null), ("commonStrings", JV.null)],
    statics := #[("context", JV.null), ("CRYPT_REGISTRY_NAME", (JV.str "bundle.abcs.logic.system.loader.CryptService"))],
    methods := #[
        ("getBundleContext_0", #[], true, m_getBundleContext_0), 
        ("start_1", #["BundleContext"], false, m_start_1), 
        ("registerAsService_0", #[], false, m_registerAsService_0), 
        ("stop_1", #["BundleContext"], false, m_stop_1), 
        ("jinit_0", #[], false, jinit_0)],
    fieldInit := jfields,
    clinit := jclinit }

end jclass_AllBinaryPreloaderActivator


