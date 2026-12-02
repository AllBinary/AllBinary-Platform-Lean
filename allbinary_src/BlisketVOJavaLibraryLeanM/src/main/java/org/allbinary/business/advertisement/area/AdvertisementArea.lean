-- Generated Code Do Not Modify
-- package org.allbinary.business.advertisement.area
import AllBinaryJava
set_option linter.unusedVariables false
set_option maxHeartbeats 0
set_option maxRecDepth 20000


namespace jclass_AdvertisementArea

def jfields (this : JV) : JM JV := do
    pure JV.null

def jclinit : JM JV := do
    pure JV.null


def m_getName_0 (this : JV) (jargs : Array JV) : JM JV := do
    return (<- JR.getField this "name")


def m_getStoreName_0 (this : JV) (jargs : Array JV) : JM JV := do
    return (<- JR.getField this "storeName")


def m_getDescription_0 (this : JV) (jargs : Array JV) : JM JV := do
    return (<- JR.getField this "description")


def m_getConstraints_0 (this : JV) (jargs : Array JV) : JM JV := do
    return (<- JR.getField this "advertisementAreaConstraintsInterface")


def m_getCampaign_0 (this : JV) (jargs : Array JV) : JM JV := do
    return (<- JR.getField this "campaign")


def m_setName_1 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_name : JV := (JR.arg jargs 0)
    JR.setField this "name" l_name
    pure JV.null


def m_setStoreName_1 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_storeName : JV := (JR.arg jargs 0)
    JR.setField this "storeName" l_storeName
    pure JV.null


def m_setDescription_1 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_description : JV := (JR.arg jargs 0)
    JR.setField this "description" l_description
    pure JV.null


def m_setConstraints_1 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_advertisementConstraintsInterface : JV := (JR.arg jargs 0)
    JR.setField this "advertisementAreaConstraintsInterface" (<- JR.getField this "advertisementAreaConstraintsInterface")
    pure JV.null


def m_setCampaign_1 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_campaign : JV := (JR.arg jargs 0)
    JR.setField this "campaign" l_campaign
    pure JV.null


def jinit_1 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_hashMap : JV := (JR.arg jargs 0)
    let _ <- JR.superInit "Object" this #[]
    let _ <- jfields this
    JR.setField this "name" (<- JR.call l_hashMap "get_1" #[(<- JR.getField (<- JR.callStatic "AdvertisementAreaData" "getInstance_0" #[]) "NAME")])
    JR.setField this "storeName" (<- JR.call l_hashMap "get_1" #[(<- JR.getField (<- JR.callStatic "StoreFrontData" "getInstance_0" #[]) "NAME")])
    JR.setField this "description" (<- JR.call l_hashMap "get_1" #[(<- JR.getField (<- JR.callStatic "AdvertisementAreaData" "getInstance_0" #[]) "DESCRIPTION")])
    let mut l_constraintsDomString : JV := (<- JR.call l_hashMap "get_1" #[(<- JR.getField (<- JR.callStatic "AdvertisementAreaData" "getInstance_0" #[]) "CONSTRAINTS")])
    let mut l_document : JV := (<- JR.callStatic "DomDocumentHelper" "create_1" #[l_constraintsDomString])
    JR.setField this "advertisementAreaConstraintsInterface" (<- JR.new "AdvertisementAreaConstraints" #[l_document])
    JR.setField this "campaign" (<- JR.call l_hashMap "get_1" #[(<- JR.getField (<- JR.callStatic "AdvertisementCampaignData" "getInstance_0" #[]) "NAME")])
    pure this

initialize JR.registerClass {
    name := "AdvertisementArea",
    javaName := "org.allbinary.business.advertisement.area.AdvertisementArea",
    super := "Object",
    interfaces := #["AdvertisementAreaInterface"],
    isInterface := false,
    fields := #[("name", JV.null), ("storeName", JV.null), ("description", JV.null), ("advertisementAreaConstraintsInterface", JV.null), ("campaign", JV.null)],
    statics := #[],
    methods := #[
        ("getName_0", #[], false, m_getName_0), 
        ("getStoreName_0", #[], false, m_getStoreName_0), 
        ("getDescription_0", #[], false, m_getDescription_0), 
        ("getConstraints_0", #[], false, m_getConstraints_0), 
        ("getCampaign_0", #[], false, m_getCampaign_0), 
        ("setName_1", #["String"], false, m_setName_1), 
        ("setStoreName_1", #["String"], false, m_setStoreName_1), 
        ("setDescription_1", #["String"], false, m_setDescription_1), 
        ("setConstraints_1", #["AdvertisementAreaConstraintsInterface"], false, m_setConstraints_1), 
        ("setCampaign_1", #["String"], false, m_setCampaign_1), 
        ("jinit_1", #["HashMap"], false, jinit_1)],
    fieldInit := jfields,
    clinit := jclinit }

end jclass_AdvertisementArea


