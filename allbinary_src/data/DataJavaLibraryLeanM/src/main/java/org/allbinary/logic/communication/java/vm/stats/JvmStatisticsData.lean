-- Generated Code Do Not Modify
-- package org.allbinary.logic.communication.java.vm.stats
import AllBinaryJava
set_option linter.unusedVariables false
set_option maxHeartbeats 0
set_option maxRecDepth 20000


namespace jclass_JvmStatisticsData

def jfields (this : JV) : JM JV := do
    pure JV.null

def jclinit : JM JV := do
    JR.setStatic "JvmStatisticsData" "NAME" (<- JR.concat (<- JR.getStatic "JvmStatisticsData" "JVM_STATISTICS") (JV.str "NAME"))
    JR.setStatic "JvmStatisticsData" "TOTAL_MEMORY_BYTES" (<- JR.concat (<- JR.getStatic "JvmStatisticsData" "JVM_STATISTICS") (JV.str "TOTAL_MEMORY_BYTES"))
    JR.setStatic "JvmStatisticsData" "TOTAL_MEMORY_KILOBYTES" (<- JR.concat (<- JR.getStatic "JvmStatisticsData" "JVM_STATISTICS") (JV.str "TOTAL_MEMORY_KILOBYTES"))
    JR.setStatic "JvmStatisticsData" "TOTAL_MEMORY_MEGABYTES" (<- JR.concat (<- JR.getStatic "JvmStatisticsData" "JVM_STATISTICS") (JV.str "TOTAL_MEMORY_MEGABYTES"))
    JR.setStatic "JvmStatisticsData" "FREE_MEMORY_BYTES" (<- JR.concat (<- JR.getStatic "JvmStatisticsData" "JVM_STATISTICS") (JV.str "FREE_MEMORY_BYTES"))
    JR.setStatic "JvmStatisticsData" "FREE_MEMORY_KILOBYTES" (<- JR.concat (<- JR.getStatic "JvmStatisticsData" "JVM_STATISTICS") (JV.str "FREE_MEMORY_KILOBYTES"))
    JR.setStatic "JvmStatisticsData" "FREE_MEMORY_MEGABYTES" (<- JR.concat (<- JR.getStatic "JvmStatisticsData" "JVM_STATISTICS") (JV.str "FREE_MEMORY_MEGABYTES"))
    JR.setStatic "JvmStatisticsData" "MAX_MEMORY_BYTES" (<- JR.concat (<- JR.getStatic "JvmStatisticsData" "JVM_STATISTICS") (JV.str "MAX_MEMORY_BYTES"))
    JR.setStatic "JvmStatisticsData" "MAX_MEMORY_KILOBYTES" (<- JR.concat (<- JR.getStatic "JvmStatisticsData" "JVM_STATISTICS") (JV.str "MAX_MEMORY_KILOBYTES"))
    JR.setStatic "JvmStatisticsData" "MAX_MEMORY_MEGABYTES" (<- JR.concat (<- JR.getStatic "JvmStatisticsData" "JVM_STATISTICS") (JV.str "MAX_MEMORY_MEGABYTES"))
    JR.setStatic "JvmStatisticsData" "NUMBER_OF_THREADS" (<- JR.concat (<- JR.getStatic "JvmStatisticsData" "JVM_STATISTICS") (JV.str "NUMBER_OF_THREADS"))
    pure JV.null


def jinit_0 (this : JV) (jargs : Array JV) : JM JV := do
    let _ <- JR.superInit "Object" this #[]
    let _ <- jfields this
    pure this

initialize JR.registerClass {
    name := "JvmStatisticsData",
    javaName := "org.allbinary.logic.communication.java.vm.stats.JvmStatisticsData",
    super := "Object",
    interfaces := #[],
    isInterface := false,
    fields := #[],
    statics := #[("JVM_STATISTICS", (JV.str "JVM_STATISTICS_")), ("NAME", JV.null), ("TOTAL_MEMORY_BYTES", JV.null), ("TOTAL_MEMORY_KILOBYTES", JV.null), ("TOTAL_MEMORY_MEGABYTES", JV.null), ("FREE_MEMORY_BYTES", JV.null), ("FREE_MEMORY_KILOBYTES", JV.null), ("FREE_MEMORY_MEGABYTES", JV.null), ("MAX_MEMORY_BYTES", JV.null), ("MAX_MEMORY_KILOBYTES", JV.null), ("MAX_MEMORY_MEGABYTES", JV.null), ("NUMBER_OF_THREADS", JV.null)],
    methods := #[
        ("jinit_0", #[], false, jinit_0)],
    fieldInit := jfields,
    clinit := jclinit }

end jclass_JvmStatisticsData


