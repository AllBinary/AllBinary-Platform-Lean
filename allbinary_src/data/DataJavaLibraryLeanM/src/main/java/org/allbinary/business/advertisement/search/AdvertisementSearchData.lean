-- Generated Code Do Not Modify
-- package org.allbinary.business.advertisement.search
import AllBinaryJava
set_option linter.unusedVariables false
set_option maxHeartbeats 0
set_option maxRecDepth 20000


namespace jclass_AdvertisementSearchData

def jfields (this : JV) : JM JV := do
    JR.setField this "TITLE" (JV.str "AFFILIATE_TITLE")
    JR.setField this "PRICE" (JV.str "AFFILIATE_PRICE")
    JR.setField this "RELEVANCY" (JV.str "AFFILIATE_RELEVANCY")
    JR.setField this "POPULARITY" (JV.str "AFFILIATE_POPULARITY")
    pure JV.null

def jclinit : JM JV := do
    JR.setStatic "AdvertisementSearchData" "instance" (<- JR.new "AdvertisementSearchData" #[])
    pure JV.null


def m_getInstance_0 (this : JV) (jargs : Array JV) : JM JV := do
    return (<- JR.getStatic "AdvertisementSearchData" "instance")


def jinit_0 (this : JV) (jargs : Array JV) : JM JV := do
    let _ <- JR.superInit "Object" this #[]
    let _ <- jfields this
    pure this

initialize JR.registerClass {
    name := "AdvertisementSearchData",
    javaName := "org.allbinary.business.advertisement.search.AdvertisementSearchData",
    super := "Object",
    interfaces := #[],
    isInterface := false,
    fields := #[("TITLE", JV.null), ("PRICE", JV.null), ("RELEVANCY", JV.null), ("POPULARITY", JV.null)],
    statics := #[("instance", JV.null)],
    methods := #[
        ("getInstance_0", #[], true, m_getInstance_0), 
        ("jinit_0", #[], false, jinit_0)],
    fieldInit := jfields,
    clinit := jclinit }

end jclass_AdvertisementSearchData


