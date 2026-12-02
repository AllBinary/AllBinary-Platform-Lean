-- Generated Code Do Not Modify
-- package org.allbinary.business.user.modules.admin.store.order.adjust
import AllBinaryJava
set_option linter.unusedVariables false
set_option maxHeartbeats 0
set_option maxRecDepth 20000


namespace jclass_AdjustOrderStoreAdminUserFactory

def jfields (this : JV) : JM JV := do
    pure JV.null

def jclinit : JM JV := do
    pure JV.null


def m_getInstance_0 (this : JV) (jargs : Array JV) : JM JV := do
    return (<- JR.new "AdjustOrderStoreAdminUser" #[])


def m_getInstance_1 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_hashMap : JV := (JR.arg jargs 0)
    return (<- JR.new "AdjustOrderStoreAdminUser" #[l_hashMap])


def jinit_0 (this : JV) (jargs : Array JV) : JM JV := do
    let _ <- JR.superInit "Object" this #[]
    let _ <- jfields this
    pure this

initialize JR.registerClass {
    name := "AdjustOrderStoreAdminUserFactory",
    javaName := "org.allbinary.business.user.modules.admin.store.order.adjust.AdjustOrderStoreAdminUserFactory",
    super := "Object",
    interfaces := #["UserFactoryInterface"],
    isInterface := false,
    fields := #[],
    statics := #[],
    methods := #[
        ("getInstance_0", #[], false, m_getInstance_0), 
        ("getInstance_1", #["HashMap"], false, m_getInstance_1), 
        ("jinit_0", #[], false, jinit_0)],
    fieldInit := jfields,
    clinit := jclinit }

end jclass_AdjustOrderStoreAdminUserFactory


