-- Generated Code Do Not Modify
-- package org.allbinary.logic.system.os.android
import AllBinaryJava
set_option linter.unusedVariables false
set_option maxHeartbeats 0
set_option maxRecDepth 20000


namespace jclass_AndroidSystemProperties

def jfields (this : JV) : JM JV := do
    JR.setField this "commonStrings" (<- JR.callStatic "CommonStrings" "getInstance_0" #[])
    pure JV.null

def jclinit : JM JV := do
    JR.setStatic "AndroidSystemProperties" "SINGLETON" (<- JR.new "AndroidSystemProperties" #[(<- JR.call (<- JR.callStatic "ResourceUtil" "getInstance_0" #[]) "getContext_0" #[])])
    pure JV.null


def m_getInstance_0 (this : JV) (jargs : Array JV) : JM JV := do
    return (<- JR.getStatic "AndroidSystemProperties" "SINGLETON")


def m_getDeviceId_0 (this : JV) (jargs : Array JV) : JM JV := do
    return (<- JR.getField (<- JR.callStatic "StringUtil" "getInstance_0" #[]) "EMPTY_STRING")


def m_getDeviceSoftwareVersion_0 (this : JV) (jargs : Array JV) : JM JV := do
    return (<- JR.getField (<- JR.getField this "commonStrings") "DISABLE")


def m_getLine1Number_0 (this : JV) (jargs : Array JV) : JM JV := do
    return (<- JR.getField (<- JR.getField this "commonStrings") "DISABLE")


def m_getNetworkCountryIso_0 (this : JV) (jargs : Array JV) : JM JV := do
    return (<- JR.getField (<- JR.getField this "commonStrings") "DISABLE")


def m_getNetworkOperator_0 (this : JV) (jargs : Array JV) : JM JV := do
    return (<- JR.getField (<- JR.getField this "commonStrings") "DISABLE")


def m_getNetworkOperatorName_0 (this : JV) (jargs : Array JV) : JM JV := do
    return (<- JR.getField (<- JR.getField this "commonStrings") "DISABLE")


def m_getSimCountryIso_0 (this : JV) (jargs : Array JV) : JM JV := do
    return (<- JR.getField (<- JR.getField this "commonStrings") "DISABLE")


def m_getSimOperator_0 (this : JV) (jargs : Array JV) : JM JV := do
    return (<- JR.getField (<- JR.getField this "commonStrings") "DISABLE")


def m_getSimOperatorName_0 (this : JV) (jargs : Array JV) : JM JV := do
    return (<- JR.getField (<- JR.getField this "commonStrings") "DISABLE")


def m_getSimSerialNumber_0 (this : JV) (jargs : Array JV) : JM JV := do
    return (<- JR.getField (<- JR.getField this "commonStrings") "DISABLE")


def m_getSubscriberId_0 (this : JV) (jargs : Array JV) : JM JV := do
    return (<- JR.getField (<- JR.getField this "commonStrings") "DISABLE")


def m_getVoiceMailAlphaTag_0 (this : JV) (jargs : Array JV) : JM JV := do
    return (<- JR.getField (<- JR.getField this "commonStrings") "DISABLE")


def m_getVoiceMailNumber_0 (this : JV) (jargs : Array JV) : JM JV := do
    return (<- JR.getField (<- JR.getField this "commonStrings") "DISABLE")


def m_getNetworkType_0 (this : JV) (jargs : Array JV) : JM JV := do
    return (JR.asI (JV.int (-1)))


def m_getPhoneType_0 (this : JV) (jargs : Array JV) : JM JV := do
    return (JR.asI (JV.int (-1)))


def m_getBoard_0 (this : JV) (jargs : Array JV) : JM JV := do
    return (<- JR.getStatic "Build" "BOARD")


def m_getBrand_0 (this : JV) (jargs : Array JV) : JM JV := do
    return (<- JR.getStatic "Build" "BRAND")


def m_getDevice_0 (this : JV) (jargs : Array JV) : JM JV := do
    return (<- JR.getStatic "Build" "DEVICE")


def m_getFingerprint_0 (this : JV) (jargs : Array JV) : JM JV := do
    return (<- JR.getStatic "Build" "FINGERPRINT")


def m_getHost_0 (this : JV) (jargs : Array JV) : JM JV := do
    return (<- JR.getStatic "Build" "HOST")


def m_getId_0 (this : JV) (jargs : Array JV) : JM JV := do
    return (<- JR.getStatic "Build" "ID")


def m_getModel_0 (this : JV) (jargs : Array JV) : JM JV := do
    return (<- JR.getStatic "Build" "MODEL")


def m_getProduct_0 (this : JV) (jargs : Array JV) : JM JV := do
    return (<- JR.getStatic "Build" "PRODUCT")


def m_getTags_0 (this : JV) (jargs : Array JV) : JM JV := do
    return (<- JR.getStatic "Build" "TAGS")


def m_getTime_0 (this : JV) (jargs : Array JV) : JM JV := do
    return (JR.asJ (<- JR.getStatic "Build" "TIME"))


def m_getType_0 (this : JV) (jargs : Array JV) : JM JV := do
    return (<- JR.getStatic "Build" "TYPE")


def m_getUser_0 (this : JV) (jargs : Array JV) : JM JV := do
    return (<- JR.getStatic "Build" "USER")


def jinit_1 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_context : JV := (JR.arg jargs 0)
    let _ <- JR.superInit "Object" this #[]
    let _ <- jfields this
    pure this

initialize JR.registerClass {
    name := "AndroidSystemProperties",
    javaName := "org.allbinary.logic.system.os.android.AndroidSystemProperties",
    super := "Object",
    interfaces := #[],
    isInterface := false,
    fields := #[("commonStrings", JV.null)],
    statics := #[("SINGLETON", JV.null)],
    methods := #[
        ("getInstance_0", #[], true, m_getInstance_0), 
        ("getDeviceId_0", #[], false, m_getDeviceId_0), 
        ("getDeviceSoftwareVersion_0", #[], false, m_getDeviceSoftwareVersion_0), 
        ("getLine1Number_0", #[], false, m_getLine1Number_0), 
        ("getNetworkCountryIso_0", #[], false, m_getNetworkCountryIso_0), 
        ("getNetworkOperator_0", #[], false, m_getNetworkOperator_0), 
        ("getNetworkOperatorName_0", #[], false, m_getNetworkOperatorName_0), 
        ("getSimCountryIso_0", #[], false, m_getSimCountryIso_0), 
        ("getSimOperator_0", #[], false, m_getSimOperator_0), 
        ("getSimOperatorName_0", #[], false, m_getSimOperatorName_0), 
        ("getSimSerialNumber_0", #[], false, m_getSimSerialNumber_0), 
        ("getSubscriberId_0", #[], false, m_getSubscriberId_0), 
        ("getVoiceMailAlphaTag_0", #[], false, m_getVoiceMailAlphaTag_0), 
        ("getVoiceMailNumber_0", #[], false, m_getVoiceMailNumber_0), 
        ("getNetworkType_0", #[], false, m_getNetworkType_0), 
        ("getPhoneType_0", #[], false, m_getPhoneType_0), 
        ("getBoard_0", #[], false, m_getBoard_0), 
        ("getBrand_0", #[], false, m_getBrand_0), 
        ("getDevice_0", #[], false, m_getDevice_0), 
        ("getFingerprint_0", #[], false, m_getFingerprint_0), 
        ("getHost_0", #[], false, m_getHost_0), 
        ("getId_0", #[], false, m_getId_0), 
        ("getModel_0", #[], false, m_getModel_0), 
        ("getProduct_0", #[], false, m_getProduct_0), 
        ("getTags_0", #[], false, m_getTags_0), 
        ("getTime_0", #[], false, m_getTime_0), 
        ("getType_0", #[], false, m_getType_0), 
        ("getUser_0", #[], false, m_getUser_0), 
        ("jinit_1", #["Context"], false, jinit_1)],
    fieldInit := jfields,
    clinit := jclinit }

end jclass_AndroidSystemProperties


