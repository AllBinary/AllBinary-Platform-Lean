-- Generated Code Do Not Modify
-- package org.allbinary.logic.communication.http.request.session
import AllBinaryJava
set_option linter.unusedVariables false
set_option maxHeartbeats 0
set_option maxRecDepth 20000


namespace jclass_BasicWeblisketSession

def jfields (this : JV) : JM JV := do
    pure JV.null

def jclinit : JM JV := do
    pure JV.null


def m_setRole_1 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_aRole : JV := (JR.arg jargs 0)
    let _ := (<- JR.call (<- JR.getField this "session") "setAttribute_2" #[(<- JR.call (<- JR.getStatic "BasicUserRoleData" "NAME") "toString_0" #[]), l_aRole])
    pure JV.null


def m_getRole_0 (this : JV) (jargs : Array JV) : JM JV := do
    return (<- JR.call (<- JR.getField this "session") "getAttribute_1" #[(<- JR.call (<- JR.getStatic "BasicUserRoleData" "NAME") "toString_0" #[])])


def m_setPassword_1 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_password : JV := (JR.arg jargs 0)
    let _ := (<- JR.call (<- JR.getField this "session") "setAttribute_2" #[(<- JR.getStatic "UserData" "PASSWORD"), l_password])
    pure JV.null


def m_setUserName_1 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_userName : JV := (JR.arg jargs 0)
    let _ := (<- JR.call (<- JR.getField this "session") "setAttribute_2" #[(<- JR.getStatic "UserData" "USERNAME"), l_userName])
    pure JV.null


def m_setPaymentMethod_1 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_value : JV := (JR.arg jargs 0)
    let _ := (<- JR.call (<- JR.getField this "session") "setAttribute_2" #[(<- JR.call (<- JR.getStatic "PaymentGatewayData" "NAME") "toString_0" #[]), l_value])
    pure JV.null


def m_setAuthenticated_0 (this : JV) (jargs : Array JV) : JM JV := do
    let _ := (<- JR.call (<- JR.getField this "session") "setAttribute_2" #[(<- JR.getStatic "WeblisketSessionData" "AUTHENTICATED"), (<- JR.getField (<- JR.callStatic "BooleanFactory" "getInstance_0" #[]) "TRUE_STRING")])
    pure JV.null


def m_setAttempts_1 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_value : JV := (JR.arg jargs 0)
    let _ := (<- JR.call (<- JR.getField this "session") "setAttribute_2" #[(<- JR.getStatic "WeblisketSessionData" "ATTEMPTS"), l_value])
    pure JV.null


def m_setTimeout_1 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_value : JV := (JR.arg jargs 0)
    let _ := (<- JR.call (<- JR.getField this "session") "setAttribute_2" #[(<- JR.getStatic "WeblisketSessionData" "TIMEOUT"), l_value])
    pure JV.null


def m_setStoreName_1 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_value : JV := (JR.arg jargs 0)
    let _ := (<- JR.call (<- JR.getField this "session") "setAttribute_2" #[(<- JR.getField (<- JR.callStatic "StoreFrontData" "getInstance_0" #[]) "NAME"), l_value])
    pure JV.null


def m_getWebAppPath_0 (this : JV) (jargs : Array JV) : JM JV := do
    return (<- JR.call (<- JR.getField this "session") "getAttribute_1" #[(<- JR.getStatic "GLOBALS2" "WEBAPPPATH")])


def m_getUserName_0 (this : JV) (jargs : Array JV) : JM JV := do
    return (<- JR.call (<- JR.getField this "session") "getAttribute_1" #[(<- JR.getStatic "UserData" "USERNAME")])


def m_getPassword_0 (this : JV) (jargs : Array JV) : JM JV := do
    return (<- JR.call (<- JR.getField this "session") "getAttribute_1" #[(<- JR.getStatic "UserData" "PASSWORD")])


def m_getPaymentMethod_0 (this : JV) (jargs : Array JV) : JM JV := do
    return (<- JR.call (<- JR.getField this "session") "getAttribute_1" #[(<- JR.call (<- JR.getStatic "PaymentGatewayData" "NAME") "toString_0" #[])])


def m_getAuthentication_0 (this : JV) (jargs : Array JV) : JM JV := do
    return (<- JR.call (<- JR.getField this "session") "getAttribute_1" #[(<- JR.getStatic "WeblisketSessionData" "AUTHENTICATED")])


def m_getAttempts_0 (this : JV) (jargs : Array JV) : JM JV := do
    return (<- JR.call (<- JR.getField this "session") "getAttribute_1" #[(<- JR.getStatic "WeblisketSessionData" "ATTEMPTS")])


def m_getTimeout_0 (this : JV) (jargs : Array JV) : JM JV := do
    return (<- JR.call (<- JR.getField this "session") "getAttribute_1" #[(<- JR.getStatic "WeblisketSessionData" "TIMEOUT")])


def m_getStoreName_0 (this : JV) (jargs : Array JV) : JM JV := do
    return (<- JR.call (<- JR.getField this "session") "getAttribute_1" #[(<- JR.getField (<- JR.callStatic "StoreFrontData" "getInstance_0" #[]) "NAME")])


def m_setAuthenticated_1 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_value : JV := (JR.arg jargs 0)
    let _ := (<- JR.call (<- JR.getField this "session") "setAttribute_2" #[(<- JR.getStatic "WeblisketSessionData" "AUTHENTICATED"), (<- JR.getField (<- JR.callStatic "BooleanFactory" "getInstance_0" #[]) "FALSE_STRING")])
    pure JV.null


def m_clear_0 (this : JV) (jargs : Array JV) : JM JV := do
    let _ := (<- JR.call (<- JR.getField this "session") "removeAttribute_1" #[(<- JR.getStatic "WeblisketSessionData" "AUTHENTICATED")])
    let _ := (<- JR.call (<- JR.getField this "session") "removeAttribute_1" #[(<- JR.getStatic "WeblisketSessionData" "TIMEOUT")])
    let _ := (<- JR.call (<- JR.getField this "session") "removeAttribute_1" #[(<- JR.call (<- JR.getStatic "BasicUserRoleData" "NAME") "toString_0" #[])])
    let _ := (<- JR.call (<- JR.getField this "session") "removeAttribute_1" #[(<- JR.getStatic "UserData" "USERNAME")])
    pure JV.null


def m_getCreationTime_0 (this : JV) (jargs : Array JV) : JM JV := do
    return (JR.asJ (<- JR.call (<- JR.getField this "session") "getCreationTime_0" #[]))


def m_getLastAccessedTime_0 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_lastAccessedTime : JV := (JR.asJ (<- JR.call (<- JR.getField this "session") "getLastAccessedTime_0" #[]))
    return (JR.asJ l_lastAccessedTime)


def jinit_1 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_pageContext : JV := (JR.arg jargs 0)
    let _ <- JR.superInit "Object" this #[]
    let _ <- jfields this
    JR.setField this "pageContext" l_pageContext
    let mut l_request : JV := (<- JR.call l_pageContext "getRequest_0" #[])
    JR.setField this "session" (<- JR.call l_request "getSession_1" #[(JV.bool true)])
    pure this

initialize JR.registerClass {
    name := "BasicWeblisketSession",
    javaName := "org.allbinary.logic.communication.http.request.session.BasicWeblisketSession",
    super := "Object",
    interfaces := #[],
    isInterface := false,
    fields := #[("session", JV.null), ("pageContext", JV.null)],
    statics := #[],
    methods := #[
        ("setRole_1", #["BasicUserRole"], false, m_setRole_1), 
        ("getRole_0", #[], false, m_getRole_0), 
        ("setPassword_1", #["String"], false, m_setPassword_1), 
        ("setUserName_1", #["String"], false, m_setUserName_1), 
        ("setPaymentMethod_1", #["String"], false, m_setPaymentMethod_1), 
        ("setAuthenticated_0", #[], false, m_setAuthenticated_0), 
        ("setAttempts_1", #["Integer"], false, m_setAttempts_1), 
        ("setTimeout_1", #["String"], false, m_setTimeout_1), 
        ("setStoreName_1", #["String"], false, m_setStoreName_1), 
        ("getWebAppPath_0", #[], false, m_getWebAppPath_0), 
        ("getUserName_0", #[], false, m_getUserName_0), 
        ("getPassword_0", #[], false, m_getPassword_0), 
        ("getPaymentMethod_0", #[], false, m_getPaymentMethod_0), 
        ("getAuthentication_0", #[], false, m_getAuthentication_0), 
        ("getAttempts_0", #[], false, m_getAttempts_0), 
        ("getTimeout_0", #[], false, m_getTimeout_0), 
        ("getStoreName_0", #[], false, m_getStoreName_0), 
        ("setAuthenticated_1", #["boolean"], false, m_setAuthenticated_1), 
        ("clear_0", #[], false, m_clear_0), 
        ("getCreationTime_0", #[], false, m_getCreationTime_0), 
        ("getLastAccessedTime_0", #[], false, m_getLastAccessedTime_0), 
        ("jinit_1", #["PageContext"], false, jinit_1)],
    fieldInit := jfields,
    clinit := jclinit }

end jclass_BasicWeblisketSession


