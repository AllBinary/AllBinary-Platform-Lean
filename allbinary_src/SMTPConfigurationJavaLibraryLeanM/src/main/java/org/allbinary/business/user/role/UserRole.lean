-- Generated Code Do Not Modify
-- package org.allbinary.business.user.role
import AllBinaryJava
set_option linter.unusedVariables false
set_option maxHeartbeats 0
set_option maxRecDepth 20000


namespace jclass_UserRole

def jfields (this : JV) : JM JV := do
    pure JV.null

def jclinit : JM JV := do
    pure JV.null


def m_toString_0 (this : JV) (jargs : Array JV) : JM JV := do
    return (<- JR.call (<- JR.getField this "basicUserRole") "toString_0" #[])


def m_getBasicUserRole_0 (this : JV) (jargs : Array JV) : JM JV := do
    return (<- JR.getField this "basicUserRole")


def m_getUserFactory_0 (this : JV) (jargs : Array JV) : JM JV := do
    return (<- JR.getField this "userFactoryInterface")


def m_getSessionTimeout_0 (this : JV) (jargs : Array JV) : JM JV := do
    return (JR.asJ (<- JR.call (<- JR.getField this "basicUserRole") "getSessionTimeout_0" #[]))


def m_getSessionInactivityTimeout_0 (this : JV) (jargs : Array JV) : JM JV := do
    return (JR.asJ (<- JR.call (<- JR.getField this "basicUserRole") "getSessionInactivityTimeout_0" #[]))


def jinit_2 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_aBasicUserRole : JV := (JR.arg jargs 0)
    let mut l_aUserFactoryInterface : JV := (JR.arg jargs 1)
    let _ <- JR.superInit "Object" this #[]
    let _ <- jfields this
    JR.setField this "basicUserRole" l_aBasicUserRole
    JR.setField this "userFactoryInterface" l_aUserFactoryInterface
    pure this

initialize JR.registerClass {
    name := "UserRole",
    javaName := "org.allbinary.business.user.role.UserRole",
    super := "Object",
    interfaces := #["Serializable"],
    isInterface := false,
    fields := #[("basicUserRole", JV.null), ("userFactoryInterface", JV.null)],
    statics := #[],
    methods := #[
        ("toString_0", #[], false, m_toString_0), 
        ("getBasicUserRole_0", #[], false, m_getBasicUserRole_0), 
        ("getUserFactory_0", #[], false, m_getUserFactory_0), 
        ("getSessionTimeout_0", #[], false, m_getSessionTimeout_0), 
        ("getSessionInactivityTimeout_0", #[], false, m_getSessionInactivityTimeout_0), 
        ("jinit_2", #["BasicUserRole", "UserFactoryInterface"], false, jinit_2)],
    fieldInit := jfields,
    clinit := jclinit }

end jclass_UserRole


