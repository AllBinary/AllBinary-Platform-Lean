-- Generated Code Do Not Modify
-- package org.allbinary.osgi.service
import AllBinaryJava
set_option linter.unusedVariables false
set_option maxHeartbeats 0
set_option maxRecDepth 20000


namespace jclass_InputAutomationServiceConsumer

def jfields (this : JV) : JM JV := do
    JR.setField this "logUtil" (<- JR.callStatic "LogUtil" "getInstance_0" #[])
    JR.setField this "commonStrings" (<- JR.callStatic "CommonStrings" "getInstance_0" #[])
    JR.setField this "osgiServiceUtil" (<- JR.callStatic "OSGIServiceUtil" "getInstance_0" #[])
    pure JV.null

def jclinit : JM JV := do
    pure JV.null


def m_process_0 (this : JV) (jargs : Array JV) : JM JV := do
    let _ := (<- JR.call (<- JR.getField this "logUtil") "putF_3" #[(<- JR.getField (<- JR.getField this "commonStrings") "START"), this, (<- JR.getField (<- JR.getField this "commonStrings") "PROCESS")])
    let mut l_vector : JV := (<- JR.call (<- JR.getField this "osgiServiceUtil") "getServicesObjectVector_2" #[(<- JR.call this "getBundleContext_0" #[]), (<- JR.call this "getServiceReferences_0" #[])])
    let _ := (<- JR.call (<- JR.getField this "logUtil") "putF_3" #[(<- JR.concat (<- JR.concat (JV.str "Processing ") (<- JR.call l_vector "size_0" #[])) (JV.str " Services")), this, (<- JR.getField (<- JR.getField this "commonStrings") "PROCESS")])
    let mut l_size : JV := (JR.asI (<- JR.call l_vector "size_0" #[]))
    let mut l_osgiServiceInterface : JV := JV.null
    if true then
        let mut l_index : JV := (JR.asI (JV.int 0))
        repeat
            if !(JR.truth (<- JR.lt l_index l_size)) then break
            l_osgiServiceInterface := (<- JR.call l_vector "get_1" #[l_index])
            if JR.truth (JR.not (<- JR.call (<- JR.call this "getOsgiServiceVisitorInterface_0" #[]) "visit_1" #[l_osgiServiceInterface])) then
                throw (<- JR.new "Exception" #[(<- JR.concat (JV.str "Unable to process service: ") l_osgiServiceInterface)])
            l_index := (JR.inc l_index)
            pure ()
        pure ()
    pure JV.null


def m_getServiceReferences_0 (this : JV) (jargs : Array JV) : JM JV := do
    return (<- JR.call (<- JR.call this "getBundleContext_0" #[]) "getServiceReferences_2" #[(<- JR.call this "getRegistryName_0" #[]), JV.null])


def m_getBundleContext_0 (this : JV) (jargs : Array JV) : JM JV := do
    return (<- JR.getField this "bundleContext")


def m_setBundleContext_1 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_aBundleContext : JV := (JR.arg jargs 0)
    JR.setField this "bundleContext" l_aBundleContext
    pure JV.null


def m_getRegistryName_0 (this : JV) (jargs : Array JV) : JM JV := do
    return (<- JR.getField this "registryName")


def m_setRegistryName_1 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_registryName : JV := (JR.arg jargs 0)
    JR.setField this "registryName" l_registryName
    pure JV.null


def m_getOsgiServiceVisitorInterface_0 (this : JV) (jargs : Array JV) : JM JV := do
    return (<- JR.getField this "osgiServiceVisitorInterface")


def m_setOsgiServiceVisitorInterface_1 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_osgiServiceVisitorInterface : JV := (JR.arg jargs 0)
    JR.setField this "osgiServiceVisitorInterface" l_osgiServiceVisitorInterface
    pure JV.null


def jinit_3 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_registryName : JV := (JR.arg jargs 0)
    let mut l_bundleContext : JV := (JR.arg jargs 1)
    let mut l_osgiServiceVisitorInterface : JV := (JR.arg jargs 2)
    let _ <- JR.superInit "Object" this #[]
    let _ <- jfields this
    let _ := (<- JR.call this "setRegistryName_1" #[l_registryName])
    let _ := (<- JR.call this "setBundleContext_1" #[l_bundleContext])
    let _ := (<- JR.call this "setOsgiServiceVisitorInterface_1" #[l_osgiServiceVisitorInterface])
    pure this

initialize JR.registerClass {
    name := "InputAutomationServiceConsumer",
    javaName := "org.allbinary.osgi.service.InputAutomationServiceConsumer",
    super := "Object",
    interfaces := #[],
    isInterface := false,
    fields := #[("logUtil", JV.null), ("commonStrings", JV.null), ("osgiServiceUtil", JV.null), ("registryName", JV.null), ("bundleContext", JV.null), ("osgiServiceVisitorInterface", JV.null)],
    statics := #[],
    methods := #[
        ("process_0", #[], false, m_process_0), 
        ("getServiceReferences_0", #[], false, m_getServiceReferences_0), 
        ("getBundleContext_0", #[], false, m_getBundleContext_0), 
        ("setBundleContext_1", #["BundleContext"], false, m_setBundleContext_1), 
        ("getRegistryName_0", #[], false, m_getRegistryName_0), 
        ("setRegistryName_1", #["String"], false, m_setRegistryName_1), 
        ("getOsgiServiceVisitorInterface_0", #[], false, m_getOsgiServiceVisitorInterface_0), 
        ("setOsgiServiceVisitorInterface_1", #["OSGIServiceVisitorInterface"], false, m_setOsgiServiceVisitorInterface_1), 
        ("jinit_3", #["String", "BundleContext", "OSGIServiceVisitorInterface"], false, jinit_3)],
    fieldInit := jfields,
    clinit := jclinit }

end jclass_InputAutomationServiceConsumer


