-- Generated Code Do Not Modify
-- package org.allbinary.logic.system.security
import AllBinaryJava
set_option linter.unusedVariables false
set_option maxHeartbeats 0
set_option maxRecDepth 20000


namespace jclass_AbKeys

def jfields (this : JV) : JM JV := do
    JR.setField this "logUtil" (<- JR.callStatic "LogUtil" "getInstance_0" #[])
    pure JV.null

def jclinit : JM JV := do
    JR.setStatic "AbKeys" "instance" (<- JR.new "AbKeys" #[])
    pure JV.null


def m_getInstance_0 (this : JV) (jargs : Array JV) : JM JV := do
    return (<- JR.getStatic "AbKeys" "instance")


def m_getKey_2 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_abeClientInformation : JV := (JR.arg jargs 0)
    let mut l_keyName : JV := (JR.arg jargs 1)
    try
        let _ := (<- JR.call (<- JR.getField this "logUtil") "putF_3" #[(<- JR.concat (JV.str "Getting Key: ") l_keyName), this, (JV.str "getKey")])
        if JR.truth (<- JR.cor (<- JR.cor (<- JR.cor (<- JR.eq (<- JR.call l_keyName "compareTo_1" #[(JV.str "DirectX 8")]) (JV.int 0)) (do pure (<- JR.eq (<- JR.call l_keyName "compareTo_1" #[(JV.str "DirectX")]) (JV.int 0)))) (do pure (<- JR.eq (<- JR.call l_keyName "compareTo_1" #[(JV.str "Low Level")]) (JV.int 0)))) (do pure (<- JR.eq (<- JR.call l_keyName "compareTo_1" #[(JV.str "System Drivers")]) (JV.int 0)))) then
            return (JV.str "Temp For Input Library")
        return (<- JR.call (<- JR.call (<- JR.callStatic "AbeLicenseInterfaceFactory" "getInstance_0" #[]) "getLicenseInstance_1" #[l_abeClientInformation]) "getKey_1" #[l_keyName])
    catch jex0 =>
        if (<- JR.isInstanceOfAny jex0 #["LicensingException"]) then
            let mut l_e : JV := jex0
            throw l_e
        else if (<- JR.isInstanceOfAny jex0 #["Exception"]) then
            let mut l_e : JV := jex0
            let _ := (<- JR.call (<- JR.getField this "logUtil") "put_4" #[(JV.str "Licensing Failure"), this, (JV.str "getKey()"), l_e])
            throw (<- JR.new "LicensingException" #[(JV.str "Unknown License Failure")])
        else
            throw jex0
    pure JV.null


def jinit_0 (this : JV) (jargs : Array JV) : JM JV := do
    let _ <- JR.superInit "Object" this #[]
    let _ <- jfields this
    pure this

initialize JR.registerClass {
    name := "AbKeys",
    javaName := "org.allbinary.logic.system.security.AbKeys",
    super := "Object",
    interfaces := #[],
    isInterface := false,
    fields := #[("logUtil", JV.null)],
    statics := #[("instance", JV.null)],
    methods := #[
        ("getInstance_0", #[], true, m_getInstance_0), 
        ("getKey_2", #["AbeClientInformationInterface", "String"], false, m_getKey_2), 
        ("jinit_0", #[], false, jinit_0)],
    fieldInit := jfields,
    clinit := jclinit }

end jclass_AbKeys


