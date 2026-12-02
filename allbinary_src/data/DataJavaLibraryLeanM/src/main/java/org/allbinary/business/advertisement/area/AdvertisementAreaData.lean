-- Generated Code Do Not Modify
-- package org.allbinary.business.advertisement.area
import AllBinaryJava
set_option linter.unusedVariables false
set_option maxHeartbeats 0
set_option maxRecDepth 20000


namespace jclass_AdvertisementAreaData

def jfields (this : JV) : JM JV := do
    JR.setField this "NAME" (JV.str "ADVERTISEMENT_NAME")
    JR.setField this "DESCRIPTION" (JV.str "ADVERTISEMENT_DESCRIPTION")
    JR.setField this "CONSTRAINTS" (JV.str "ADVERTISEMENT_CONSTRAINTS")
    pure JV.null

def jclinit : JM JV := do
    JR.setStatic "AdvertisementAreaData" "instance" (<- JR.new "AdvertisementAreaData" #[])
    pure JV.null


def m_getInstance_0 (this : JV) (jargs : Array JV) : JM JV := do
    return (<- JR.getStatic "AdvertisementAreaData" "instance")


def jinit_0 (this : JV) (jargs : Array JV) : JM JV := do
    let _ <- JR.superInit "Object" this #[]
    let _ <- jfields this
    pure this

initialize JR.registerClass {
    name := "AdvertisementAreaData",
    javaName := "org.allbinary.business.advertisement.area.AdvertisementAreaData",
    super := "Object",
    interfaces := #[],
    isInterface := false,
    fields := #[("NAME", JV.null), ("DESCRIPTION", JV.null), ("CONSTRAINTS", JV.null)],
    statics := #[("instance", JV.null)],
    methods := #[
        ("getInstance_0", #[], true, m_getInstance_0), 
        ("jinit_0", #[], false, jinit_0)],
    fieldInit := jfields,
    clinit := jclinit }

end jclass_AdvertisementAreaData


