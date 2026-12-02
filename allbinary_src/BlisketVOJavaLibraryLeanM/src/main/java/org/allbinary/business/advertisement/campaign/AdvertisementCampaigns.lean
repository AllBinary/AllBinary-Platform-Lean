-- Generated Code Do Not Modify
-- package org.allbinary.business.advertisement.campaign
import AllBinaryJava
set_option linter.unusedVariables false
set_option maxHeartbeats 0
set_option maxRecDepth 20000


namespace jclass_AdvertisementCampaigns

def jfields (this : JV) : JM JV := do
    pure JV.null

def jclinit : JM JV := do
    pure JV.null


def m_add_1 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_advertisementInterface : JV := (JR.arg jargs 0)
    let _ := (<- JR.call (<- JR.getField this "advertisementsVector") "add_1" #[l_advertisementInterface])
    pure JV.null


def m_get_1 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_index : JV := (JR.asI (JR.arg jargs 0))
    return (<- JR.call (<- JR.getField this "advertisementsVector") "get_1" #[l_index])


def m_size_0 (this : JV) (jargs : Array JV) : JM JV := do
    return (JR.asI (<- JR.call (<- JR.getField this "advertisementsVector") "size_0" #[]))


def m_isEnabled_0 (this : JV) (jargs : Array JV) : JM JV := do
    return (JV.bool true)


def m_search_1 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_advertisementSearchInterface : JV := (JR.arg jargs 0)
    return JV.null


def jinit_1 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_vector : JV := (JR.arg jargs 0)
    let _ <- JR.superInit "Object" this #[]
    let _ <- jfields this
    JR.setField this "advertisementsVector" (<- JR.getField this "advertisementsVector")
    pure this

initialize JR.registerClass {
    name := "AdvertisementCampaigns",
    javaName := "org.allbinary.business.advertisement.campaign.AdvertisementCampaigns",
    super := "Object",
    interfaces := #["AdvertisementCampaignsInterface"],
    isInterface := false,
    fields := #[("advertisementsVector", JV.null)],
    statics := #[],
    methods := #[
        ("add_1", #["AdvertisementInterface"], false, m_add_1), 
        ("get_1", #["int"], false, m_get_1), 
        ("size_0", #[], false, m_size_0), 
        ("isEnabled_0", #[], false, m_isEnabled_0), 
        ("search_1", #["AdvertisementSearchInterface"], false, m_search_1), 
        ("jinit_1", #["BasicArrayList"], false, jinit_1)],
    fieldInit := jfields,
    clinit := jclinit }

end jclass_AdvertisementCampaigns


