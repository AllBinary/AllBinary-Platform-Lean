-- Generated Code Do Not Modify
-- package org.allbinary.logic.system.os
import AllBinaryJava
set_option linter.unusedVariables false
set_option maxHeartbeats 0
set_option maxRecDepth 20000


namespace jclass_OperatingSystemFactory

def jfields (this : JV) : JM JV := do
    JR.setField this "logUtil" (<- JR.callStatic "LogUtil" "getInstance_0" #[])
    JR.setField this "genericOperatingSystem" (<- JR.getStatic "NoOperatingSystem" "NO_OPERATING_SYSTEM")
    JR.setField this "hasDetected" (JV.bool false)
    pure JV.null

def jclinit : JM JV := do
    JR.setStatic "OperatingSystemFactory" "instance" (<- JR.new "OperatingSystemFactory" #[])
    pure JV.null


def m_getInstance_0 (this : JV) (jargs : Array JV) : JM JV := do
    return (<- JR.getStatic "OperatingSystemFactory" "instance")


def m_getOperatingSystemInstance_0 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_commonStrings : JV := (<- JR.callStatic "CommonStrings" "getInstance_0" #[])
    try
        let mut l_systemProperties : JV := (<- JR.callStatic "SystemProperties" "getInstance_0" #[])
        let mut l_osName : JV := (<- JR.call l_systemProperties "getName_0" #[])
        if JR.truth (JR.not (<- JR.getField this "hasDetected")) then
            JR.setField this "hasDetected" (JV.bool true)
            if JR.truth (<- JR.ge (<- JR.call l_osName "indexOf_1" #[(<- JR.getField (<- JR.callStatic "OperatingSystems" "getInstance_0" #[]) "ANDROID")]) (JV.int 0)) then
                let _ := (<- JR.call (<- JR.getField this "logUtil") "putF_3" #[(JV.str "Found a Android OS"), this, (<- JR.getField l_commonStrings "GET_INSTANCE")])
                JR.setField this "genericOperatingSystem" (<- JR.call (<- JR.callStatic "AndroidOperatingSystemFactory" "getInstance_0" #[]) "getOperatingSystemInstance_0" #[])
                let _ := (<- JR.call (<- JR.getField this "logUtil") "putF_3" #[(<- JR.call (<- JR.call (<- JR.call (<- JR.new "StringMaker" #[]) "append_1" #[(JV.str "Operating System Info: ")]) "append_1" #[(<- JR.call (<- JR.getField this "genericOperatingSystem") "toString_0" #[])]) "toString_0" #[]), this, (<- JR.getField l_commonStrings "GET_INSTANCE")])
                pure ()
            else
                if JR.truth (<- JR.ge (<- JR.call l_osName "indexOf_1" #[(<- JR.getField (<- JR.callStatic "OperatingSystems" "getInstance_0" #[]) "HARMONY")]) (JV.int 0)) then
                    let _ := (<- JR.call (<- JR.getField this "logUtil") "putF_3" #[(JV.str "Found a Harmony OS"), this, (<- JR.getField l_commonStrings "GET_INSTANCE")])
                    JR.setField this "genericOperatingSystem" (<- JR.call (<- JR.callStatic "AndroidOperatingSystemFactory" "getInstance_0" #[]) "getOperatingSystemInstance_0" #[])
                    let _ := (<- JR.call (<- JR.getField this "logUtil") "putF_3" #[(<- JR.call (<- JR.call (<- JR.call (<- JR.new "StringMaker" #[]) "append_1" #[(JV.str "Operating System Info: ")]) "append_1" #[(<- JR.call (<- JR.getField this "genericOperatingSystem") "toString_0" #[])]) "toString_0" #[]), this, (<- JR.getField l_commonStrings "GET_INSTANCE")])
                    pure ()
                else
                    throw (<- JR.new "Exception" #[(<- JR.call (<- JR.call (<- JR.call (<- JR.new "StringMaker" #[]) "append_1" #[(JV.str "OS Not Supported: ")]) "append_1" #[l_osName]) "toString_0" #[])])
            pure ()
        pure ()
    catch jex0 =>
        if (<- JR.isInstanceOfAny jex0 #["Exception"]) then
            let mut l_e : JV := jex0
            JR.setField this "genericOperatingSystem" (<- JR.getStatic "NoOperatingSystem" "NO_OPERATING_SYSTEM")
            let _ := (<- JR.call (<- JR.getField this "logUtil") "put_4" #[(<- JR.getField l_commonStrings "EXCEPTION"), this, (<- JR.getField l_commonStrings "GET_INSTANCE"), l_e])
            pure ()
        else
            throw jex0
    return (<- JR.getField this "genericOperatingSystem")


def jinit_0 (this : JV) (jargs : Array JV) : JM JV := do
    let _ <- JR.superInit "Object" this #[]
    let _ <- jfields this
    pure this

initialize JR.registerClass {
    name := "OperatingSystemFactory",
    javaName := "org.allbinary.logic.system.os.OperatingSystemFactory",
    super := "Object",
    interfaces := #[],
    isInterface := false,
    fields := #[("logUtil", JV.null), ("genericOperatingSystem", JV.null), ("hasDetected", (JV.bool false))],
    statics := #[("instance", JV.null)],
    methods := #[
        ("getInstance_0", #[], true, m_getInstance_0), 
        ("getOperatingSystemInstance_0", #[], false, m_getOperatingSystemInstance_0), 
        ("jinit_0", #[], false, jinit_0)],
    fieldInit := jfields,
    clinit := jclinit }

end jclass_OperatingSystemFactory


