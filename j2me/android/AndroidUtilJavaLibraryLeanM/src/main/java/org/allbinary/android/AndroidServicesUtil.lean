-- Generated Code Do Not Modify
-- package org.allbinary.android
import AllBinaryJava
set_option linter.unusedVariables false
set_option maxHeartbeats 0
set_option maxRecDepth 20000


namespace jclass_AndroidServicesUtil

def jfields (this : JV) : JM JV := do
    JR.setField this "logUtil" (<- JR.callStatic "LogUtil" "getInstance_0" #[])
    JR.setField this "resourceUtil" (<- JR.callStatic "ResourceUtil" "getInstance_0" #[])
    JR.setField this "SERVICE_LIMIT_MAX" (JR.asI (JV.int 1000))
    JR.setField this "IS_SERVICE_RUNNING" (JV.str "isServiceRunning")
    JR.setField this "SERVICE_NOT_FOUND_RUNNING" (JV.str "Service not found Running: ")
    pure JV.null

def jclinit : JM JV := do
    JR.setStatic "AndroidServicesUtil" "instance" (<- JR.new "AndroidServicesUtil" #[])
    pure JV.null


def m_getInstance_0 (this : JV) (jargs : Array JV) : JM JV := do
    return (<- JR.getStatic "AndroidServicesUtil" "instance")


def m_isServiceRunning_1 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_name : JV := (JR.arg jargs 0)
    let mut l_activityManager : JV := (<- JR.call (<- JR.call (<- JR.getField this "resourceUtil") "getContext_0" #[]) "getSystemService_1" #[(<- JR.getStatic "Context" "ACTIVITY_SERVICE")])
    let mut l_runningServicesList : JV := (<- JR.call l_activityManager "getRunningServices_1" #[(<- JR.getField this "SERVICE_LIMIT_MAX")])
    let mut l_runningServiceInfo : JV := JV.null
    let mut l_serviceComponent : JV := JV.null
    let mut l_serviceName : JV := JV.null
    let mut l_size : JV := (JR.asI (<- JR.call l_runningServicesList "size_0" #[]))
    if true then
        let mut l_index : JV := (JR.asI (JV.int 0))
        repeat
            if !(JR.truth (<- JR.lt l_index l_size)) then break
            l_runningServiceInfo := (<- JR.call l_runningServicesList "get_1" #[l_index])
            l_serviceComponent := (<- JR.getField l_runningServiceInfo "service")
            l_serviceName := (<- JR.call l_serviceComponent "toString_0" #[])
            if JR.truth (<- JR.ge (<- JR.call l_serviceName "indexOf_1" #[l_name]) (JV.int 0)) then
                return (JV.bool true)
            l_index := (JR.inc l_index)
            pure ()
        pure ()
    let _ := (<- JR.call (<- JR.getField this "logUtil") "putF_3" #[(<- JR.concat (<- JR.getField this "SERVICE_NOT_FOUND_RUNNING") l_name), this, (<- JR.getField this "IS_SERVICE_RUNNING")])
    return (JV.bool false)


def jinit_0 (this : JV) (jargs : Array JV) : JM JV := do
    let _ <- JR.superInit "Object" this #[]
    let _ <- jfields this
    pure this

initialize JR.registerClass {
    name := "AndroidServicesUtil",
    javaName := "org.allbinary.android.AndroidServicesUtil",
    super := "Object",
    interfaces := #[],
    isInterface := false,
    fields := #[("logUtil", JV.null), ("resourceUtil", JV.null), ("SERVICE_LIMIT_MAX", (JV.int 0)), ("IS_SERVICE_RUNNING", JV.null), ("SERVICE_NOT_FOUND_RUNNING", JV.null)],
    statics := #[("instance", JV.null)],
    methods := #[
        ("getInstance_0", #[], true, m_getInstance_0), 
        ("isServiceRunning_1", #["String"], false, m_isServiceRunning_1), 
        ("jinit_0", #[], false, jinit_0)],
    fieldInit := jfields,
    clinit := jclinit }

end jclass_AndroidServicesUtil


