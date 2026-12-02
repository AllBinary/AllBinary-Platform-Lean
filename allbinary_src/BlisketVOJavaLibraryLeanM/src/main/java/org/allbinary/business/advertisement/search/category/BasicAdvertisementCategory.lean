-- Generated Code Do Not Modify
-- package org.allbinary.business.advertisement.search.category
import AllBinaryJava
set_option linter.unusedVariables false
set_option maxHeartbeats 0
set_option maxRecDepth 20000


namespace jclass_BasicAdvertisementCategory

def jfields (this : JV) : JM JV := do
    pure JV.null

def jclinit : JM JV := do
    pure JV.null


def m_toString_0 (this : JV) (jargs : Array JV) : JM JV := do
    return (<- JR.getField this "categoryId")


def jinit_1 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_categoryId : JV := (JR.arg jargs 0)
    let _ <- JR.superInit "Object" this #[]
    let _ <- jfields this
    JR.setField this "categoryId" l_categoryId
    pure this

initialize JR.registerClass {
    name := "BasicAdvertisementCategory",
    javaName := "org.allbinary.business.advertisement.search.category.BasicAdvertisementCategory",
    super := "Object",
    interfaces := #["AdvertisementCategoryInterface"],
    isInterface := false,
    fields := #[("categoryId", JV.null)],
    statics := #[],
    methods := #[
        ("toString_0", #[], false, m_toString_0), 
        ("jinit_1", #["String"], false, jinit_1)],
    fieldInit := jfields,
    clinit := jclinit }

end jclass_BasicAdvertisementCategory


