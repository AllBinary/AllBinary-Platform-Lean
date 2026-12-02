-- Generated Code Do Not Modify
-- package org.allbinary.business.context.modules.storefront.statistics.advertisements
import AllBinaryJava
set_option linter.unusedVariables false
set_option maxHeartbeats 0
set_option maxRecDepth 20000


namespace jclass_StoreFrontAdvertisementsStatisticsData

def jfields (this : JV) : JM JV := do
    JR.setField this "NAME" (JV.str "STOREFRONT_ADVERTISEMENTS_STATISTICS_NAME")
    pure JV.null

def jclinit : JM JV := do
    JR.setStatic "StoreFrontAdvertisementsStatisticsData" "instance" (<- JR.new "StoreFrontAdvertisementsStatisticsData" #[])
    pure JV.null


def m_getInstance_0 (this : JV) (jargs : Array JV) : JM JV := do
    return (<- JR.getStatic "StoreFrontAdvertisementsStatisticsData" "instance")


def jinit_0 (this : JV) (jargs : Array JV) : JM JV := do
    let _ <- JR.superInit "Object" this #[]
    let _ <- jfields this
    pure this

initialize JR.registerClass {
    name := "StoreFrontAdvertisementsStatisticsData",
    javaName := "org.allbinary.business.context.modules.storefront.statistics.advertisements.StoreFrontAdvertisementsStatisticsData",
    super := "Object",
    interfaces := #[],
    isInterface := false,
    fields := #[("NAME", JV.null)],
    statics := #[("instance", JV.null)],
    methods := #[
        ("getInstance_0", #[], true, m_getInstance_0), 
        ("jinit_0", #[], false, jinit_0)],
    fieldInit := jfields,
    clinit := jclinit }

end jclass_StoreFrontAdvertisementsStatisticsData


