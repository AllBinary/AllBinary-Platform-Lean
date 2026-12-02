-- Generated Code Do Not Modify
-- package org.allbinary.business.advertisement.search.website
import AllBinaryJava
set_option linter.unusedVariables false
set_option maxHeartbeats 0
set_option maxRecDepth 20000


namespace jclass_BasicAdvertisementWebsite

def jfields (this : JV) : JM JV := do
    pure JV.null

def jclinit : JM JV := do
    pure JV.null


def m_toString_0 (this : JV) (jargs : Array JV) : JM JV := do
    return (<- JR.getField this "websiteId")


def jinit_1 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_websiteId : JV := (JR.arg jargs 0)
    let _ <- JR.superInit "Object" this #[]
    let _ <- jfields this
    JR.setField this "websiteId" l_websiteId
    pure this

initialize JR.registerClass {
    name := "BasicAdvertisementWebsite",
    javaName := "org.allbinary.business.advertisement.search.website.BasicAdvertisementWebsite",
    super := "Object",
    interfaces := #["AdvertisementWebsiteInterface"],
    isInterface := false,
    fields := #[("websiteId", JV.null)],
    statics := #[],
    methods := #[
        ("toString_0", #[], false, m_toString_0), 
        ("jinit_1", #["String"], false, jinit_1)],
    fieldInit := jfields,
    clinit := jclinit }

end jclass_BasicAdvertisementWebsite


