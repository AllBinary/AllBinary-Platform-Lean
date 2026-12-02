-- Generated Code Do Not Modify
-- package org.allbinary.logic.communication.java.vm.stats
import AllBinaryJava
set_option linter.unusedVariables false
set_option maxHeartbeats 0
set_option maxRecDepth 20000


namespace jclass_JvmStatisticsMapping

def jfields (this : JV) : JM JV := do
    pure JV.null

def jclinit : JM JV := do
    pure JV.null


def m_toHashMap_0 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_hashMap : JV := (<- JR.call (<- JR.callStatic "StdUtil" "getInstance_0" #[]) "createHashMap_0" #[])
    let _ := (<- JR.call l_hashMap "put_2" #[(<- JR.getStatic "JvmStatisticsData" "FREE_MEMORY_BYTES"), (<- JR.callInherited this "JvmStatisticsMapping" "getFreeMemoryBytesString_0" #[])])
    let _ := (<- JR.call l_hashMap "put_2" #[(<- JR.getStatic "JvmStatisticsData" "FREE_MEMORY_KILOBYTES"), (<- JR.callInherited this "JvmStatisticsMapping" "getFreeMemoryKilobytesString_0" #[])])
    let _ := (<- JR.call l_hashMap "put_2" #[(<- JR.getStatic "JvmStatisticsData" "FREE_MEMORY_MEGABYTES"), (<- JR.callInherited this "JvmStatisticsMapping" "getFreeMemoryMegabytesString_0" #[])])
    let _ := (<- JR.call l_hashMap "put_2" #[(<- JR.getStatic "JvmStatisticsData" "MAX_MEMORY_BYTES"), (<- JR.callInherited this "JvmStatisticsMapping" "getMaxMemoryBytesString_0" #[])])
    let _ := (<- JR.call l_hashMap "put_2" #[(<- JR.getStatic "JvmStatisticsData" "MAX_MEMORY_KILOBYTES"), (<- JR.callInherited this "JvmStatisticsMapping" "getMaxMemoryKilobytesString_0" #[])])
    let _ := (<- JR.call l_hashMap "put_2" #[(<- JR.getStatic "JvmStatisticsData" "MAX_MEMORY_MEGABYTES"), (<- JR.callInherited this "JvmStatisticsMapping" "getMaxMemoryMegabytesString_0" #[])])
    let _ := (<- JR.call l_hashMap "put_2" #[(<- JR.getStatic "JvmStatisticsData" "NUMBER_OF_THREADS"), (<- JR.callInherited this "JvmStatisticsMapping" "getNumberOfThreadsString_0" #[])])
    let _ := (<- JR.call l_hashMap "put_2" #[(<- JR.getStatic "JvmStatisticsData" "TOTAL_MEMORY_BYTES"), (<- JR.callInherited this "JvmStatisticsMapping" "getTotalMemoryBytesString_0" #[])])
    let _ := (<- JR.call l_hashMap "put_2" #[(<- JR.getStatic "JvmStatisticsData" "TOTAL_MEMORY_KILOBYTES"), (<- JR.callInherited this "JvmStatisticsMapping" "getTotalMemoryKilobytesString_0" #[])])
    let _ := (<- JR.call l_hashMap "put_2" #[(<- JR.getStatic "JvmStatisticsData" "TOTAL_MEMORY_MEGABYTES"), (<- JR.callInherited this "JvmStatisticsMapping" "getTotalMemoryMegabytesString_0" #[])])
    return l_hashMap


def m_getKey_0 (this : JV) (jargs : Array JV) : JM JV := do
    return (<- JR.getStatic "JvmStatisticsData" "NAME")


def m_toVector_0 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_vector : JV := (<- JR.new "BasicArrayListD" #[])
    let _ := (<- JR.call l_vector "add_1" #[(<- JR.callInherited this "JvmStatisticsMapping" "getFreeMemoryBytesString_0" #[])])
    let _ := (<- JR.call l_vector "add_1" #[(<- JR.callInherited this "JvmStatisticsMapping" "getFreeMemoryKilobytesString_0" #[])])
    let _ := (<- JR.call l_vector "add_1" #[(<- JR.callInherited this "JvmStatisticsMapping" "getFreeMemoryMegabytesString_0" #[])])
    let _ := (<- JR.call l_vector "add_1" #[(<- JR.callInherited this "JvmStatisticsMapping" "getMaxMemoryBytesString_0" #[])])
    let _ := (<- JR.call l_vector "add_1" #[(<- JR.callInherited this "JvmStatisticsMapping" "getMaxMemoryKilobytesString_0" #[])])
    let _ := (<- JR.call l_vector "add_1" #[(<- JR.callInherited this "JvmStatisticsMapping" "getMaxMemoryMegabytesString_0" #[])])
    let _ := (<- JR.call l_vector "add_1" #[(<- JR.callInherited this "JvmStatisticsMapping" "getNumberOfThreadsString_0" #[])])
    let _ := (<- JR.call l_vector "add_1" #[(<- JR.callInherited this "JvmStatisticsMapping" "getTotalMemoryBytesString_0" #[])])
    let _ := (<- JR.call l_vector "add_1" #[(<- JR.callInherited this "JvmStatisticsMapping" "getTotalMemoryKilobytesString_0" #[])])
    let _ := (<- JR.call l_vector "add_1" #[(<- JR.callInherited this "JvmStatisticsMapping" "getTotalMemoryMegabytesString_0" #[])])
    return l_vector


def jinit_0 (this : JV) (jargs : Array JV) : JM JV := do
    let _ <- JR.superInit "JvmStatistics" this #[]
    let _ <- jfields this
    pure this

initialize JR.registerClass {
    name := "JvmStatisticsMapping",
    javaName := "org.allbinary.logic.communication.java.vm.stats.JvmStatisticsMapping",
    super := "JvmStatistics",
    interfaces := #["TableMappingInterface"],
    isInterface := false,
    fields := #[],
    statics := #[],
    methods := #[
        ("toHashMap_0", #[], false, m_toHashMap_0), 
        ("getKey_0", #[], false, m_getKey_0), 
        ("toVector_0", #[], false, m_toVector_0), 
        ("jinit_0", #[], false, jinit_0)],
    fieldInit := jfields,
    clinit := jclinit }

end jclass_JvmStatisticsMapping


