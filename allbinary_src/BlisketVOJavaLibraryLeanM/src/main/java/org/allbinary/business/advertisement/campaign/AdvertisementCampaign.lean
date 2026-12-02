-- Generated Code Do Not Modify
-- package org.allbinary.business.advertisement.campaign
import AllBinaryJava
set_option linter.unusedVariables false
set_option maxHeartbeats 0
set_option maxRecDepth 20000


namespace jclass_AdvertisementCampaign

def jfields (this : JV) : JM JV := do
    pure JV.null

def jclinit : JM JV := do
    pure JV.null


def m_getComponent_0 (this : JV) (jargs : Array JV) : JM JV := do
    return JV.null


def m_getName_0 (this : JV) (jargs : Array JV) : JM JV := do
    return (<- JR.call (<- JR.getField this "hashMap") "get_1" #[(<- JR.getField (<- JR.callStatic "AdvertisementCampaignData" "getInstance_0" #[]) "NAME")])


def m_setComponentName_1 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_name : JV := (JR.arg jargs 0)
    let _ := (<- JR.call (<- JR.getField this "hashMap") "put_2" #[(<- JR.getStatic "DynamicObjectData" "NAME"), l_name])
    pure JV.null


def m_setName_1 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_name : JV := (JR.arg jargs 0)
    let _ := (<- JR.call (<- JR.getField this "hashMap") "put_2" #[(<- JR.getField (<- JR.callStatic "AdvertisementCampaignData" "getInstance_0" #[]) "NAME"), l_name])
    pure JV.null


def m_search_1 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_advertisementSearchInterface : JV := (JR.arg jargs 0)
    return JV.null


def jinit_1 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_hashMap : JV := (JR.arg jargs 0)
    let _ <- JR.superInit "Object" this #[]
    let _ <- jfields this
    JR.setField this "hashMap" l_hashMap
    pure this

initialize JR.registerClass {
    name := "AdvertisementCampaign",
    javaName := "org.allbinary.business.advertisement.campaign.AdvertisementCampaign",
    super := "Object",
    interfaces := #["AdvertisementCampaignInterface"],
    isInterface := false,
    fields := #[("hashMap", JV.null)],
    statics := #[],
    methods := #[
        ("getComponent_0", #[], false, m_getComponent_0), 
        ("getName_0", #[], false, m_getName_0), 
        ("setComponentName_1", #["String"], false, m_setComponentName_1), 
        ("setName_1", #["String"], false, m_setName_1), 
        ("search_1", #["AdvertisementSearchInterface"], false, m_search_1), 
        ("jinit_1", #["HashMap"], false, jinit_1)],
    fieldInit := jfields,
    clinit := jclinit }

end jclass_AdvertisementCampaign


