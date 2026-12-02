-- Generated Code Do Not Modify
-- package org.allbinary.business.advertisement.product
import AllBinaryJava
set_option linter.unusedVariables false
set_option maxHeartbeats 0
set_option maxRecDepth 20000


namespace jclass_AdvertisementProduct

def jfields (this : JV) : JM JV := do
    pure JV.null

def jclinit : JM JV := do
    pure JV.null


def m_getType_0 (this : JV) (jargs : Array JV) : JM JV := do
    return (<- JR.getField this "type")


def m_getLink_0 (this : JV) (jargs : Array JV) : JM JV := do
    return (<- JR.getField this "link")


def m_getNumber_0 (this : JV) (jargs : Array JV) : JM JV := do
    return (JR.asI (<- JR.getField this "number"))


def m_getTwoDimensionalConstraint_0 (this : JV) (jargs : Array JV) : JM JV := do
    return (<- JR.getField this "constraint")


def jinit_0 (this : JV) (jargs : Array JV) : JM JV := do
    let _ <- JR.superInit "Object" this #[]
    let _ <- jfields this
    pure this

initialize JR.registerClass {
    name := "AdvertisementProduct",
    javaName := "org.allbinary.business.advertisement.product.AdvertisementProduct",
    super := "Object",
    interfaces := #["AdvertisementProductInterface"],
    isInterface := false,
    fields := #[("type", JV.null), ("link", JV.null), ("number", (JV.int 0)), ("constraint", JV.null)],
    statics := #[],
    methods := #[
        ("getType_0", #[], false, m_getType_0), 
        ("getLink_0", #[], false, m_getLink_0), 
        ("getNumber_0", #[], false, m_getNumber_0), 
        ("getTwoDimensionalConstraint_0", #[], false, m_getTwoDimensionalConstraint_0), 
        ("jinit_0", #[], false, jinit_0)],
    fieldInit := jfields,
    clinit := jclinit }

end jclass_AdvertisementProduct


