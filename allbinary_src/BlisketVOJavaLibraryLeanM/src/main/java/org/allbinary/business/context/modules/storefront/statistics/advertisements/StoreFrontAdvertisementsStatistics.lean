-- Generated Code Do Not Modify
-- package org.allbinary.business.context.modules.storefront.statistics.advertisements
import AllBinaryJava
set_option linter.unusedVariables false
set_option maxHeartbeats 0
set_option maxRecDepth 20000


namespace jclass_StoreFrontAdvertisementsStatistics

def jfields (this : JV) : JM JV := do
    pure JV.null

def jclinit : JM JV := do
    pure JV.null


def m_toHashMap_0 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_hashMap : JV := (<- JR.call (<- JR.callStatic "StdUtil" "getInstance_0" #[]) "createHashMap_0" #[])
    return l_hashMap


def m_toVector_0 (this : JV) (jargs : Array JV) : JM JV := do
    return JV.null


def m_getKey_0 (this : JV) (jargs : Array JV) : JM JV := do
    return JV.null


def jinit_1 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_storeFrontInterface : JV := (JR.arg jargs 0)
    let _ <- JR.superInit "Object" this #[]
    let _ <- jfields this
    pure this

initialize JR.registerClass {
    name := "StoreFrontAdvertisementsStatistics",
    javaName := "org.allbinary.business.context.modules.storefront.statistics.advertisements.StoreFrontAdvertisementsStatistics",
    super := "Object",
    interfaces := #["StoreFrontAdvertisementsStatisticsInterface"],
    isInterface := false,
    fields := #[],
    statics := #[],
    methods := #[
        ("toHashMap_0", #[], false, m_toHashMap_0), 
        ("toVector_0", #[], false, m_toVector_0), 
        ("getKey_0", #[], false, m_getKey_0), 
        ("jinit_1", #["StoreFrontInterface"], false, jinit_1)],
    fieldInit := jfields,
    clinit := jclinit }

end jclass_StoreFrontAdvertisementsStatistics


