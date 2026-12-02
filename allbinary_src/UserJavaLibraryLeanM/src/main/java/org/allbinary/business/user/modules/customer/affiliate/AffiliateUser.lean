-- Generated Code Do Not Modify
-- package org.allbinary.business.user.modules.customer.affiliate
import AllBinaryJava
set_option linter.unusedVariables false
set_option maxHeartbeats 0
set_option maxRecDepth 20000


namespace jclass_AffiliateUser

def jfields (this : JV) : JM JV := do
    pure JV.null

def jclinit : JM JV := do
    pure JV.null


def m_validateSession_1 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_weblisketSession : JV := (JR.arg jargs 0)
    let _ := (<- JR.callSuper "User" this "validateSession_1" #[l_weblisketSession])
    let _ := (<- JR.call this "updateSession_1" #[l_weblisketSession])
    pure JV.null


def m_updateSession_1 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_weblisketSession : JV := (JR.arg jargs 0)
    let _ := (<- JR.call l_weblisketSession "setStoreName_1" #[(<- JR.callInherited this "AffiliateUser" "getPermissions_0" #[])])
    pure JV.null


def m_isSessionValid_0 (this : JV) (jargs : Array JV) : JM JV := do
    return (<- JR.call (<- JR.getField this "affiliateSales") "isValid_0" #[])


def jinit_0 (this : JV) (jargs : Array JV) : JM JV := do
    let _ <- JR.superInit "User" this #[]
    let _ <- jfields this
    JR.setField this "affiliateSales" (<- JR.new "AffiliateSales" #[])
    pure this


def jinit_1 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_userHashMap : JV := (JR.arg jargs 0)
    let _ <- JR.superInit "User" this #[l_userHashMap]
    let _ <- jfields this
    JR.setField this "affiliateSales" (<- JR.new "AffiliateSales" #[])
    pure this

initialize JR.registerClass {
    name := "AffiliateUser",
    javaName := "org.allbinary.business.user.modules.customer.affiliate.AffiliateUser",
    super := "User",
    interfaces := #[],
    isInterface := false,
    fields := #[("affiliateSales", JV.null)],
    statics := #[],
    methods := #[
        ("validateSession_1", #["WeblisketSessionInterface"], false, m_validateSession_1), 
        ("updateSession_1", #["WeblisketSessionInterface"], false, m_updateSession_1), 
        ("isSessionValid_0", #[], false, m_isSessionValid_0), 
        ("jinit_0", #[], false, jinit_0), 
        ("jinit_1", #["HashMap"], false, jinit_1)],
    fieldInit := jfields,
    clinit := jclinit }

end jclass_AffiliateUser


