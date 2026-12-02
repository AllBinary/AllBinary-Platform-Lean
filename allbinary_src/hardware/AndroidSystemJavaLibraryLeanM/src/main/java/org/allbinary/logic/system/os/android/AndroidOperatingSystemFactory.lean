-- Generated Code Do Not Modify
-- package org.allbinary.logic.system.os.android
import AllBinaryJava
set_option linter.unusedVariables false
set_option maxHeartbeats 0
set_option maxRecDepth 20000


namespace jclass_AndroidOperatingSystemFactory

def jfields (this : JV) : JM JV := do
    JR.setField this "logUtil" (<- JR.callStatic "LogUtil" "getInstance_0" #[])
    JR.setField this "tsUtil" (<- JR.callStatic "TsUtil" "getInstance_0" #[])
    pure JV.null

def jclinit : JM JV := do
    JR.setStatic "AndroidOperatingSystemFactory" "instance" (<- JR.new "AndroidOperatingSystemFactory" #[])
    pure JV.null


def m_getInstance_0 (this : JV) (jargs : Array JV) : JM JV := do
    return (<- JR.getStatic "AndroidOperatingSystemFactory" "instance")


def m_getOperatingSystemInstance_0 (this : JV) (jargs : Array JV) : JM JV := do
    try
        let mut l_GenericOperatingSystem : JV := JV.null
        let mut l_systemProperties : JV := (<- JR.callStatic "SystemProperties" "getInstance_0" #[])
        let mut l_osName : JV := (<- JR.call l_systemProperties "getName_0" #[])
        if JR.truth (<- JR.eq (<- JR.call (<- JR.getField this "tsUtil") "compareTo_2" #[l_osName, (<- JR.getField (<- JR.callStatic "OperatingSystems" "getInstance_0" #[]) "ANDROID")]) (JV.int 0)) then
            l_GenericOperatingSystem := (<- JR.new "AndroidOS" #[])
            pure ()
        else
            if JR.truth (<- JR.call (<- JR.callStatic "OperatingSystems" "getInstance_0" #[]) "isUnknownSpecificOSAllowed_0" #[]) then
                l_GenericOperatingSystem := (<- JR.new "AndroidOS" #[])
                pure ()
            else
                throw (<- JR.new "Exception" #[(<- JR.concat (JV.str "Specific Android OS Not Supported: ") l_osName)])
            pure ()
        return l_GenericOperatingSystem
    catch jex0 =>
        if (<- JR.isInstanceOfAny jex0 #["Exception"]) then
            let mut l_e : JV := jex0
            let mut l_commonStrings : JV := (<- JR.callStatic "CommonStrings" "getInstance_0" #[])
            let _ := (<- JR.call (<- JR.getField this "logUtil") "put_4" #[(JV.str "Failed to get OperatingSystem returning NoOperatingSystem"), this, (<- JR.getField l_commonStrings "GET_INSTANCE"), l_e])
            return (<- JR.getStatic "NoOperatingSystem" "NO_OPERATING_SYSTEM")
        else
            throw jex0
    pure JV.null


def jinit_0 (this : JV) (jargs : Array JV) : JM JV := do
    let _ <- JR.superInit "Object" this #[]
    let _ <- jfields this
    pure this

initialize JR.registerClass {
    name := "AndroidOperatingSystemFactory",
    javaName := "org.allbinary.logic.system.os.android.AndroidOperatingSystemFactory",
    super := "Object",
    interfaces := #[],
    isInterface := false,
    fields := #[("logUtil", JV.null), ("tsUtil", JV.null)],
    statics := #[("instance", JV.null)],
    methods := #[
        ("getInstance_0", #[], true, m_getInstance_0), 
        ("getOperatingSystemInstance_0", #[], false, m_getOperatingSystemInstance_0), 
        ("jinit_0", #[], false, jinit_0)],
    fieldInit := jfields,
    clinit := jclinit }

end jclass_AndroidOperatingSystemFactory


