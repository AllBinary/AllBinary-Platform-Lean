-- Generated Code Do Not Modify
-- package org.allbinary.logic.system.security.licensing
import AllBinaryJava
set_option linter.unusedVariables false
set_option maxHeartbeats 0
set_option maxRecDepth 20000


namespace jclass_AbeLicenseInterfaceFactory

def jfields (this : JV) : JM JV := do
    JR.setField this "logUtil" (<- JR.callStatic "LogUtil" "getInstance_0" #[])
    JR.setField this "commonStrings" (<- JR.callStatic "CommonStrings" "getInstance_0" #[])
    JR.setField this "time" (JR.asJ (JV.long 0))
    JR.setField this "check" (JV.bool false)
    JR.setField this "checkPeriod" (JR.asI (JV.int 36000000))
    JR.setField this "abeLicenseInterface" JV.null
    pure JV.null

def jclinit : JM JV := do
    JR.setStatic "AbeLicenseInterfaceFactory" "SINGLETON" (<- JR.new "AbeLicenseInterfaceFactory" #[])
    pure JV.null


def m_getInstance_0 (this : JV) (jargs : Array JV) : JM JV := do
    return (<- JR.getStatic "AbeLicenseInterfaceFactory" "SINGLETON")


def m_getLicenseInstance_1 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_abeClientInformation : JV := (JR.arg jargs 0)
    if JR.truth (<- JR.call this "isTimeToGetKey_0" #[]) then
        return (<- JR.call this "get_1" #[l_abeClientInformation])
    else
        return (<- JR.getField this "abeLicenseInterface")
    pure JV.null


def m_get_1 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_abeClientInformation : JV := (JR.arg jargs 0)
    try
        let _ := (<- JR.call (<- JR.getField this "logUtil") "putF_3" #[(JV.str "Getting Keys"), this, (<- JR.getField (<- JR.getField this "commonStrings") "GET")])
        JR.setField this "abeLicenseInterface" (<- JR.callStatic "AbeNoLicense" "getInstance_0" #[])
        let mut l_licenseClient : JV := (<- JR.new "AbeLicenseClient" #[])
        JR.setField this "abeLicenseInterface" (<- JR.call l_licenseClient "get_1" #[l_abeClientInformation])
        if JR.truth (<- JR.ne (<- JR.getField this "abeLicenseInterface") JV.null) then
            let _ := (<- JR.call (<- JR.getField this "logUtil") "putF_3" #[(<- JR.concat (JV.str "Default Key: ") (<- JR.call (<- JR.getField this "abeLicenseInterface") "getKey_1" #[(<- JR.getField (<- JR.callStatic "AbeClientInformationData" "getInstance_0" #[]) "KEY")])), this, (<- JR.getField (<- JR.getField this "commonStrings") "GET")])
            pure ()
        return (<- JR.getField this "abeLicenseInterface")
    catch jex0 =>
        if (<- JR.isInstanceOfAny jex0 #["IOException"]) then
            let mut l_e : JV := jex0
            let _ := (<- JR.call (<- JR.getField this "logUtil") "put_4" #[(JV.str "Licensing IO Error"), this, (<- JR.getField (<- JR.getField this "commonStrings") "GET"), l_e])
            throw (<- JR.new "LicensingException" #[(JV.str "License Server Connection Error")])
        else if (<- JR.isInstanceOfAny jex0 #["Exception"]) then
            let mut l_e : JV := jex0
            let _ := (<- JR.call (<- JR.getField this "logUtil") "put_4" #[(JV.str "Licensing Failure"), this, (<- JR.getField (<- JR.getField this "commonStrings") "GET"), l_e])
            throw (<- JR.new "LicensingException" #[(<- JR.concat (JV.str "Unknown License Failure: ") (<- JR.call (<- JR.callInherited this "AbeLicenseInterfaceFactory" "getClass_0" #[]) "getName_0" #[]))])
        else
            throw jex0
    pure JV.null


def m_isTimeToGetKey_0 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_calendar : JV := (<- JR.callStatic "Calendar" "getInstance_0" #[])
    let mut l_currentTime : JV := (JR.asJ (<- JR.call l_calendar "getTimeInMillis_0" #[]))
    if JR.truth (<- JR.cor (<- JR.cor (<- JR.cor (<- JR.cor (<- JR.eq (<- JR.getField this "abeLicenseInterface") JV.null) (do pure (<- JR.eq (<- JR.getField this "abeLicenseInterface") (<- JR.callStatic "AbeNoLicense" "getInstance_0" #[])))) (do pure (JR.not (<- JR.call (<- JR.getField this "abeLicenseInterface") "hasKey_0" #[])))) (do pure (<- JR.call this "isCheck_0" #[]))) (do pure (<- JR.gt (<- JR.sub l_currentTime (JR.toJ (<- JR.getField this "checkPeriod"))) (<- JR.getField this "time")))) then
        JR.setField this "abeLicenseInterface" JV.null
        JR.setField this "time" (JR.asJ l_currentTime)
        return (JV.bool true)
    else
        return (JV.bool false)
    pure JV.null


def m_setCheck_1 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_check : JV := (JR.arg jargs 0)
    JR.setField this "check" l_check
    pure JV.null


def m_isCheck_0 (this : JV) (jargs : Array JV) : JM JV := do
    return (<- JR.getField this "check")


def jinit_0 (this : JV) (jargs : Array JV) : JM JV := do
    let _ <- JR.superInit "Object" this #[]
    let _ <- jfields this
    pure this

initialize JR.registerClass {
    name := "AbeLicenseInterfaceFactory",
    javaName := "org.allbinary.logic.system.security.licensing.AbeLicenseInterfaceFactory",
    super := "Object",
    interfaces := #[],
    isInterface := false,
    fields := #[("logUtil", JV.null), ("commonStrings", JV.null), ("time", (JV.long 0)), ("check", (JV.bool false)), ("checkPeriod", (JV.int 0)), ("abeLicenseInterface", JV.null)],
    statics := #[("SINGLETON", JV.null)],
    methods := #[
        ("getInstance_0", #[], true, m_getInstance_0), 
        ("getLicenseInstance_1", #["AbeClientInformationInterface"], false, m_getLicenseInstance_1), 
        ("get_1", #["AbeClientInformationInterface"], false, m_get_1), 
        ("isTimeToGetKey_0", #[], false, m_isTimeToGetKey_0), 
        ("setCheck_1", #["boolean"], false, m_setCheck_1), 
        ("isCheck_0", #[], false, m_isCheck_0), 
        ("jinit_0", #[], false, jinit_0)],
    fieldInit := jfields,
    clinit := jclinit }

end jclass_AbeLicenseInterfaceFactory


