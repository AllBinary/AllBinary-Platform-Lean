-- Generated Code Do Not Modify
-- package org.allbinary.business.advertisement.campaign
import AllBinaryJava
set_option linter.unusedVariables false
set_option maxHeartbeats 0
set_option maxRecDepth 20000


namespace jclass_AdvertisementCampaignData

def jfields (this : JV) : JM JV := do
    JR.setField this "NAME" (JV.str "ADVERTISEMENTCAMPAIGN_NAME")
    JR.setField this "DESCRIPTION" (JV.str "ADVERTISEMENTCAMPAIGN_DESCRIPTION")
    JR.setField this "CONFIG" (JV.str "ADVERTISEMENTCAMPAIGN_CONFIG")
    pure JV.null

def jclinit : JM JV := do
    JR.setStatic "AdvertisementCampaignData" "instance" (<- JR.new "AdvertisementCampaignData" #[])
    pure JV.null


def m_getInstance_0 (this : JV) (jargs : Array JV) : JM JV := do
    return (<- JR.getStatic "AdvertisementCampaignData" "instance")


def jinit_0 (this : JV) (jargs : Array JV) : JM JV := do
    let _ <- JR.superInit "Object" this #[]
    let _ <- jfields this
    pure this

initialize JR.registerClass {
    name := "AdvertisementCampaignData",
    javaName := "org.allbinary.business.advertisement.campaign.AdvertisementCampaignData",
    super := "Object",
    interfaces := #[],
    isInterface := false,
    fields := #[("NAME", JV.null), ("DESCRIPTION", JV.null), ("CONFIG", JV.null)],
    statics := #[("instance", JV.null)],
    methods := #[
        ("getInstance_0", #[], true, m_getInstance_0), 
        ("jinit_0", #[], false, jinit_0)],
    fieldInit := jfields,
    clinit := jclinit }

end jclass_AdvertisementCampaignData


