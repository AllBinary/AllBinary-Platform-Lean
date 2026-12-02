-- Generated Code Do Not Modify
-- package org.allbinary.osgi.service
import AllBinaryJava
set_option linter.unusedVariables false
set_option maxHeartbeats 0
set_option maxRecDepth 20000


namespace jclass_OSGIServiceUtil

def jfields (this : JV) : JM JV := do
    JR.setField this "logUtil" (<- JR.callStatic "LogUtil" "getInstance_0" #[])
    pure JV.null

def jclinit : JM JV := do
    JR.setStatic "OSGIServiceUtil" "instance" (<- JR.new "OSGIServiceUtil" #[])
    pure JV.null


def m_getInstance_0 (this : JV) (jargs : Array JV) : JM JV := do
    return (<- JR.getStatic "OSGIServiceUtil" "instance")


def m_getServicesObjectVector_2 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_bundleContext : JV := (JR.arg jargs 0)
    let mut l_serviceReferences : JV := (JR.arg jargs 1)
    let mut l_vector : JV := (<- JR.new "BasicArrayListD" #[])
    if JR.truth (<- JR.ne l_serviceReferences JV.null) then
        let mut l_size : JV := (JR.asI (<- JR.alen l_serviceReferences))
        let _ := (<- JR.call (<- JR.getField this "logUtil") "putF_3" #[(<- JR.concat (JV.str "Service References: ") l_size), this, (JV.str "getServicesObjectVector")])
        if true then
            let mut l_index : JV := (JR.asI (JV.int 0))
            repeat
                if !(JR.truth (<- JR.lt l_index l_size)) then break
                let mut l_serviceReference : JV := (<- JR.aget l_serviceReferences l_index)
                if JR.truth (<- JR.ne l_serviceReference JV.null) then
                    let mut l_osgiServiceInterface : JV := (<- JR.call l_bundleContext "getService_1" #[l_serviceReference])
                    if JR.truth (<- JR.eq l_osgiServiceInterface JV.null) then
                        throw (<- JR.new "Exception" #[(JV.str "No Service For Reference")])
                    let _ := (<- JR.call l_vector "add_1" #[l_osgiServiceInterface])
                    pure ()
                l_index := (JR.inc l_index)
                pure ()
            pure ()
        pure ()
    return l_vector


def jinit_0 (this : JV) (jargs : Array JV) : JM JV := do
    let _ <- JR.superInit "Object" this #[]
    let _ <- jfields this
    pure this

initialize JR.registerClass {
    name := "OSGIServiceUtil",
    javaName := "org.allbinary.osgi.service.OSGIServiceUtil",
    super := "Object",
    interfaces := #[],
    isInterface := false,
    fields := #[("logUtil", JV.null)],
    statics := #[("instance", JV.null)],
    methods := #[
        ("getInstance_0", #[], true, m_getInstance_0), 
        ("getServicesObjectVector_2", #["BundleContext", "ServiceReferenceArr"], false, m_getServicesObjectVector_2), 
        ("jinit_0", #[], false, jinit_0)],
    fieldInit := jfields,
    clinit := jclinit }

end jclass_OSGIServiceUtil


