-- Generated Code Do Not Modify
-- package org.allbinary.logic.communication.java.vm.stats
import AllBinaryJava
set_option linter.unusedVariables false
set_option maxHeartbeats 0
set_option maxRecDepth 20000


namespace jclass_JvmStatistics

def jfields (this : JV) : JM JV := do
    pure JV.null

def jclinit : JM JV := do
    pure JV.null


def m_getFreeMemoryBytes_0 (this : JV) (jargs : Array JV) : JM JV := do
    return (JR.asJ (<- JR.call (<- JR.getField this "runtime") "freeMemory_0" #[]))


def m_getFreeMemoryKilobytes_0 (this : JV) (jargs : Array JV) : JM JV := do
    return (JR.asJ (<- JR.div (<- JR.call this "getFreeMemoryBytes_0" #[]) (JV.long 1024)))


def m_getFreeMemoryMegabytes_0 (this : JV) (jargs : Array JV) : JM JV := do
    return (JR.asJ (<- JR.div (<- JR.call this "getFreeMemoryKilobytes_0" #[]) (JV.long 1024)))


def m_getMaxMemoryBytes_0 (this : JV) (jargs : Array JV) : JM JV := do
    return (JR.asJ (<- JR.call (<- JR.getField this "runtime") "maxMemory_0" #[]))


def m_getMaxMemoryKilobytes_0 (this : JV) (jargs : Array JV) : JM JV := do
    return (JR.asJ (<- JR.div (<- JR.call this "getMaxMemoryBytes_0" #[]) (JV.long 1024)))


def m_getMaxMemoryMegabytes_0 (this : JV) (jargs : Array JV) : JM JV := do
    return (JR.asJ (<- JR.div (<- JR.call this "getMaxMemoryKilobytes_0" #[]) (JV.long 1024)))


def m_getTotalMemoryBytes_0 (this : JV) (jargs : Array JV) : JM JV := do
    return (JR.asJ (<- JR.call (<- JR.getField this "runtime") "totalMemory_0" #[]))


def m_getTotalMemoryKilobytes_0 (this : JV) (jargs : Array JV) : JM JV := do
    return (JR.asJ (<- JR.div (<- JR.call this "getTotalMemoryBytes_0" #[]) (JV.long 1024)))


def m_getTotalMemoryMegabytes_0 (this : JV) (jargs : Array JV) : JM JV := do
    return (JR.asJ (<- JR.div (<- JR.call this "getTotalMemoryKilobytes_0" #[]) (JV.long 1024)))


def m_getFreeMemoryBytesLong_0 (this : JV) (jargs : Array JV) : JM JV := do
    return (<- JR.new "Long" #[(<- JR.call this "getFreeMemoryBytes_0" #[])])


def m_getFreeMemoryKilobytesLong_0 (this : JV) (jargs : Array JV) : JM JV := do
    return (<- JR.new "Long" #[(<- JR.call this "getFreeMemoryKilobytes_0" #[])])


def m_getFreeMemoryMegabytesLong_0 (this : JV) (jargs : Array JV) : JM JV := do
    return (<- JR.new "Long" #[(<- JR.call this "getFreeMemoryMegabytes_0" #[])])


def m_getMaxMemoryBytesLong_0 (this : JV) (jargs : Array JV) : JM JV := do
    return (<- JR.new "Long" #[(<- JR.call this "getMaxMemoryBytes_0" #[])])


def m_getMaxMemoryKilobytesLong_0 (this : JV) (jargs : Array JV) : JM JV := do
    return (<- JR.new "Long" #[(<- JR.call this "getMaxMemoryKilobytes_0" #[])])


def m_getMaxMemoryMegabytesLong_0 (this : JV) (jargs : Array JV) : JM JV := do
    return (<- JR.new "Long" #[(<- JR.call this "getMaxMemoryMegabytes_0" #[])])


def m_getTotalMemoryBytesLong_0 (this : JV) (jargs : Array JV) : JM JV := do
    return (<- JR.new "Long" #[(<- JR.call this "getTotalMemoryBytes_0" #[])])


def m_getTotalMemoryKilobytesLong_0 (this : JV) (jargs : Array JV) : JM JV := do
    return (<- JR.new "Long" #[(<- JR.call this "getTotalMemoryKilobytes_0" #[])])


def m_getTotalMemoryMegabytesLong_0 (this : JV) (jargs : Array JV) : JM JV := do
    return (<- JR.new "Long" #[(<- JR.call this "getTotalMemoryMegabytes_0" #[])])


def m_getFreeMemoryBytesString_0 (this : JV) (jargs : Array JV) : JM JV := do
    return (<- JR.call (<- JR.call this "getFreeMemoryBytesLong_0" #[]) "toString_0" #[])


def m_getFreeMemoryKilobytesString_0 (this : JV) (jargs : Array JV) : JM JV := do
    return (<- JR.call (<- JR.call this "getFreeMemoryKilobytesLong_0" #[]) "toString_0" #[])


def m_getFreeMemoryMegabytesString_0 (this : JV) (jargs : Array JV) : JM JV := do
    return (<- JR.call (<- JR.call this "getFreeMemoryMegabytesLong_0" #[]) "toString_0" #[])


def m_getMaxMemoryBytesString_0 (this : JV) (jargs : Array JV) : JM JV := do
    return (<- JR.call (<- JR.call this "getMaxMemoryBytesLong_0" #[]) "toString_0" #[])


def m_getMaxMemoryKilobytesString_0 (this : JV) (jargs : Array JV) : JM JV := do
    return (<- JR.call (<- JR.call this "getMaxMemoryKilobytesLong_0" #[]) "toString_0" #[])


def m_getMaxMemoryMegabytesString_0 (this : JV) (jargs : Array JV) : JM JV := do
    return (<- JR.call (<- JR.call this "getMaxMemoryMegabytesLong_0" #[]) "toString_0" #[])


def m_getTotalMemoryBytesString_0 (this : JV) (jargs : Array JV) : JM JV := do
    return (<- JR.call (<- JR.call this "getTotalMemoryBytesLong_0" #[]) "toString_0" #[])


def m_getTotalMemoryKilobytesString_0 (this : JV) (jargs : Array JV) : JM JV := do
    return (<- JR.call (<- JR.call this "getTotalMemoryKilobytesLong_0" #[]) "toString_0" #[])


def m_getTotalMemoryMegabytesString_0 (this : JV) (jargs : Array JV) : JM JV := do
    return (<- JR.call (<- JR.call this "getTotalMemoryMegabytesLong_0" #[]) "toString_0" #[])


def m_getNumberOfThreads_0 (this : JV) (jargs : Array JV) : JM JV := do
    return (JR.asJ (JR.toJ (<- JR.callStatic "Thread" "activeCount_0" #[])))


def m_getNumberOfThreadsLong_0 (this : JV) (jargs : Array JV) : JM JV := do
    return (<- JR.new "Long" #[(<- JR.call this "getNumberOfThreads_0" #[])])


def m_getNumberOfThreadsString_0 (this : JV) (jargs : Array JV) : JM JV := do
    return (<- JR.call (<- JR.call this "getNumberOfThreadsLong_0" #[]) "toString_0" #[])


def m_collectGarbage_0 (this : JV) (jargs : Array JV) : JM JV := do
    let _ := (<- JR.call (<- JR.getField this "runtime") "gc_0" #[])
    pure JV.null


def jinit_0 (this : JV) (jargs : Array JV) : JM JV := do
    let _ <- JR.superInit "Object" this #[]
    let _ <- jfields this
    JR.setField this "runtime" (<- JR.callStatic "Runtime" "getRuntime_0" #[])
    pure this

initialize JR.registerClass {
    name := "JvmStatistics",
    javaName := "org.allbinary.logic.communication.java.vm.stats.JvmStatistics",
    super := "Object",
    interfaces := #[],
    isInterface := false,
    fields := #[("runtime", JV.null)],
    statics := #[],
    methods := #[
        ("getFreeMemoryBytes_0", #[], false, m_getFreeMemoryBytes_0), 
        ("getFreeMemoryKilobytes_0", #[], false, m_getFreeMemoryKilobytes_0), 
        ("getFreeMemoryMegabytes_0", #[], false, m_getFreeMemoryMegabytes_0), 
        ("getMaxMemoryBytes_0", #[], false, m_getMaxMemoryBytes_0), 
        ("getMaxMemoryKilobytes_0", #[], false, m_getMaxMemoryKilobytes_0), 
        ("getMaxMemoryMegabytes_0", #[], false, m_getMaxMemoryMegabytes_0), 
        ("getTotalMemoryBytes_0", #[], false, m_getTotalMemoryBytes_0), 
        ("getTotalMemoryKilobytes_0", #[], false, m_getTotalMemoryKilobytes_0), 
        ("getTotalMemoryMegabytes_0", #[], false, m_getTotalMemoryMegabytes_0), 
        ("getFreeMemoryBytesLong_0", #[], false, m_getFreeMemoryBytesLong_0), 
        ("getFreeMemoryKilobytesLong_0", #[], false, m_getFreeMemoryKilobytesLong_0), 
        ("getFreeMemoryMegabytesLong_0", #[], false, m_getFreeMemoryMegabytesLong_0), 
        ("getMaxMemoryBytesLong_0", #[], false, m_getMaxMemoryBytesLong_0), 
        ("getMaxMemoryKilobytesLong_0", #[], false, m_getMaxMemoryKilobytesLong_0), 
        ("getMaxMemoryMegabytesLong_0", #[], false, m_getMaxMemoryMegabytesLong_0), 
        ("getTotalMemoryBytesLong_0", #[], false, m_getTotalMemoryBytesLong_0), 
        ("getTotalMemoryKilobytesLong_0", #[], false, m_getTotalMemoryKilobytesLong_0), 
        ("getTotalMemoryMegabytesLong_0", #[], false, m_getTotalMemoryMegabytesLong_0), 
        ("getFreeMemoryBytesString_0", #[], false, m_getFreeMemoryBytesString_0), 
        ("getFreeMemoryKilobytesString_0", #[], false, m_getFreeMemoryKilobytesString_0), 
        ("getFreeMemoryMegabytesString_0", #[], false, m_getFreeMemoryMegabytesString_0), 
        ("getMaxMemoryBytesString_0", #[], false, m_getMaxMemoryBytesString_0), 
        ("getMaxMemoryKilobytesString_0", #[], false, m_getMaxMemoryKilobytesString_0), 
        ("getMaxMemoryMegabytesString_0", #[], false, m_getMaxMemoryMegabytesString_0), 
        ("getTotalMemoryBytesString_0", #[], false, m_getTotalMemoryBytesString_0), 
        ("getTotalMemoryKilobytesString_0", #[], false, m_getTotalMemoryKilobytesString_0), 
        ("getTotalMemoryMegabytesString_0", #[], false, m_getTotalMemoryMegabytesString_0), 
        ("getNumberOfThreads_0", #[], false, m_getNumberOfThreads_0), 
        ("getNumberOfThreadsLong_0", #[], false, m_getNumberOfThreadsLong_0), 
        ("getNumberOfThreadsString_0", #[], false, m_getNumberOfThreadsString_0), 
        ("collectGarbage_0", #[], false, m_collectGarbage_0), 
        ("jinit_0", #[], false, jinit_0)],
    fieldInit := jfields,
    clinit := jclinit }

end jclass_JvmStatistics


