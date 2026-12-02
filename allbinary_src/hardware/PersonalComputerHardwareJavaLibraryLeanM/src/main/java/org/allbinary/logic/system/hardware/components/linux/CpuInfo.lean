-- Generated Code Do Not Modify
-- package org.allbinary.logic.system.hardware.components.linux
import AllBinaryJava
set_option linter.unusedVariables false
set_option maxHeartbeats 0
set_option maxRecDepth 20000


namespace jclass_CpuInfo

def jfields (this : JV) : JM JV := do
    pure JV.null

def jclinit : JM JV := do
    JR.setStatic "CpuInfo" "PROCESSOR" (<- JR.new "CpuInfo" #[(JV.str "processor")])
    JR.setStatic "CpuInfo" "VENDORID" (<- JR.new "CpuInfo" #[(JV.str "vendor_id")])
    JR.setStatic "CpuInfo" "CPUFAMILY" (<- JR.new "CpuInfo" #[(JV.str "cpu family")])
    JR.setStatic "CpuInfo" "MODEL" (<- JR.new "CpuInfo" #[(JV.str "model")])
    JR.setStatic "CpuInfo" "MODELNAME" (<- JR.new "CpuInfo" #[(JV.str "model name")])
    JR.setStatic "CpuInfo" "STEPPING" (<- JR.new "CpuInfo" #[(JV.str "stepping")])
    JR.setStatic "CpuInfo" "CPUMHZ" (<- JR.new "CpuInfo" #[(JV.str "cpu MHz")])
    JR.setStatic "CpuInfo" "CACHESIZE" (<- JR.new "CpuInfo" #[(JV.str "cache size")])
    JR.setStatic "CpuInfo" "FDIVBUG" (<- JR.new "CpuInfo" #[(JV.str "fdiv_bug")])
    JR.setStatic "CpuInfo" "HLTBUG" (<- JR.new "CpuInfo" #[(JV.str "hlt_bug")])
    JR.setStatic "CpuInfo" "F00FBUG" (<- JR.new "CpuInfo" #[(JV.str "f00f_bug")])
    JR.setStatic "CpuInfo" "COMABUG" (<- JR.new "CpuInfo" #[(JV.str "coma_bug")])
    JR.setStatic "CpuInfo" "FPU" (<- JR.new "CpuInfo" #[(JV.str "fpu")])
    JR.setStatic "CpuInfo" "FPUEXCEPTION" (<- JR.new "CpuInfo" #[(JV.str "fpu_exception")])
    JR.setStatic "CpuInfo" "CPUIDLEVEL" (<- JR.new "CpuInfo" #[(JV.str "cache size")])
    JR.setStatic "CpuInfo" "WP" (<- JR.new "CpuInfo" #[(JV.str "yes")])
    JR.setStatic "CpuInfo" "FLAGS" (<- JR.new "CpuInfo" #[(JV.str "flags")])
    JR.setStatic "CpuInfo" "BOGOMIPS" (<- JR.new "CpuInfo" #[(JV.str "bogomips")])
    pure JV.null


def m_toString_0 (this : JV) (jargs : Array JV) : JM JV := do
    return (<- JR.getField this "name")


def jinit_1 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_name : JV := (JR.arg jargs 0)
    let _ <- JR.superInit "Object" this #[]
    let _ <- jfields this
    JR.setField this "name" l_name
    pure this

initialize JR.registerClass {
    name := "CpuInfo",
    javaName := "org.allbinary.logic.system.hardware.components.linux.CpuInfo",
    super := "Object",
    interfaces := #[],
    isInterface := false,
    fields := #[("name", JV.null)],
    statics := #[("PROCESSOR", JV.null), ("VENDORID", JV.null), ("CPUFAMILY", JV.null), ("MODEL", JV.null), ("MODELNAME", JV.null), ("STEPPING", JV.null), ("CPUMHZ", JV.null), ("CACHESIZE", JV.null), ("FDIVBUG", JV.null), ("HLTBUG", JV.null), ("F00FBUG", JV.null), ("COMABUG", JV.null), ("FPU", JV.null), ("FPUEXCEPTION", JV.null), ("CPUIDLEVEL", JV.null), ("WP", JV.null), ("FLAGS", JV.null), ("BOGOMIPS", JV.null)],
    methods := #[
        ("toString_0", #[], false, m_toString_0), 
        ("jinit_1", #["String"], false, jinit_1)],
    fieldInit := jfields,
    clinit := jclinit }

end jclass_CpuInfo


