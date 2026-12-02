-- Generated Code Do Not Modify
-- package org.allbinary.business.context.modules.storefront
import AllBinaryJava
set_option linter.unusedVariables false
set_option maxHeartbeats 0
set_option maxRecDepth 20000


namespace jclass_StoreFrontsData

def jfields (this : JV) : JM JV := do
    JR.setField this "TYPE" (JV.str "STOREFRONTS_TYPE")
    JR.setField this "RETAIL" (JV.str "STOREFRONTS_RETAIL")
    JR.setField this "SUBSCRIPTION" (JV.str "STOREFRONTS_SUBSCRIPTION")
    JR.setField this "AUCTION" (JV.str "STOREFRONTS_AUCTION")
    JR.setField this "NEWS" (JV.str "STOREFRONTS_NEWS")
    JR.setField this "BLOG" (JV.str "STOREFRONTS_BLOG")
    JR.setField this "FORUM" (JV.str "STOREFRONTS_FORUM")
    pure JV.null

def jclinit : JM JV := do
    JR.setStatic "StoreFrontsData" "instance" (<- JR.new "StoreFrontsData" #[])
    pure JV.null


def m_getInstance_0 (this : JV) (jargs : Array JV) : JM JV := do
    return (<- JR.getStatic "StoreFrontsData" "instance")


def jinit_0 (this : JV) (jargs : Array JV) : JM JV := do
    let _ <- JR.superInit "Object" this #[]
    let _ <- jfields this
    pure this

initialize JR.registerClass {
    name := "StoreFrontsData",
    javaName := "org.allbinary.business.context.modules.storefront.StoreFrontsData",
    super := "Object",
    interfaces := #[],
    isInterface := false,
    fields := #[("TYPE", JV.null), ("RETAIL", JV.null), ("SUBSCRIPTION", JV.null), ("AUCTION", JV.null), ("NEWS", JV.null), ("BLOG", JV.null), ("FORUM", JV.null)],
    statics := #[("instance", JV.null)],
    methods := #[
        ("getInstance_0", #[], true, m_getInstance_0), 
        ("jinit_0", #[], false, jinit_0)],
    fieldInit := jfields,
    clinit := jclinit }

end jclass_StoreFrontsData


