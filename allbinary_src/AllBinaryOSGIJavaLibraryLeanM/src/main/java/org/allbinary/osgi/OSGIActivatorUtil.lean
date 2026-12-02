-- Generated Code Do Not Modify
-- package org.allbinary.osgi
import AllBinaryJava
set_option linter.unusedVariables false
set_option maxHeartbeats 0
set_option maxRecDepth 20000


namespace jclass_OSGIActivatorUtil

def jfields (this : JV) : JM JV := do
    pure JV.null

def jclinit : JM JV := do
    pure JV.null


def m_registerAsService_3 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_bundleContext : JV := (JR.arg jargs 0)
    let mut l_anyType : JV := (JR.arg jargs 1)
    let mut l_serviceName : JV := (JR.arg jargs 2)
    let _ := (<- JR.callStatic "OSGIActivatorUtil" "registerAsService_4" #[l_bundleContext, l_anyType, l_serviceName, (<- JR.call (<- JR.callStatic "StdUtil" "getInstance_0" #[]) "createHashtable_0" #[])])
    pure JV.null


def m_registerAsService_4 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_bundleContext : JV := (JR.arg jargs 0)
    let mut l_anyType : JV := (JR.arg jargs 1)
    let mut l_serviceName : JV := (JR.arg jargs 2)
    let mut l_properties : JV := (JR.arg jargs 3)
    let mut l_serviceRegistration : JV := (<- JR.call l_bundleContext "registerService_3" #[l_serviceName, l_anyType, l_properties])
    let mut l_serviceReference : JV := (<- JR.call l_serviceRegistration "getReference_0" #[])
    l_serviceReference := (<- JR.call l_bundleContext "getServiceReference_1" #[l_serviceName])
    if JR.truth (<- JR.eq l_serviceReference (<- JR.getField (<- JR.callStatic "NullServiceReferenceFactory" "getInstance_0" #[]) "NULL_SERVICE_REFERENCE")) then
        throw (<- JR.new "Exception" #[(JV.str "No Such Service Reference")])
    pure JV.null


def jinit_0 (this : JV) (jargs : Array JV) : JM JV := do
    let _ <- JR.superInit "Object" this #[]
    let _ <- jfields this
    pure this

initialize JR.registerClass {
    name := "OSGIActivatorUtil",
    javaName := "org.allbinary.osgi.OSGIActivatorUtil",
    super := "Object",
    interfaces := #[],
    isInterface := false,
    fields := #[],
    statics := #[],
    methods := #[
        ("registerAsService_3", #["BundleContext", "Any", "String"], true, m_registerAsService_3), 
        ("registerAsService_4", #["BundleContext", "Any", "String", "ABHashtable"], true, m_registerAsService_4), 
        ("jinit_0", #[], false, jinit_0)],
    fieldInit := jfields,
    clinit := jclinit }

end jclass_OSGIActivatorUtil


