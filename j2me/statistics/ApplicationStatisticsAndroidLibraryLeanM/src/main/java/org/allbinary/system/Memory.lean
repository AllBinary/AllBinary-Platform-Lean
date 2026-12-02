-- Generated Code Do Not Modify
-- package org.allbinary.system
import AllBinaryJava
set_option linter.unusedVariables false
set_option maxHeartbeats 0
set_option maxRecDepth 20000


namespace jclass_Memory

def jfields (this : JV) : JM JV := do
    pure JV.null

def jclinit : JM JV := do
    pure JV.null


def m_getInfo_0 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_stringBuffer : JV := (<- JR.new "StringMaker" #[])
    let mut l_maxUtilizedMemoryAvailable : JV := (JR.asJ (<- JR.call (<- JR.callStatic "Runtime" "getRuntime_0" #[]) "maxMemory_0" #[]))
    let mut l_memoryUsed : JV := (JR.asJ (<- JR.call (<- JR.callStatic "Runtime" "getRuntime_0" #[]) "totalMemory_0" #[]))
    let _ := (<- JR.call l_stringBuffer "append_1" #[(JV.str "APK Memory: Available: ")])
    let _ := (<- JR.call l_stringBuffer "appendlong_1" #[l_maxUtilizedMemoryAvailable])
    let _ := (<- JR.call l_stringBuffer "append_1" #[(JV.str "/")])
    let _ := (<- JR.call l_stringBuffer "appendlong_1" #[(<- JR.call (<- JR.callStatic "Runtime" "getRuntime_0" #[]) "maxMemory_0" #[])])
    let _ := (<- JR.call l_stringBuffer "append_1" #[(JV.str " Used: ")])
    let _ := (<- JR.call l_stringBuffer "appendlong_1" #[l_memoryUsed])
    let _ := (<- JR.call l_stringBuffer "append_1" #[(JV.str " Free: ")])
    let _ := (<- JR.call l_stringBuffer "appendlong_1" #[(<- JR.sub l_maxUtilizedMemoryAvailable l_memoryUsed)])
    let _ := (<- JR.call l_stringBuffer "append_1" #[(JV.str "/")])
    let _ := (<- JR.call l_stringBuffer "appendlong_1" #[(<- JR.sub (<- JR.call (<- JR.callStatic "Runtime" "getRuntime_0" #[]) "maxMemory_0" #[]) l_memoryUsed)])
    return (<- JR.call l_stringBuffer "toString_0" #[])


def jinit_0 (this : JV) (jargs : Array JV) : JM JV := do
    let _ <- JR.superInit "Object" this #[]
    let _ <- jfields this
    pure this

initialize JR.registerClass {
    name := "Memory",
    javaName := "org.allbinary.system.Memory",
    super := "Object",
    interfaces := #[],
    isInterface := false,
    fields := #[],
    statics := #[],
    methods := #[
        ("getInfo_0", #[], true, m_getInfo_0), 
        ("jinit_0", #[], false, jinit_0)],
    fieldInit := jfields,
    clinit := jclinit }

end jclass_Memory


