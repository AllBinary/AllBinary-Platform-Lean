-- Generated Code Do Not Modify
-- package org.allbinary.logic.system.os.android
import AllBinaryJava
set_option linter.unusedVariables false
set_option maxHeartbeats 0
set_option maxRecDepth 20000


namespace jclass_AndroidOS

def jfields (this : JV) : JM JV := do
    JR.setField this "stringBuffer" (<- JR.new "StringMaker" #[])
    JR.setField this "DEVICE_ID" (JV.str "DeviceId")
    JR.setField this "DEVICE_SOFTWARE_VERSION" (JV.str "DeviceSoftwareVersion")
    JR.setField this "LINE_1_NUMBER" (JV.str "Line1Number")
    JR.setField this "OUYA" (JV.str "ouya")
    pure JV.null

def jclinit : JM JV := do
    pure JV.null


def m_isOverScan_0 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_properties : JV := (<- JR.callStatic "AndroidSystemProperties" "getInstance_0" #[])
    if JR.truth (<- JR.ge (<- JR.call (<- JR.call (<- JR.call l_properties "getDevice_0" #[]) "toLowerCase_0" #[]) "indexOf_1" #[(<- JR.getField this "OUYA")]) (JV.int 0)) then
        return (JV.bool true)
    return (JV.bool false)


def m_getOverScanXPercent_0 (this : JV) (jargs : Array JV) : JM JV := do
    return (JR.asI (JV.int 90))


def m_getOverScanYPercent_0 (this : JV) (jargs : Array JV) : JM JV := do
    return (JR.asI (JV.int 90))


def m_toString_0 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_osBuffer : JV := (<- JR.new "StringMaker" #[])
    let _ := (<- JR.call l_osBuffer "append_1" #[(<- JR.callSuper "GenericOperatingSystem" this "toString_0" #[])])
    let _ := (<- JR.call l_osBuffer "append_1" #[(<- JR.getField (<- JR.callStatic "CommonSeps" "getInstance_0" #[]) "SPACE")])
    let _ := (<- JR.call l_osBuffer "append_1" #[(JV.str "Other System Info: \n")])
    let _ := (<- JR.call l_osBuffer "append_1" #[(<- JR.call (<- JR.getField this "stringBuffer") "toString_0" #[])])
    return (<- JR.call l_osBuffer "toString_0" #[])


def jinit_0 (this : JV) (jargs : Array JV) : JM JV := do
    let _ <- JR.superInit "GenericOperatingSystem" this #[]
    let _ <- jfields this
    let mut l_SDK_VERSION : JV := (JR.asI (<- JR.call (<- JR.callStatic "AndroidInfoFactory" "getInstance_0" #[]) "getVersion_0" #[]))
    if JR.truth (<- JR.gt l_SDK_VERSION (JV.int 10)) then
        JR.setInherited this "AndroidOS" "scalable" (JV.bool true)
        pure ()
    let mut l_properties : JV := (<- JR.callStatic "AndroidSystemProperties" "getInstance_0" #[])
    let mut l_commonStrings : JV := (<- JR.callStatic "CommonSeps" "getInstance_0" #[])
    let _ := (<- JR.call (<- JR.getField this "stringBuffer") "append_1" #[(<- JR.getField this "DEVICE_ID")])
    let _ := (<- JR.call (<- JR.getField this "stringBuffer") "append_1" #[(<- JR.getField l_commonStrings "EQUALS")])
    let _ := (<- JR.call (<- JR.getField this "stringBuffer") "append_1" #[(<- JR.call l_properties "getDeviceId_0" #[])])
    let _ := (<- JR.call (<- JR.getField this "stringBuffer") "append_1" #[(<- JR.getField l_commonStrings "SPACE")])
    let _ := (<- JR.call (<- JR.getField this "stringBuffer") "append_1" #[(<- JR.getField this "DEVICE_SOFTWARE_VERSION")])
    let _ := (<- JR.call (<- JR.getField this "stringBuffer") "append_1" #[(<- JR.getField l_commonStrings "EQUALS")])
    let _ := (<- JR.call (<- JR.getField this "stringBuffer") "append_1" #[(<- JR.call l_properties "getDeviceSoftwareVersion_0" #[])])
    let _ := (<- JR.call (<- JR.getField this "stringBuffer") "append_1" #[(<- JR.getField l_commonStrings "SPACE")])
    let _ := (<- JR.call (<- JR.getField this "stringBuffer") "append_1" #[(<- JR.getField this "LINE_1_NUMBER")])
    let _ := (<- JR.call (<- JR.getField this "stringBuffer") "append_1" #[(<- JR.getField l_commonStrings "EQUALS")])
    let _ := (<- JR.call (<- JR.getField this "stringBuffer") "append_1" #[(<- JR.call l_properties "getLine1Number_0" #[])])
    let _ := (<- JR.call (<- JR.getField this "stringBuffer") "append_1" #[(<- JR.getField l_commonStrings "SPACE")])
    let _ := (<- JR.call (<- JR.getField this "stringBuffer") "append_1" #[(JV.str "NetworkCountryIso")])
    let _ := (<- JR.call (<- JR.getField this "stringBuffer") "append_1" #[(<- JR.getField l_commonStrings "EQUALS")])
    let _ := (<- JR.call (<- JR.getField this "stringBuffer") "append_1" #[(<- JR.call l_properties "getNetworkCountryIso_0" #[])])
    let _ := (<- JR.call (<- JR.getField this "stringBuffer") "append_1" #[(<- JR.getField l_commonStrings "SPACE")])
    let _ := (<- JR.call (<- JR.getField this "stringBuffer") "append_1" #[(JV.str "NetworkOperator")])
    let _ := (<- JR.call (<- JR.getField this "stringBuffer") "append_1" #[(<- JR.getField l_commonStrings "EQUALS")])
    let _ := (<- JR.call (<- JR.getField this "stringBuffer") "append_1" #[(<- JR.call l_properties "getNetworkOperator_0" #[])])
    let _ := (<- JR.call (<- JR.getField this "stringBuffer") "append_1" #[(<- JR.getField l_commonStrings "SPACE")])
    let _ := (<- JR.call (<- JR.getField this "stringBuffer") "append_1" #[(JV.str "NetworkOperatorName")])
    let _ := (<- JR.call (<- JR.getField this "stringBuffer") "append_1" #[(<- JR.getField l_commonStrings "EQUALS")])
    let _ := (<- JR.call (<- JR.getField this "stringBuffer") "append_1" #[(<- JR.call l_properties "getNetworkOperatorName_0" #[])])
    let _ := (<- JR.call (<- JR.getField this "stringBuffer") "append_1" #[(<- JR.getField l_commonStrings "SPACE")])
    let _ := (<- JR.call (<- JR.getField this "stringBuffer") "append_1" #[(JV.str "NetworkType")])
    let _ := (<- JR.call (<- JR.getField this "stringBuffer") "append_1" #[(<- JR.getField l_commonStrings "EQUALS")])
    let _ := (<- JR.call (<- JR.getField this "stringBuffer") "appendint_1" #[(<- JR.call l_properties "getNetworkType_0" #[])])
    let _ := (<- JR.call (<- JR.getField this "stringBuffer") "append_1" #[(<- JR.getField l_commonStrings "SPACE")])
    let _ := (<- JR.call (<- JR.getField this "stringBuffer") "append_1" #[(JV.str "PhoneType")])
    let _ := (<- JR.call (<- JR.getField this "stringBuffer") "append_1" #[(<- JR.getField l_commonStrings "EQUALS")])
    let _ := (<- JR.call (<- JR.getField this "stringBuffer") "appendint_1" #[(<- JR.call l_properties "getPhoneType_0" #[])])
    let _ := (<- JR.call (<- JR.getField this "stringBuffer") "append_1" #[(<- JR.getField l_commonStrings "SPACE")])
    let _ := (<- JR.call (<- JR.getField this "stringBuffer") "append_1" #[(JV.str "SimCountryIso")])
    let _ := (<- JR.call (<- JR.getField this "stringBuffer") "append_1" #[(<- JR.getField l_commonStrings "EQUALS")])
    let _ := (<- JR.call (<- JR.getField this "stringBuffer") "append_1" #[(<- JR.call l_properties "getSimCountryIso_0" #[])])
    let _ := (<- JR.call (<- JR.getField this "stringBuffer") "append_1" #[(<- JR.getField l_commonStrings "SPACE")])
    let _ := (<- JR.call (<- JR.getField this "stringBuffer") "append_1" #[(JV.str "SimOperator")])
    let _ := (<- JR.call (<- JR.getField this "stringBuffer") "append_1" #[(<- JR.getField l_commonStrings "EQUALS")])
    let _ := (<- JR.call (<- JR.getField this "stringBuffer") "append_1" #[(<- JR.call l_properties "getSimOperator_0" #[])])
    let _ := (<- JR.call (<- JR.getField this "stringBuffer") "append_1" #[(<- JR.getField l_commonStrings "SPACE")])
    let _ := (<- JR.call (<- JR.getField this "stringBuffer") "append_1" #[(JV.str "SimOperatorName")])
    let _ := (<- JR.call (<- JR.getField this "stringBuffer") "append_1" #[(<- JR.getField l_commonStrings "EQUALS")])
    let _ := (<- JR.call (<- JR.getField this "stringBuffer") "append_1" #[(<- JR.call l_properties "getSimOperatorName_0" #[])])
    let _ := (<- JR.call (<- JR.getField this "stringBuffer") "append_1" #[(<- JR.getField l_commonStrings "SPACE")])
    let _ := (<- JR.call (<- JR.getField this "stringBuffer") "append_1" #[(JV.str "SimSerialNumber")])
    let _ := (<- JR.call (<- JR.getField this "stringBuffer") "append_1" #[(<- JR.getField l_commonStrings "EQUALS")])
    let _ := (<- JR.call (<- JR.getField this "stringBuffer") "append_1" #[(<- JR.call l_properties "getSimSerialNumber_0" #[])])
    let _ := (<- JR.call (<- JR.getField this "stringBuffer") "append_1" #[(<- JR.getField l_commonStrings "SPACE")])
    let _ := (<- JR.call (<- JR.getField this "stringBuffer") "append_1" #[(JV.str "SubscriberId")])
    let _ := (<- JR.call (<- JR.getField this "stringBuffer") "append_1" #[(<- JR.getField l_commonStrings "EQUALS")])
    let _ := (<- JR.call (<- JR.getField this "stringBuffer") "append_1" #[(<- JR.call l_properties "getSubscriberId_0" #[])])
    let _ := (<- JR.call (<- JR.getField this "stringBuffer") "append_1" #[(<- JR.getField l_commonStrings "SPACE")])
    let _ := (<- JR.call (<- JR.getField this "stringBuffer") "append_1" #[(JV.str "VoiceMailAlphaTag")])
    let _ := (<- JR.call (<- JR.getField this "stringBuffer") "append_1" #[(<- JR.getField l_commonStrings "EQUALS")])
    let _ := (<- JR.call (<- JR.getField this "stringBuffer") "append_1" #[(<- JR.call l_properties "getVoiceMailAlphaTag_0" #[])])
    let _ := (<- JR.call (<- JR.getField this "stringBuffer") "append_1" #[(<- JR.getField l_commonStrings "SPACE")])
    let _ := (<- JR.call (<- JR.getField this "stringBuffer") "append_1" #[(JV.str "VoiceMailNumber")])
    let _ := (<- JR.call (<- JR.getField this "stringBuffer") "append_1" #[(<- JR.getField l_commonStrings "EQUALS")])
    let _ := (<- JR.call (<- JR.getField this "stringBuffer") "append_1" #[(<- JR.call l_properties "getVoiceMailNumber_0" #[])])
    let _ := (<- JR.call (<- JR.getField this "stringBuffer") "append_1" #[(<- JR.getField l_commonStrings "SPACE")])
    pure this

initialize JR.registerClass {
    name := "AndroidOS",
    javaName := "org.allbinary.logic.system.os.android.AndroidOS",
    super := "GenericOperatingSystem",
    interfaces := #[],
    isInterface := false,
    fields := #[("stringBuffer", JV.null), ("DEVICE_ID", JV.null), ("DEVICE_SOFTWARE_VERSION", JV.null), ("LINE_1_NUMBER", JV.null), ("OUYA", JV.null)],
    statics := #[],
    methods := #[
        ("isOverScan_0", #[], false, m_isOverScan_0), 
        ("getOverScanXPercent_0", #[], false, m_getOverScanXPercent_0), 
        ("getOverScanYPercent_0", #[], false, m_getOverScanYPercent_0), 
        ("toString_0", #[], false, m_toString_0), 
        ("jinit_0", #[], false, jinit_0)],
    fieldInit := jfields,
    clinit := jclinit }

end jclass_AndroidOS


