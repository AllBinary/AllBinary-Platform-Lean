-- Generated Code Do Not Modify
-- package org.allbinary.logic.system.security.licensing
import AllBinaryJava
set_option linter.unusedVariables false
set_option maxHeartbeats 0
set_option maxRecDepth 20000


namespace jclass_LicenseTypeFactory

def jfields (this : JV) : JM JV := do
    JR.setField this "UNKNOWN" (<- JR.new "LicenseType" #[(<- JR.getField (<- JR.callStatic "CommonStrings" "getInstance_0" #[]) "UNKNOWN")])
    JR.setField this "DEMO" (<- JR.new "LicenseType" #[(JV.str "Demo")])
    JR.setField this "NORMAL" (<- JR.new "LicenseType" #[(JV.str "Normal")])
    pure JV.null

def jclinit : JM JV := do
    JR.setStatic "LicenseTypeFactory" "instance" (<- JR.new "LicenseTypeFactory" #[])
    pure JV.null


def m_getInstance_0 (this : JV) (jargs : Array JV) : JM JV := do
    return (<- JR.getStatic "LicenseTypeFactory" "instance")


def m_getInstance_1 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_name : JV := (JR.arg jargs 0)
    if JR.truth (<- JR.eq (<- JR.call (<- JR.call (<- JR.getField this "DEMO") "getName_0" #[]) "compareTo_1" #[l_name]) (JV.int 0)) then
        return (<- JR.getField this "DEMO")
    else
        if JR.truth (<- JR.eq (<- JR.call (<- JR.call (<- JR.getField this "NORMAL") "getName_0" #[]) "compareTo_1" #[l_name]) (JV.int 0)) then
            return (<- JR.getField this "NORMAL")
    return (<- JR.getField this "UNKNOWN")


def jinit_0 (this : JV) (jargs : Array JV) : JM JV := do
    let _ <- JR.superInit "Object" this #[]
    let _ <- jfields this
    pure this

initialize JR.registerClass {
    name := "LicenseTypeFactory",
    javaName := "org.allbinary.logic.system.security.licensing.LicenseTypeFactory",
    super := "Object",
    interfaces := #[],
    isInterface := false,
    fields := #[("UNKNOWN", JV.null), ("DEMO", JV.null), ("NORMAL", JV.null)],
    statics := #[("instance", JV.null)],
    methods := #[
        ("getInstance_0", #[], true, m_getInstance_0), 
        ("getInstance_1", #["String"], false, m_getInstance_1), 
        ("jinit_0", #[], false, jinit_0)],
    fieldInit := jfields,
    clinit := jclinit }

end jclass_LicenseTypeFactory


