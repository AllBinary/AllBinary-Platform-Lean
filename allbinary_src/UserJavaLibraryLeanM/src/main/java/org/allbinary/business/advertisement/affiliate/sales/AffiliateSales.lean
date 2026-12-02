-- Generated Code Do Not Modify
-- package org.allbinary.business.advertisement.affiliate.sales
import AllBinaryJava
set_option linter.unusedVariables false
set_option maxHeartbeats 0
set_option maxRecDepth 20000


namespace jclass_AffiliateSales

def jfields (this : JV) : JM JV := do
    pure JV.null

def jclinit : JM JV := do
    pure JV.null


def m_isValid_0 (this : JV) (jargs : Array JV) : JM JV := do
    return (JV.bool true)


def jinit_0 (this : JV) (jargs : Array JV) : JM JV := do
    let _ <- JR.superInit "Object" this #[]
    let _ <- jfields this
    pure this

initialize JR.registerClass {
    name := "AffiliateSales",
    javaName := "org.allbinary.business.advertisement.affiliate.sales.AffiliateSales",
    super := "Object",
    interfaces := #[],
    isInterface := false,
    fields := #[],
    statics := #[],
    methods := #[
        ("isValid_0", #[], false, m_isValid_0), 
        ("jinit_0", #[], false, jinit_0)],
    fieldInit := jfields,
    clinit := jclinit }

end jclass_AffiliateSales


