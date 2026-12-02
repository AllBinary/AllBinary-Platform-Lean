-- Generated Code Do Not Modify
-- package org.allbinary.business.advertisement.thumbnail
import AllBinaryJava
set_option linter.unusedVariables false
set_option maxHeartbeats 0
set_option maxRecDepth 20000


namespace jclass_AdvertisementThumbnail

def jfields (this : JV) : JM JV := do
    pure JV.null

def jclinit : JM JV := do
    pure JV.null


def m_getFileName_0 (this : JV) (jargs : Array JV) : JM JV := do
    return (<- JR.getField this "imageFileName")


def m_getUrl_0 (this : JV) (jargs : Array JV) : JM JV := do
    return (<- JR.getField this "imageUrl")


def m_getTwoDimensionalConstraint_0 (this : JV) (jargs : Array JV) : JM JV := do
    return (<- JR.getField this "constraint")


def jinit_0 (this : JV) (jargs : Array JV) : JM JV := do
    let _ <- JR.superInit "Object" this #[]
    let _ <- jfields this
    pure this

initialize JR.registerClass {
    name := "AdvertisementThumbnail",
    javaName := "org.allbinary.business.advertisement.thumbnail.AdvertisementThumbnail",
    super := "Object",
    interfaces := #["AdvertisementThumbnailInterface"],
    isInterface := false,
    fields := #[("imageFileName", JV.null), ("imageUrl", JV.null), ("constraint", JV.null)],
    statics := #[],
    methods := #[
        ("getFileName_0", #[], false, m_getFileName_0), 
        ("getUrl_0", #[], false, m_getUrl_0), 
        ("getTwoDimensionalConstraint_0", #[], false, m_getTwoDimensionalConstraint_0), 
        ("jinit_0", #[], false, jinit_0)],
    fieldInit := jfields,
    clinit := jclinit }

end jclass_AdvertisementThumbnail


