-- Generated Code Do Not Modify
-- package admin.taghelpers
import AllBinaryJava
set_option linter.unusedVariables false
set_option maxHeartbeats 0
set_option maxRecDepth 20000


namespace jclass_AuthenticationHelper

def jfields (this : JV) : JM JV := do
    JR.setField this "logUtil" (<- JR.callStatic "LogUtil" "getInstance_0" #[])
    pure JV.null

def jclinit : JM JV := do
    pure JV.null


def m_getFormData_0 (this : JV) (jargs : Array JV) : JM JV := do
    JR.setField this "authenticated" (<- JR.call (<- JR.getField this "weblisketSession") "getAuthentication_0" #[])
    JR.setField this "sessionUserName" (<- JR.call (<- JR.getField this "weblisketSession") "getUserName_0" #[])
    JR.setField this "role" (<- JR.call (<- JR.getField this "weblisketSession") "getRole_0" #[])
    JR.setField this "attemptsInteger" (<- JR.call (<- JR.getField this "weblisketSession") "getAttempts_0" #[])
    JR.setField this "timeout" (<- JR.call (<- JR.getField this "weblisketSession") "getTimeout_0" #[])
    pure JV.null


def m_invalidateSession_0 (this : JV) (jargs : Array JV) : JM JV := do
    try
        let _ := (<- JR.call (<- JR.getField this "weblisketSession") "clear_0" #[])
        return (<- JR.new "Integer" #[(<- JR.getStatic "TagSupport" "EVAL_BODY_INCLUDE")])
    catch jex0 =>
        if (<- JR.isInstanceOfAny jex0 #["Exception"]) then
            let mut l_e : JV := jex0
            if JR.truth (<- JR.call (<- JR.getStatic "LogConfigTypes" "LOGGING") "contains_1" #[(<- JR.getField (<- JR.callStatic "LogConfigTypeFactory" "getInstance_0" #[]) "AUTHENTICATIONERROR")]) then
                let _ := (<- JR.call (<- JR.getField this "logUtil") "put_4" #[(<- JR.getField (<- JR.getInherited this "AuthenticationHelper" "commonStrings") "EXCEPTION"), this, (JV.str "invalidateSession()"), l_e])
                pure ()
            return JV.null
        else
            throw jex0
    pure JV.null


def m_isSessionOld_0 (this : JV) (jargs : Array JV) : JM JV := do
    if JR.truth (<- JR.ne (<- JR.getField this "role") JV.null) then
        let mut l_timeCreated : JV := (JR.asJ (<- JR.call (<- JR.getField this "weblisketSession") "getCreationTime_0" #[]))
        let mut l_sessionTimout : JV := (JR.asJ (<- JR.call (<- JR.getField this "role") "getSessionTimeout_0" #[]))
        let mut l_calendar : JV := (<- JR.callStatic "Calendar" "getInstance_0" #[])
        let mut l_timeFirst : JV := (JR.asJ (<- JR.sub (<- JR.call l_calendar "getTimeInMillis_0" #[]) l_sessionTimout))
        if JR.truth (<- JR.gt l_timeFirst l_timeCreated) then
            if JR.truth (<- JR.call (<- JR.getStatic "LogConfigTypes" "LOGGING") "contains_1" #[(<- JR.getField (<- JR.callStatic "LogConfigTypeFactory" "getInstance_0" #[]) "AUTHENTICATION")]) then
                let mut l_stringBuffer : JV := (<- JR.new "StringMaker" #[])
                let _ := (<- JR.call l_stringBuffer "append_1" #[(JV.str "Session Is Old - Timeout: ")])
                let _ := (<- JR.call l_stringBuffer "appendlong_1" #[l_sessionTimout])
                let _ := (<- JR.call l_stringBuffer "append_1" #[(JV.str " Eval: ")])
                let _ := (<- JR.call l_stringBuffer "appendlong_1" #[l_timeFirst])
                let _ := (<- JR.call l_stringBuffer "append_1" #[(JV.str " > ")])
                let _ := (<- JR.call l_stringBuffer "appendlong_1" #[l_timeCreated])
                let _ := (<- JR.call (<- JR.getField this "logUtil") "putF_3" #[(<- JR.call l_stringBuffer "toString_0" #[]), this, (JV.str "isSessionOld()")])
                pure ()
            return (JV.bool true)
        pure ()
    else
        if JR.truth (<- JR.call (<- JR.getStatic "LogConfigTypes" "LOGGING") "contains_1" #[(<- JR.getField (<- JR.callStatic "LogConfigTypeFactory" "getInstance_0" #[]) "AUTHENTICATION")]) then
            let _ := (<- JR.call (<- JR.getField this "logUtil") "putF_3" #[(JV.str "Role Is Not In Session"), this, (JV.str "isSessionOld()")])
            pure ()
        pure ()
    return (<- JR.call this "isRarelyUsedSession_0" #[])


def m_isRarelyUsedSession_0 (this : JV) (jargs : Array JV) : JM JV := do
    if JR.truth (<- JR.ne (<- JR.getField this "role") JV.null) then
        let mut l_timeCreated : JV := (JR.asJ (<- JR.call (<- JR.getField this "weblisketSession") "getCreationTime_0" #[]))
        let mut l_lastAccess : JV := (JR.asJ (<- JR.call (<- JR.getField this "weblisketSession") "getLastAccessedTime_0" #[]))
        let mut l_inactivityAllowed : JV := (JR.asJ (<- JR.call (<- JR.getField this "role") "getSessionInactivityTimeout_0" #[]))
        let mut l_calendar : JV := (<- JR.callStatic "Calendar" "getInstance_0" #[])
        let mut l_timeFirst : JV := (JR.asJ (<- JR.sub (<- JR.call l_calendar "getTimeInMillis_0" #[]) l_lastAccess))
        if JR.truth (<- JR.call (<- JR.getStatic "LogConfigTypes" "LOGGING") "contains_1" #[(<- JR.getField (<- JR.callStatic "LogConfigTypeFactory" "getInstance_0" #[]) "AUTHENTICATION")]) then
            let mut l_stringBuffer : JV := (<- JR.new "StringMaker" #[])
            let _ := (<- JR.call l_stringBuffer "append_1" #[(JV.str "Session Is Rarely Used - Timeout: ")])
            let _ := (<- JR.call l_stringBuffer "appendlong_1" #[l_lastAccess])
            let _ := (<- JR.call l_stringBuffer "append_1" #[(JV.str " Eval: ")])
            let _ := (<- JR.call l_stringBuffer "appendlong_1" #[l_timeFirst])
            let _ := (<- JR.call l_stringBuffer "append_1" #[(JV.str " > ")])
            let _ := (<- JR.call l_stringBuffer "appendlong_1" #[l_inactivityAllowed])
            let _ := (<- JR.call (<- JR.getField this "logUtil") "putF_3" #[(<- JR.call l_stringBuffer "toString_0" #[]), this, (JV.str "isRarelyUsedSession()")])
            pure ()
        pure ()
    else
        if JR.truth (<- JR.call (<- JR.getStatic "LogConfigTypes" "LOGGING") "contains_1" #[(<- JR.getField (<- JR.callStatic "LogConfigTypeFactory" "getInstance_0" #[]) "AUTHENTICATION")]) then
            let _ := (<- JR.call (<- JR.getField this "logUtil") "putF_3" #[(JV.str "Role Is Not In Session"), this, (JV.str "isRarelyUsedSession()")])
            pure ()
        pure ()
    return (JV.bool false)


def m_validRole_0 (this : JV) (jargs : Array JV) : JM JV := do
    try
        let mut l_stringBuffer : JV := (<- JR.new "StringMaker" #[])
        let _ := (<- JR.call l_stringBuffer "append_1" #[(JV.str "Trying New login<p/>")])
        return (<- JR.call l_stringBuffer "toString_0" #[])
    catch jex1 =>
        if (<- JR.isInstanceOfAny jex1 #["Exception"]) then
            let mut l_e : JV := jex1
            let mut l_error : JV := (JV.str "Failed to set valid role")
            if JR.truth (<- JR.call (<- JR.getStatic "LogConfigTypes" "LOGGING") "contains_1" #[(<- JR.getField (<- JR.callStatic "LogConfigTypeFactory" "getInstance_0" #[]) "AUTHENTICATIONERROR")]) then
                let _ := (<- JR.call (<- JR.getField this "logUtil") "put_4" #[(<- JR.getField (<- JR.getInherited this "AuthenticationHelper" "commonStrings") "EXCEPTION"), this, (JV.str "validRole()"), l_e])
                pure ()
            return l_error
        else
            throw jex1
    pure JV.null


def m_invalidRole_0 (this : JV) (jargs : Array JV) : JM JV := do
    try
        let _ := (<- JR.call (<- JR.getField this "weblisketSession") "setAuthenticated_1" #[(JV.bool false)])
        let mut l_stringBuffer : JV := (<- JR.new "StringMaker" #[])
        let _ := (<- JR.call l_stringBuffer "append_1" #[(JV.str "Sorry your username and password is invalid on this page. ")])
        let _ := (<- JR.call l_stringBuffer "append_1" #[(JV.str "Trying New login<p/>")])
        return (<- JR.call l_stringBuffer "toString_0" #[])
    catch jex2 =>
        if (<- JR.isInstanceOfAny jex2 #["Exception"]) then
            let mut l_e : JV := jex2
            let mut l_error : JV := (JV.str "Failed to set role invalid")
            if JR.truth (<- JR.call (<- JR.getStatic "LogConfigTypes" "LOGGING") "contains_1" #[(<- JR.getField (<- JR.callStatic "LogConfigTypeFactory" "getInstance_0" #[]) "AUTHENTICATIONERROR")]) then
                let _ := (<- JR.call (<- JR.getField this "logUtil") "put_4" #[(<- JR.getField (<- JR.getInherited this "AuthenticationHelper" "commonStrings") "EXCEPTION"), this, (JV.str "invalidRole()"), l_e])
                pure ()
            return l_error
        else
            throw jex2
    pure JV.null


def m_isAuthenticated_0 (this : JV) (jargs : Array JV) : JM JV := do
    if JR.truth (<- JR.call (<- JR.callStatic "BooleanUtil" "getInstance_0" #[]) "getFromString_1" #[(<- JR.getField this "authenticated")]) then
        return (JV.bool true)
    else
        return (JV.bool false)
    pure JV.null


def m_isAuthenticationSessionValid_1 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_roles : JV := (JR.arg jargs 0)
    try
        if JR.truth (<- JR.ne (<- JR.getField this "role") JV.null) then
            if JR.truth (<- JR.call this "isAuthenticated_0" #[]) then
                if JR.truth (<- JR.ne (<- JR.getField this "sessionUserName") JV.null) then
                    let mut l_basicUserRole : JV := (<- JR.call (<- JR.getField this "role") "getBasicUserRole_0" #[])
                    let mut l_basicUserRoleArray : JV := (<- JR.call l_roles "toArray_0" #[])
                    let mut l_size : JV := (JR.asI (<- JR.alen l_basicUserRoleArray))
                    if true then
                        let mut l_index : JV := (JR.asI (JV.int 0))
                        repeat
                            if !(JR.truth (<- JR.lt l_index l_size)) then break
                            let mut l_mustBeOfRole : JV := (<- JR.aget l_basicUserRoleArray l_index)
                            if JR.truth (<- JR.call l_basicUserRole "equals_1" #[l_mustBeOfRole]) then
                                if JR.truth (<- JR.call l_basicUserRole "equals_1" #[(<- JR.getField (<- JR.callStatic "UserRoleFactory" "getInstance_0" #[]) "CUSTOMER")]) then
                                    let mut l_userEntityInterface : JV := (<- JR.callStatic "UserEntityFactory" "getInstance_0" #[])
                                    let mut l_userInterface : JV := (<- JR.call l_userEntityInterface "getUser_1" #[(<- JR.getField this "sessionUserName")])
                                    if JR.truth (JR.not (<- JR.call (<- JR.call l_userInterface "isSessionValid_0" #[]) "booleanValue_0" #[])) then
                                        return (JV.bool false)
                                    pure ()
                                return (JV.bool true)
                            l_index := (JR.inc l_index)
                            pure ()
                        pure ()
                    pure ()
                return (JV.bool false)
            pure ()
        else
            if JR.truth (<- JR.call (<- JR.getStatic "LogConfigTypes" "LOGGING") "contains_1" #[(<- JR.getField (<- JR.callStatic "LogConfigTypeFactory" "getInstance_0" #[]) "AUTHENTICATION")]) then
                let _ := (<- JR.call (<- JR.getField this "logUtil") "putF_3" #[(JV.str "Role Is Not In Session"), this, (JV.str "isAuthenticationSessionValid()")])
                pure ()
            pure ()
        return (JV.bool false)
    catch jex3 =>
        if (<- JR.isInstanceOfAny jex3 #["Exception"]) then
            let mut l_e : JV := jex3
            if JR.truth (<- JR.call (<- JR.getStatic "LogConfigTypes" "LOGGING") "contains_1" #[(<- JR.getField (<- JR.callStatic "LogConfigTypeFactory" "getInstance_0" #[]) "AUTHENTICATIONERROR")]) then
                let _ := (<- JR.call (<- JR.getField this "logUtil") "put_4" #[(<- JR.getField (<- JR.getInherited this "AuthenticationHelper" "commonStrings") "EXCEPTION"), this, (JV.str "isAuthenticatedSessionValid()"), l_e])
                pure ()
            return (JV.bool false)
        else
            throw jex3
    pure JV.null


def m_nextAttempt_0 (this : JV) (jargs : Array JV) : JM JV := do
    if JR.truth (<- JR.cand (<- JR.ne (<- JR.getField this "attemptsInteger") JV.null) (do pure (<- JR.gt (<- JR.call (<- JR.getField this "attemptsInteger") "intValue_0" #[]) (JV.int 0)))) then
        let _ := (<- JR.call (<- JR.getField this "weblisketSession") "setAttempts_1" #[(<- JR.new "Integer" #[(<- JR.add (<- JR.call (<- JR.getField this "attemptsInteger") "intValue_0" #[]) (JV.int 1))])])
        pure ()
    else
        let _ := (<- JR.call (<- JR.getField this "weblisketSession") "setAttempts_1" #[(<- JR.new "Integer" #[(JV.int 1)])])
        pure ()
    pure JV.null


def m_processIfNewLogin_2 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_userName : JV := (JR.arg jargs 0)
    let mut l_password : JV := (JR.arg jargs 1)
    try
        if JR.truth (<- JR.call (<- JR.getStatic "LogConfigTypes" "LOGGING") "contains_1" #[(<- JR.getField (<- JR.callStatic "LogConfigTypeFactory" "getInstance_0" #[]) "AUTHENTICATIONERROR")]) then
            let _ := (<- JR.call (<- JR.getField this "logUtil") "putF_3" #[(<- JR.concat (JV.str "Starting: ") l_userName), this, (JV.str "processIfNewLogin()")])
            pure ()
        if JR.truth (<- JR.cand (<- JR.cand (<- JR.cand (<- JR.ne l_userName JV.null) (do pure (<- JR.ne (<- JR.call l_userName "compareTo_1" #[(<- JR.getField (<- JR.callStatic "StringUtil" "getInstance_0" #[]) "EMPTY_STRING")]) (JV.int 0)))) (do pure (<- JR.ne l_password JV.null))) (do pure (<- JR.ne (<- JR.call l_password "compareTo_1" #[(<- JR.getField (<- JR.callStatic "StringUtil" "getInstance_0" #[]) "EMPTY_STRING")]) (JV.int 0)))) then
            let mut l_login : JV := JV.null
            let mut l_userEntityInterface : JV := (<- JR.callStatic "UserEntityFactory" "getInstance_0" #[])
            l_login := (<- JR.call l_userEntityInterface "login_2" #[l_userName, l_password])
            if JR.truth (<- JR.eq (<- JR.call l_login "compareTo_1" #[(<- JR.getStatic "GLOBALS2" "LOGINSUCCESS")]) (JV.int 0)) then
                let mut l_userInterface : JV := (<- JR.call l_userEntityInterface "getUser_1" #[l_userName])
                if JR.truth (<- JR.call (<- JR.call l_userInterface "isSessionValid_0" #[]) "booleanValue_0" #[]) then
                    let _ := (<- JR.call (<- JR.getField this "weblisketSession") "setAttempts_1" #[(<- JR.new "Integer" #[(JV.int 0)])])
                    return (JV.bool true)
                pure ()
            let _ := (<- JR.call this "nextAttempt_0" #[])
            return (JV.bool false)
        let _ := (<- JR.call this "nextAttempt_0" #[])
        return (JV.bool false)
    catch jex4 =>
        if (<- JR.isInstanceOfAny jex4 #["Exception"]) then
            let mut l_e : JV := jex4
            if JR.truth (<- JR.call (<- JR.getStatic "LogConfigTypes" "LOGGING") "contains_1" #[(<- JR.getField (<- JR.callStatic "LogConfigTypeFactory" "getInstance_0" #[]) "AUTHENTICATIONERROR")]) then
                let _ := (<- JR.call (<- JR.getField this "logUtil") "put_4" #[(<- JR.getField (<- JR.getInherited this "AuthenticationHelper" "commonStrings") "EXCEPTION"), this, (JV.str "processIfNewLogin()"), l_e])
                pure ()
            return (JV.bool false)
        else
            throw jex4
    pure JV.null


def m_processInvalidation_0 (this : JV) (jargs : Array JV) : JM JV := do
    try
        if JR.truth (<- JR.call (<- JR.callStatic "BooleanUtil" "getInstance_0" #[]) "getFromString_1" #[(<- JR.getField this "timeout")]) then
            let _ := (<- JR.call this "invalidateSession_0" #[])
            return (JV.bool true)
        if true then
            let _ := (<- JR.call (<- JR.getField this "weblisketSession") "setTimeout_1" #[(<- JR.getField (<- JR.callStatic "BooleanFactory" "getInstance_0" #[]) "TRUE_STRING")])
            return (JV.bool false)
        pure ()
    catch jex5 =>
        if (<- JR.isInstanceOfAny jex5 #["Exception"]) then
            let mut l_e : JV := jex5
            if JR.truth (<- JR.call (<- JR.getStatic "LogConfigTypes" "LOGGING") "contains_1" #[(<- JR.getField (<- JR.callStatic "LogConfigTypeFactory" "getInstance_0" #[]) "AUTHENTICATIONERROR")]) then
                let _ := (<- JR.call (<- JR.getField this "logUtil") "put_4" #[(<- JR.getField (<- JR.getInherited this "AuthenticationHelper" "commonStrings") "EXCEPTION"), this, (JV.str "processInvalidation()"), l_e])
                pure ()
            return (JV.bool false)
        else
            throw jex5
    pure JV.null


def m_outputSessionInfo_0 (this : JV) (jargs : Array JV) : JM JV := do
    try
        let mut l_calendar : JV := (<- JR.callStatic "Calendar" "getInstance_0" #[])
        let mut l_timeCreated : JV := (JR.asJ (<- JR.call (<- JR.getField this "weblisketSession") "getCreationTime_0" #[]))
        let mut l_stringBuffer : JV := (<- JR.new "StringMaker" #[])
        let mut l_lastAccess : JV := (JR.asJ (<- JR.call (<- JR.getField this "weblisketSession") "getLastAccessedTime_0" #[]))
        let _ := (<- JR.call l_stringBuffer "append_1" #[(<- JR.concat (<- JR.concat (JV.str "Time Since Last Access: ") ((<- JR.sub (<- JR.call l_calendar "getTimeInMillis_0" #[]) l_lastAccess))) (JV.str "<br/>\n"))])
        if JR.truth (<- JR.ne (<- JR.getField this "role") JV.null) then
            let _ := (<- JR.call l_stringBuffer "append_1" #[(JV.str "Auth: ")])
            let _ := (<- JR.call l_stringBuffer "append_1" #[(<- JR.getField this "authenticated")])
            let _ := (<- JR.call l_stringBuffer "append_1" #[(JV.str " UserName: ")])
            let _ := (<- JR.call l_stringBuffer "append_1" #[(<- JR.getField this "sessionUserName")])
            let _ := (<- JR.call l_stringBuffer "append_1" #[(JV.str " Role: ")])
            let _ := (<- JR.call l_stringBuffer "append_1" #[(<- JR.call (<- JR.getField this "role") "toString_0" #[])])
            let _ := (<- JR.call l_stringBuffer "append_1" #[(JV.str "<br/>\n")])
            let _ := (<- JR.call l_stringBuffer "append_1" #[(JV.str "Time Left: ")])
            let _ := (<- JR.call l_stringBuffer "appendlong_1" #[((<- JR.sub (<- JR.call (<- JR.getField this "role") "getSessionTimeout_0" #[]) ((<- JR.sub (<- JR.call l_calendar "getTimeInMillis_0" #[]) l_timeCreated))))])
            let _ := (<- JR.call l_stringBuffer "append_1" #[(JV.str "<br/>\n")])
            let _ := (<- JR.call l_stringBuffer "append_1" #[(JV.str "Inactivity Time Allowed: ")])
            let _ := (<- JR.call l_stringBuffer "appendlong_1" #[(<- JR.call (<- JR.getField this "role") "getSessionTimeout_0" #[])])
            let _ := (<- JR.call l_stringBuffer "append_1" #[(JV.str "<br/>\n")])
            let _ := (<- JR.call l_stringBuffer "append_1" #[(JV.str "Inactivity Time Allowed: ")])
            let _ := (<- JR.call l_stringBuffer "appendlong_1" #[(<- JR.call (<- JR.getField this "role") "getSessionInactivityTimeout_0" #[])])
            let _ := (<- JR.call l_stringBuffer "append_1" #[(JV.str "<br/>\n")])
            pure ()
        else
            let _ := (<- JR.call l_stringBuffer "append_1" #[(JV.str "Role Is Not Set<br/>\n")])
            pure ()
        return (<- JR.call l_stringBuffer "toString_0" #[])
    catch jex6 =>
        if (<- JR.isInstanceOfAny jex6 #["Exception"]) then
            let mut l_e : JV := jex6
            return (JV.str "Error")
        else
            throw jex6
    pure JV.null


def m_getRole_0 (this : JV) (jargs : Array JV) : JM JV := do
    return (<- JR.getField this "role")


def jinit_2_HashMap_PageContext (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_hashMap : JV := (JR.arg jargs 0)
    let mut l_pageContext : JV := (JR.arg jargs 1)
    let _ <- JR.thisInit "AuthenticationHelper" this #[l_hashMap, (<- JR.call l_pageContext "getRequest_0" #[])]
    pure this


def jinit_2_HashMap_HttpServletRequest (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_hashMap : JV := (JR.arg jargs 0)
    let mut l_httpServletRequest : JV := (JR.arg jargs 1)
    let _ <- JR.superInit "TagHelper" this #[]
    let _ <- jfields this
    JR.setField this "weblisketSession" (<- JR.new "WeblisketSession" #[l_hashMap, l_httpServletRequest])
    let _ := (<- JR.call this "getFormData_0" #[])
    if JR.truth (<- JR.call (<- JR.getStatic "LogConfigTypes" "LOGGING") "contains_1" #[(<- JR.getField (<- JR.callStatic "LogConfigTypeFactory" "getInstance_0" #[]) "AUTHENTICATION")]) then
        let _ := (<- JR.call (<- JR.getField this "logUtil") "putF_3" #[(<- JR.call this "outputSessionInfo_0" #[]), this, (<- JR.getField (<- JR.getInherited this "AuthenticationHelper" "commonStrings") "CONSTRUCTOR")])
        pure ()
    pure this

initialize JR.registerClass {
    name := "AuthenticationHelper",
    javaName := "admin.taghelpers.AuthenticationHelper",
    super := "TagHelper",
    interfaces := #[],
    isInterface := false,
    fields := #[("logUtil", JV.null), ("weblisketSession", JV.null), ("authenticated", JV.null), ("sessionUserName", JV.null), ("role", JV.null), ("timeout", JV.null), ("attemptsInteger", JV.null)],
    statics := #[],
    methods := #[
        ("getFormData_0", #[], false, m_getFormData_0), 
        ("invalidateSession_0", #[], false, m_invalidateSession_0), 
        ("isSessionOld_0", #[], false, m_isSessionOld_0), 
        ("isRarelyUsedSession_0", #[], false, m_isRarelyUsedSession_0), 
        ("validRole_0", #[], false, m_validRole_0), 
        ("invalidRole_0", #[], false, m_invalidRole_0), 
        ("isAuthenticated_0", #[], false, m_isAuthenticated_0), 
        ("isAuthenticationSessionValid_1", #["BasicArrayList"], false, m_isAuthenticationSessionValid_1), 
        ("nextAttempt_0", #[], false, m_nextAttempt_0), 
        ("processIfNewLogin_2", #["String", "String"], false, m_processIfNewLogin_2), 
        ("processInvalidation_0", #[], false, m_processInvalidation_0), 
        ("outputSessionInfo_0", #[], false, m_outputSessionInfo_0), 
        ("getRole_0", #[], false, m_getRole_0), 
        ("jinit_2", #["HashMap", "PageContext"], false, jinit_2_HashMap_PageContext), 
        ("jinit_2", #["HashMap", "HttpServletRequest"], false, jinit_2_HashMap_HttpServletRequest)],
    fieldInit := jfields,
    clinit := jclinit }

end jclass_AuthenticationHelper


