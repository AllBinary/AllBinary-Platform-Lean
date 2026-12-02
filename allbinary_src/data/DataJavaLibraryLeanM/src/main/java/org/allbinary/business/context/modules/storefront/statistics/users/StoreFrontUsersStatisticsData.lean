-- Generated Code Do Not Modify
-- package org.allbinary.business.context.modules.storefront.statistics.users
import AllBinaryJava
set_option linter.unusedVariables false
set_option maxHeartbeats 0
set_option maxRecDepth 20000


namespace jclass_StoreFrontUsersStatisticsData

def jfields (this : JV) : JM JV := do
    JR.setField this "NAME" (JV.str "STOREFRONT_USERS_STATISTICS_NAME")
    JR.setField this "NUMBEROFUSERS" (JV.str "STOREFRONT_USERS_STATISTICS_NUMBER_OF_USERS")
    pure JV.null

def jclinit : JM JV := do
    JR.setStatic "StoreFrontUsersStatisticsData" "instance" (<- JR.new "StoreFrontUsersStatisticsData" #[])
    pure JV.null


def m_getInstance_0 (this : JV) (jargs : Array JV) : JM JV := do
    return (<- JR.getStatic "StoreFrontUsersStatisticsData" "instance")


def jinit_0 (this : JV) (jargs : Array JV) : JM JV := do
    let _ <- JR.superInit "Object" this #[]
    let _ <- jfields this
    pure this

initialize JR.registerClass {
    name := "StoreFrontUsersStatisticsData",
    javaName := "org.allbinary.business.context.modules.storefront.statistics.users.StoreFrontUsersStatisticsData",
    super := "Object",
    interfaces := #[],
    isInterface := false,
    fields := #[("NAME", JV.null), ("NUMBEROFUSERS", JV.null)],
    statics := #[("instance", JV.null)],
    methods := #[
        ("getInstance_0", #[], true, m_getInstance_0), 
        ("jinit_0", #[], false, jinit_0)],
    fieldInit := jfields,
    clinit := jclinit }

end jclass_StoreFrontUsersStatisticsData


