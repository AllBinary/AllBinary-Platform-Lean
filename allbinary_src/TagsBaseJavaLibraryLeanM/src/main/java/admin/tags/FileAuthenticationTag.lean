-- Generated Code Do Not Modify
-- package admin.tags
import AllBinaryJava
set_option linter.unusedVariables false
set_option maxHeartbeats 0
set_option maxRecDepth 20000


namespace jclass_FileAuthenticationTag

def jfields (this : JV) : JM JV := do
    JR.setField this "logUtil" (<- JR.callStatic "LogUtil" "getInstance_0" #[])
    pure JV.null

def jclinit : JM JV := do
    pure JV.null


def m_setCommand_1 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_command : JV := (JR.arg jargs 0)
    JR.setField this "command" l_command
    pure JV.null


def m_setUserName_1 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_userName : JV := (JR.arg jargs 0)
    JR.setField this "userName" l_userName
    pure JV.null


def m_setPassword_1 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_value : JV := (JR.arg jargs 0)
    JR.setField this "password" l_value
    pure JV.null


def m_setNewPassword_1 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_value : JV := (JR.arg jargs 0)
    JR.setField this "newPassword" l_value
    pure JV.null


def m_setRoles_1 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_values : JV := (JR.arg jargs 0)
    JR.setField this "roles" l_values
    pure JV.null


def m_makeSessionValid_2 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_storedRole : JV := (JR.arg jargs 0)
    let mut l_userName : JV := (JR.arg jargs 1)
    let _ := (<- JR.call (<- JR.getField this "weblisketSession") "setAuthenticated_0" #[])
    let _ := (<- JR.call (<- JR.getField this "weblisketSession") "setRole_1" #[l_storedRole])
    let _ := (<- JR.call (<- JR.getField this "weblisketSession") "setUserName_1" #[l_userName])
    let _ := (<- JR.call (<- JR.getField this "request") "removeAttribute_1" #[(<- JR.getStatic "WeblisketSessionData" "REMOVABLEUSERNAME")])
    let _ := (<- JR.call (<- JR.getField this "request") "removeAttribute_1" #[(<- JR.getStatic "WeblisketSessionData" "REMOVABLEPASSWORD")])
    pure JV.null


def m_getFormData_0 (this : JV) (jargs : Array JV) : JM JV := do
    JR.setField this "authenticated" (<- JR.call (<- JR.getField this "weblisketSession") "getAuthentication_0" #[])
    JR.setField this "sessionUserName" (<- JR.call (<- JR.getField this "weblisketSession") "getUserName_0" #[])
    JR.setField this "role" (<- JR.call (<- JR.getField this "weblisketSession") "getRole_0" #[])
    JR.setField this "attemptsInteger" (<- JR.call (<- JR.getField this "weblisketSession") "getAttempts_0" #[])
    JR.setField this "timeout" (<- JR.call (<- JR.getField this "weblisketSession") "getTimeout_0" #[])
    pure JV.null


def m_nextAttempt_0 (this : JV) (jargs : Array JV) : JM JV := do
    if JR.truth (<- JR.cand (<- JR.ne (<- JR.getField this "attemptsInteger") JV.null) (do pure (<- JR.gt (<- JR.call (<- JR.getField this "attemptsInteger") "intValue_0" #[]) (JV.int 0)))) then
        let _ := (<- JR.call (<- JR.getField this "weblisketSession") "setAttempts_1" #[(<- JR.new "Integer" #[(<- JR.add (<- JR.call (<- JR.getField this "attemptsInteger") "intValue_0" #[]) (JV.int 1))])])
        pure ()
    else
        let _ := (<- JR.call (<- JR.getField this "weblisketSession") "setAttempts_1" #[(<- JR.new "Integer" #[(JV.int 1)])])
        pure ()
    pure JV.null


def m_changePassword_0 (this : JV) (jargs : Array JV) : JM JV := do
    try
        let mut l_userName : JV := (<- JR.call (<- JR.getField this "request") "getParameter_1" #[(<- JR.getStatic "WeblisketSessionData" "REMOVABLEUSERNAME")])
        let mut l_password : JV := (<- JR.call (<- JR.getField this "request") "getParameter_1" #[(<- JR.getStatic "WeblisketSessionData" "REMOVABLEPASSWORD")])
        let mut l_newPassword : JV := (<- JR.call (<- JR.getField this "request") "getParameter_1" #[(<- JR.getStatic "WeblisketSessionData" "REMOVABLENEWPASSWORD")])
        let mut l_newReenteredPassword : JV := (<- JR.call (<- JR.getField this "request") "getParameter_1" #[(<- JR.getStatic "WeblisketSessionData" "REMOVABLEREENTERNEWPASSWORD")])
        if JR.truth (<- JR.ne (<- JR.call l_newPassword "compareTo_1" #[l_newReenteredPassword]) (JV.int 0)) then
            return (JV.bool false)
        let mut l_installerInfo : JV := (<- JR.new "InstallerInfo" #[])
        if JR.truth (<- JR.call l_installerInfo "isValid_2" #[l_userName, l_password]) then
            let _ := (<- JR.call l_installerInfo "setPassword_1" #[l_newPassword])
            let _ := (<- JR.call l_installerInfo "write_0" #[])
            let _ := (<- JR.call (<- JR.getField this "weblisketSession") "setUserName_1" #[l_userName])
            let _ := (<- JR.call (<- JR.getField this "weblisketSession") "setPassword_1" #[l_newPassword])
            return (JV.bool true)
        return (JV.bool false)
    catch jex0 =>
        if (<- JR.isInstanceOfAny jex0 #["LicensingException"]) then
            let mut l_e : JV := jex0
            throw l_e
        else if (<- JR.isInstanceOfAny jex0 #["Exception"]) then
            let mut l_e : JV := jex0
            if JR.truth (<- JR.call (<- JR.getStatic "LogConfigTypes" "LOGGING") "contains_1" #[(<- JR.getField (<- JR.callStatic "LogConfigTypeFactory" "getInstance_0" #[]) "JSPTAGERROR")]) then
                let _ := (<- JR.call (<- JR.getField this "logUtil") "put_4" #[(<- JR.getField (<- JR.getInherited this "FileAuthenticationTag" "commonStrings") "EXCEPTION"), this, (JV.str "invalidateSession()"), l_e])
                pure ()
            return (JV.bool false)
        else
            throw jex0
    pure JV.null


def m_invalidateSession_0 (this : JV) (jargs : Array JV) : JM JV := do
    try
        let _ := (<- JR.call (<- JR.getField this "weblisketSession") "clear_0" #[])
        return (JR.asI (<- JR.call (<- JR.new "Integer" #[(<- JR.getStatic "TagSupport" "EVAL_BODY_INCLUDE")]) "intValue_0" #[]))
    catch jex1 =>
        if (<- JR.isInstanceOfAny jex1 #["Exception"]) then
            let mut l_e : JV := jex1
            if JR.truth (<- JR.call (<- JR.getStatic "LogConfigTypes" "LOGGING") "contains_1" #[(<- JR.getField (<- JR.callStatic "LogConfigTypeFactory" "getInstance_0" #[]) "JSPTAGERROR")]) then
                let _ := (<- JR.call (<- JR.getField this "logUtil") "put_4" #[(<- JR.getField (<- JR.getInherited this "FileAuthenticationTag" "commonStrings") "EXCEPTION"), this, (JV.str "invalidateSession()"), l_e])
                pure ()
            return (JR.asI (<- JR.getStatic "TagSupport" "SKIP_BODY"))
        else
            throw jex1
    pure JV.null


def m_isSessionOld_0 (this : JV) (jargs : Array JV) : JM JV := do
    try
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
                return (<- JR.call (JV.bool true) "booleanValue_0" #[])
            pure ()
        else
            if JR.truth (<- JR.call (<- JR.getStatic "LogConfigTypes" "LOGGING") "contains_1" #[(<- JR.getField (<- JR.callStatic "LogConfigTypeFactory" "getInstance_0" #[]) "AUTHENTICATION")]) then
                let _ := (<- JR.call (<- JR.getField this "logUtil") "putF_3" #[(JV.str "Role Is Not In Session"), this, (JV.str "isSessionOld()")])
                pure ()
            pure ()
        return (<- JR.call (<- JR.call this "isRarelyUsedSession_0" #[]) "booleanValue_0" #[])
    catch jex2 =>
        if (<- JR.isInstanceOfAny jex2 #["Exception"]) then
            let mut l_e : JV := jex2
            if JR.truth (<- JR.call (<- JR.getStatic "LogConfigTypes" "LOGGING") "contains_1" #[(<- JR.getField (<- JR.callStatic "LogConfigTypeFactory" "getInstance_0" #[]) "JSPTAGERROR")]) then
                let _ := (<- JR.call (<- JR.getField this "logUtil") "put_4" #[(<- JR.getField (<- JR.getInherited this "FileAuthenticationTag" "commonStrings") "EXCEPTION"), this, (JV.str "isSessionOld()"), l_e])
                pure ()
            return (JV.bool false)
        else
            throw jex2
    pure JV.null


def m_isRarelyUsedSession_0 (this : JV) (jargs : Array JV) : JM JV := do
    if JR.truth (<- JR.ne (<- JR.getField this "role") JV.null) then
        let mut l_timeCreated : JV := (JR.asJ (<- JR.call (<- JR.getField this "weblisketSession") "getCreationTime_0" #[]))
        let mut l_lastAccess : JV := (JR.asJ (<- JR.call (<- JR.getField this "weblisketSession") "getLastAccessedTime_0" #[]))
        let mut l_timePassed : JV := (JR.asJ (<- JR.call (<- JR.getField this "role") "getSessionInactivityTimeout_0" #[]))
        let mut l_calendar : JV := (<- JR.callStatic "Calendar" "getInstance_0" #[])
        let mut l_timeFirst : JV := (JR.asJ (<- JR.sub (<- JR.call l_calendar "getTimeInMillis_0" #[]) l_lastAccess))
        if JR.truth (<- JR.call (<- JR.getStatic "LogConfigTypes" "LOGGING") "contains_1" #[(<- JR.getField (<- JR.callStatic "LogConfigTypeFactory" "getInstance_0" #[]) "AUTHENTICATION")]) then
            let mut l_stringBuffer : JV := (<- JR.new "StringMaker" #[])
            let _ := (<- JR.call l_stringBuffer "append_1" #[(JV.str "Session Is Rarely Used - Timeout: ")])
            let _ := (<- JR.call l_stringBuffer "appendlong_1" #[l_lastAccess])
            let _ := (<- JR.call l_stringBuffer "append_1" #[(JV.str " Eval: ")])
            let _ := (<- JR.call l_stringBuffer "appendlong_1" #[l_timeFirst])
            let _ := (<- JR.call l_stringBuffer "append_1" #[(JV.str " > ")])
            let _ := (<- JR.call l_stringBuffer "appendlong_1" #[l_timePassed])
            let _ := (<- JR.call (<- JR.getField this "logUtil") "putF_3" #[(<- JR.call l_stringBuffer "toString_0" #[]), this, (JV.str "isRarelyUsedSession()")])
            pure ()
        pure ()
    else
        if JR.truth (<- JR.call (<- JR.getStatic "LogConfigTypes" "LOGGING") "contains_1" #[(<- JR.getField (<- JR.callStatic "LogConfigTypeFactory" "getInstance_0" #[]) "AUTHENTICATION")]) then
            let _ := (<- JR.call (<- JR.getField this "logUtil") "putF_3" #[(JV.str "Role Is Not In Session"), this, (JV.str "isRarelyUsedSession()")])
            pure ()
        pure ()
    return (JV.bool false)


def m_isRoleValid_0 (this : JV) (jargs : Array JV) : JM JV := do
    try
        let _ := (<- JR.call this "makeSessionValid_2" #[(<- JR.getField (<- JR.callStatic "BasicUserRoleFactory" "getInstance_0" #[]) "INSTALLER"), (<- JR.getField this "userName")])
        return (<- JR.call (JV.bool true) "booleanValue_0" #[])
    catch jex3 =>
        if (<- JR.isInstanceOfAny jex3 #["Exception"]) then
            let mut l_e : JV := jex3
            if JR.truth (<- JR.call (<- JR.getStatic "LogConfigTypes" "LOGGING") "contains_1" #[(<- JR.getField (<- JR.callStatic "LogConfigTypeFactory" "getInstance_0" #[]) "JSPTAGERROR")]) then
                let _ := (<- JR.call (<- JR.getField this "logUtil") "put_4" #[(<- JR.getField (<- JR.getInherited this "FileAuthenticationTag" "commonStrings") "EXCEPTION"), this, (JV.str "isRoleValid()"), l_e])
                pure ()
            return (JV.bool false)
        else
            throw jex3
    pure JV.null


def m_validRole_0 (this : JV) (jargs : Array JV) : JM JV := do
    try
        let mut l_stringBuffer : JV := (<- JR.new "StringMaker" #[])
        let _ := (<- JR.call l_stringBuffer "append_1" #[(JV.str "Trying New login<p>")])
        return (<- JR.call l_stringBuffer "toString_0" #[])
    catch jex4 =>
        if (<- JR.isInstanceOfAny jex4 #["Exception"]) then
            let mut l_e : JV := jex4
            let mut l_error : JV := (JV.str "Failed to set valid role")
            if JR.truth (<- JR.call (<- JR.getStatic "LogConfigTypes" "LOGGING") "contains_1" #[(<- JR.getField (<- JR.callStatic "LogConfigTypeFactory" "getInstance_0" #[]) "JSPTAGERROR")]) then
                let _ := (<- JR.call (<- JR.getField this "logUtil") "put_4" #[(<- JR.getField (<- JR.getInherited this "FileAuthenticationTag" "commonStrings") "EXCEPTION"), this, (JV.str "validRole()"), l_e])
                pure ()
            return l_error
        else
            throw jex4
    pure JV.null


def m_invalidRole_0 (this : JV) (jargs : Array JV) : JM JV := do
    try
        let _ := (<- JR.call (<- JR.getField this "weblisketSession") "setAuthenticated_1" #[(JV.bool false)])
        let mut l_stringBuffer : JV := (<- JR.new "StringMaker" #[])
        let _ := (<- JR.call l_stringBuffer "append_1" #[(JV.str "Sorry your username and password is invalid on this page.")])
        let _ := (<- JR.call l_stringBuffer "append_1" #[(JV.str "Trying New login<p>")])
        return (<- JR.call l_stringBuffer "toString_0" #[])
    catch jex5 =>
        if (<- JR.isInstanceOfAny jex5 #["Exception"]) then
            let mut l_e : JV := jex5
            let mut l_error : JV := (JV.str "Failed to set role invalid")
            if JR.truth (<- JR.call (<- JR.getStatic "LogConfigTypes" "LOGGING") "contains_1" #[(<- JR.getField (<- JR.callStatic "LogConfigTypeFactory" "getInstance_0" #[]) "JSPTAGERROR")]) then
                let _ := (<- JR.call (<- JR.getField this "logUtil") "put_4" #[(<- JR.getField (<- JR.getInherited this "FileAuthenticationTag" "commonStrings") "EXCEPTION"), this, (JV.str "invalidRole()"), l_e])
                pure ()
            return l_error
        else
            throw jex5
    pure JV.null


def m_isAuthenticationSessionValid_0 (this : JV) (jargs : Array JV) : JM JV := do
    try
        if JR.truth (<- JR.call (<- JR.callStatic "BooleanUtil" "getInstance_0" #[]) "getFromString_1" #[(<- JR.getField this "authenticated")]) then
            let mut l_size : JV := (JR.asI (<- JR.call (<- JR.getField this "roles") "size_0" #[]))
            if true then
                let mut l_index : JV := (JR.asI (JV.int 0))
                repeat
                    if !(JR.truth (<- JR.lt l_index l_size)) then break
                    let mut l_mustBeOfRole : JV := (<- JR.call (<- JR.getField this "roles") "get_1" #[l_index])
                    if JR.truth (<- JR.cand (<- JR.ne (<- JR.getField this "sessionUserName") JV.null) (do pure (<- JR.call (<- JR.getField this "role") "equals_1" #[l_mustBeOfRole]))) then
                        return (<- JR.call (JV.bool true) "booleanValue_0" #[])
                    l_index := (JR.inc l_index)
                    pure ()
                pure ()
            return (<- JR.call (JV.bool false) "booleanValue_0" #[])
        return (<- JR.call (JV.bool false) "booleanValue_0" #[])
    catch jex6 =>
        if (<- JR.isInstanceOfAny jex6 #["Exception"]) then
            let mut l_e : JV := jex6
            if JR.truth (<- JR.call (<- JR.getStatic "LogConfigTypes" "LOGGING") "contains_1" #[(<- JR.getField (<- JR.callStatic "LogConfigTypeFactory" "getInstance_0" #[]) "JSPTAGERROR")]) then
                let _ := (<- JR.call (<- JR.getField this "logUtil") "put_4" #[(<- JR.getField (<- JR.getInherited this "FileAuthenticationTag" "commonStrings") "EXCEPTION"), this, (JV.str "isAuthenticationSessionValid()"), l_e])
                pure ()
            return (JV.bool false)
        else
            throw jex6
    pure JV.null


def m_processIfNewLogin_0 (this : JV) (jargs : Array JV) : JM JV := do
    try
        if JR.truth (<- JR.call (<- JR.getStatic "LogConfigTypes" "LOGGING") "contains_1" #[(<- JR.getField (<- JR.callStatic "LogConfigTypeFactory" "getInstance_0" #[]) "TAGHELPERERROR")]) then
            let _ := (<- JR.call (<- JR.getField this "logUtil") "putF_3" #[(<- JR.concat (<- JR.concat (<- JR.concat (JV.str "Starting for User: ") (<- JR.getField this "userName")) (JV.str " Attempt: ")) (<- JR.call (<- JR.getField this "weblisketSession") "getAttempts_0" #[])), this, (JV.str "processIfNewLogin()")])
            pure ()
        if JR.truth (<- JR.cand (<- JR.cand (<- JR.cand (<- JR.ne (<- JR.getField this "userName") JV.null) (do pure (<- JR.ne (<- JR.call (<- JR.getField this "userName") "compareTo_1" #[(<- JR.getField (<- JR.callStatic "StringUtil" "getInstance_0" #[]) "EMPTY_STRING")]) (JV.int 0)))) (do pure (<- JR.ne (<- JR.getField this "password") JV.null))) (do pure (<- JR.ne (<- JR.call (<- JR.getField this "password") "compareTo_1" #[(<- JR.getField (<- JR.callStatic "StringUtil" "getInstance_0" #[]) "EMPTY_STRING")]) (JV.int 0)))) then
            let mut l_login : JV := JV.null
            let mut l_installerInfo : JV := (<- JR.new "InstallerInfo" #[])
            if JR.truth (<- JR.call l_installerInfo "isValid_2" #[(<- JR.getField this "userName"), (<- JR.getField this "password")]) then
                l_login := (<- JR.getStatic "GLOBALS2" "LOGINSUCCESS")
                pure ()
            else
                l_login := (<- JR.getStatic "GLOBALS2" "LOGINFAILED")
                pure ()
            if JR.truth (<- JR.eq (<- JR.call l_login "compareTo_1" #[(<- JR.getStatic "GLOBALS2" "LOGINSUCCESS")]) (JV.int 0)) then
                let _ := (<- JR.call (<- JR.getField this "weblisketSession") "setAttempts_1" #[(<- JR.new "Integer" #[(JV.int 0)])])
                return (<- JR.call (JV.bool true) "booleanValue_0" #[])
            let _ := (<- JR.call this "nextAttempt_0" #[])
            return (<- JR.call (JV.bool false) "booleanValue_0" #[])
        let _ := (<- JR.call this "nextAttempt_0" #[])
        return (<- JR.call (JV.bool false) "booleanValue_0" #[])
    catch jex7 =>
        if (<- JR.isInstanceOfAny jex7 #["Exception"]) then
            let mut l_e : JV := jex7
            if JR.truth (<- JR.call (<- JR.getStatic "LogConfigTypes" "LOGGING") "contains_1" #[(<- JR.getField (<- JR.callStatic "LogConfigTypeFactory" "getInstance_0" #[]) "JSPTAGERROR")]) then
                let _ := (<- JR.call (<- JR.getField this "logUtil") "put_4" #[(<- JR.getField (<- JR.getInherited this "FileAuthenticationTag" "commonStrings") "EXCEPTION"), this, (JV.str "processIfNewLogin()"), l_e])
                pure ()
            return (JV.bool false)
        else
            throw jex7
    pure JV.null


def m_processInvalidation_0 (this : JV) (jargs : Array JV) : JM JV := do
    try
        if JR.truth (<- JR.call (<- JR.callStatic "BooleanUtil" "getInstance_0" #[]) "getFromString_1" #[(<- JR.getField this "timeout")]) then
            let _ := (<- JR.call this "invalidateSession_0" #[])
            return (<- JR.call (JV.bool true) "booleanValue_0" #[])
        if true then
            let _ := (<- JR.call (<- JR.getField this "weblisketSession") "setTimeout_1" #[(<- JR.getField (<- JR.callStatic "BooleanFactory" "getInstance_0" #[]) "TRUE_STRING")])
            return (<- JR.call (JV.bool false) "booleanValue_0" #[])
        pure ()
    catch jex8 =>
        if (<- JR.isInstanceOfAny jex8 #["Exception"]) then
            let mut l_e : JV := jex8
            if JR.truth (<- JR.call (<- JR.getStatic "LogConfigTypes" "LOGGING") "contains_1" #[(<- JR.getField (<- JR.callStatic "LogConfigTypeFactory" "getInstance_0" #[]) "JSPTAGERROR")]) then
                let _ := (<- JR.call (<- JR.getField this "logUtil") "put_4" #[(<- JR.getField (<- JR.getInherited this "FileAuthenticationTag" "commonStrings") "EXCEPTION"), this, (JV.str "isSetToInvalidate()"), l_e])
                pure ()
            return (JV.bool false)
        else
            throw jex8
    pure JV.null


def m_doStartTag_0 (this : JV) (jargs : Array JV) : JM JV := do
    try
        let mut l_stringUtil : JV := (<- JR.callStatic "StringUtil" "getInstance_0" #[])
        JR.setField this "request" (<- JR.call (<- JR.getInherited this "FileAuthenticationTag" "pageContext") "getRequest_0" #[])
        JR.setField this "weblisketSession" (<- JR.new "BasicWeblisketSession" #[(<- JR.getInherited this "FileAuthenticationTag" "pageContext")])
        let _ := (<- JR.call this "getFormData_0" #[])
        if JR.truth (<- JR.call (<- JR.getStatic "LogConfigTypes" "LOGGING") "contains_1" #[(<- JR.getField (<- JR.callStatic "LogConfigTypeFactory" "getInstance_0" #[]) "JSPTAG")]) then
            let _ := (<- JR.call (<- JR.getField this "logUtil") "putF_3" #[(JV.str "Started"), this, (<- JR.getField (<- JR.getInherited this "FileAuthenticationTag" "tagStrings") "DO_START_TAG")])
            pure ()
        if JR.truth (<- JR.ne (<- JR.getField this "command") JV.null) then
            if JR.truth (<- JR.eq (<- JR.call (<- JR.getField this "command") "compareTo_1" #[(<- JR.getStatic "GLOBALS2" "CHANGEPASSWORD")]) (JV.int 0)) then
                if JR.truth (<- JR.call (<- JR.getStatic "LogConfigTypes" "LOGGING") "contains_1" #[(<- JR.getField (<- JR.callStatic "LogConfigTypeFactory" "getInstance_0" #[]) "JSPTAG")]) then
                    let _ := (<- JR.call (<- JR.getField this "logUtil") "putF_3" #[(JV.str "Change Password"), this, (<- JR.getField (<- JR.getInherited this "FileAuthenticationTag" "tagStrings") "DO_START_TAG")])
                    pure ()
                if JR.truth (JR.not (<- JR.call this "changePassword_0" #[])) then
                    let _ := (<- JR.call (<- JR.call (<- JR.getInherited this "FileAuthenticationTag" "pageContext") "getOut_0" #[]) "print_1" #[(JV.str "Password Change Attempt Failed.<p>")])
                    return (JR.asI (<- JR.getInherited this "FileAuthenticationTag" "EVAL_BODY_INCLUDE"))
                else
                    let _ := (<- JR.call (<- JR.call (<- JR.getInherited this "FileAuthenticationTag" "pageContext") "getOut_0" #[]) "print_1" #[(JV.str "Password Changed Successfully.<p>")])
                    return (JR.asI (<- JR.getInherited this "FileAuthenticationTag" "SKIP_BODY"))
                pure ()
            else
                if JR.truth (<- JR.eq (<- JR.call (<- JR.getField this "command") "compareTo_1" #[(<- JR.getStatic "WeblisketSessionData" "INVALIDATESESSION")]) (JV.int 0)) then
                    if JR.truth (<- JR.call (<- JR.getStatic "LogConfigTypes" "LOGGING") "contains_1" #[(<- JR.getField (<- JR.callStatic "LogConfigTypeFactory" "getInstance_0" #[]) "JSPTAG")]) then
                        let _ := (<- JR.call (<- JR.getField this "logUtil") "putF_3" #[(JV.str "INVALIDATESESSION"), this, (<- JR.getField (<- JR.getInherited this "FileAuthenticationTag" "tagStrings") "DO_START_TAG")])
                        pure ()
                    return (JR.asI (<- JR.call this "invalidateSession_0" #[]))
                else
                    if JR.truth (<- JR.call this "isSessionOld_0" #[]) then
                        if JR.truth (<- JR.call this "processInvalidation_0" #[]) then
                            if JR.truth (<- JR.call (<- JR.getStatic "LogConfigTypes" "LOGGING") "contains_1" #[(<- JR.getField (<- JR.callStatic "LogConfigTypeFactory" "getInstance_0" #[]) "JSPTAG")]) then
                                let _ := (<- JR.call (<- JR.getField this "logUtil") "putF_3" #[(JV.str "Processing Invalidation"), this, (<- JR.getField (<- JR.getInherited this "FileAuthenticationTag" "tagStrings") "DO_START_TAG")])
                                pure ()
                            let _ := (<- JR.call (<- JR.call (<- JR.getInherited this "FileAuthenticationTag" "pageContext") "getOut_0" #[]) "print_1" #[(JV.str "Please login again.<p>")])
                            if JR.truth (<- JR.eq (<- JR.call (<- JR.getField this "command") "compareTo_1" #[(<- JR.getStatic "GLOBALS2" "PROCESSBODYIFAUTHENTICATED")]) (JV.int 0)) then
                                return (JR.asI (<- JR.getStatic "TagSupport" "SKIP_BODY"))
                            else
                                return (JR.asI (<- JR.getStatic "TagSupport" "EVAL_BODY_INCLUDE"))
                            pure ()
                        else
                            if JR.truth (<- JR.call (<- JR.getStatic "LogConfigTypes" "LOGGING") "contains_1" #[(<- JR.getField (<- JR.callStatic "LogConfigTypeFactory" "getInstance_0" #[]) "JSPTAG")]) then
                                let _ := (<- JR.call (<- JR.getField this "logUtil") "putF_3" #[(JV.str "Preparing session for invalidation"), this, (<- JR.getField (<- JR.getInherited this "FileAuthenticationTag" "tagStrings") "DO_START_TAG")])
                                pure ()
                            if JR.truth (<- JR.eq (<- JR.call (<- JR.getField this "command") "compareTo_1" #[(<- JR.getStatic "GLOBALS2" "PROCESSBODYIFAUTHENTICATED")]) (JV.int 0)) then
                                return (JR.asI (<- JR.getStatic "TagSupport" "SKIP_BODY"))
                            else
                                return (JR.asI (<- JR.getStatic "TagSupport" "EVAL_BODY_INCLUDE"))
                            pure ()
                        pure ()
                    if JR.truth (<- JR.cand (<- JR.cand (<- JR.cand ((<- JR.cor (<- JR.eq (<- JR.getField this "userName") JV.null) (do pure (<- JR.eq (<- JR.call (<- JR.getField this "userName") "compareTo_1" #[(<- JR.getField l_stringUtil "EMPTY_STRING")]) (JV.int 0))))) (do pure ((<- JR.cor (<- JR.eq (<- JR.getField this "password") JV.null) (do pure (<- JR.eq (<- JR.call (<- JR.getField this "password") "compareTo_1" #[(<- JR.getField l_stringUtil "EMPTY_STRING")]) (JV.int 0))))))) (do pure (<- JR.ne (<- JR.getField this "roles") JV.null))) (do pure (<- JR.call this "isAuthenticationSessionValid_0" #[]))) then
                        if JR.truth (<- JR.call (<- JR.getStatic "LogConfigTypes" "LOGGING") "contains_1" #[(<- JR.getField (<- JR.callStatic "LogConfigTypeFactory" "getInstance_0" #[]) "JSPTAG")]) then
                            let _ := (<- JR.call (<- JR.getField this "logUtil") "putF_3" #[(JV.str "Authenticated session is valid"), this, (<- JR.getField (<- JR.getInherited this "FileAuthenticationTag" "tagStrings") "DO_START_TAG")])
                            pure ()
                        if JR.truth (<- JR.eq (<- JR.call (<- JR.getField this "command") "compareTo_1" #[(<- JR.getStatic "GLOBALS2" "PROCESSBODYIFAUTHENTICATED")]) (JV.int 0)) then
                            return (JR.asI (<- JR.getStatic "TagSupport" "EVAL_BODY_INCLUDE"))
                        else
                            return (JR.asI (<- JR.getStatic "TagSupport" "SKIP_BODY"))
                        pure ()
                    if JR.truth (<- JR.cand (<- JR.cand (<- JR.ne (<- JR.getField this "userName") JV.null) (do pure (<- JR.ne (<- JR.getField this "password") JV.null))) (do pure (<- JR.call this "processIfNewLogin_0" #[]))) then
                        if JR.truth (<- JR.call (<- JR.getStatic "LogConfigTypes" "LOGGING") "contains_1" #[(<- JR.getField (<- JR.callStatic "LogConfigTypeFactory" "getInstance_0" #[]) "JSPTAG")]) then
                            let _ := (<- JR.call (<- JR.getField this "logUtil") "putF_3" #[(JV.str "Processing new login."), this, (<- JR.getField (<- JR.getInherited this "FileAuthenticationTag" "tagStrings") "DO_START_TAG")])
                            pure ()
                        if JR.truth (<- JR.call this "isRoleValid_0" #[]) then
                            if JR.truth (<- JR.call (<- JR.getStatic "LogConfigTypes" "LOGGING") "contains_1" #[(<- JR.getField (<- JR.callStatic "LogConfigTypeFactory" "getInstance_0" #[]) "JSPTAG")]) then
                                let _ := (<- JR.call (<- JR.getField this "logUtil") "putF_3" #[(JV.str "Role is valid - Processing new login"), this, (<- JR.getField (<- JR.getInherited this "FileAuthenticationTag" "tagStrings") "DO_START_TAG")])
                                pure ()
                            let _ := (<- JR.call (<- JR.call (<- JR.getInherited this "FileAuthenticationTag" "pageContext") "getOut_0" #[]) "print_1" #[(<- JR.call this "validRole_0" #[])])
                            if JR.truth (<- JR.eq (<- JR.call (<- JR.getField this "command") "compareTo_1" #[(<- JR.getStatic "GLOBALS2" "PROCESSBODYIFAUTHENTICATED")]) (JV.int 0)) then
                                return (JR.asI (<- JR.getInherited this "FileAuthenticationTag" "EVAL_BODY_INCLUDE"))
                            else
                                return (JR.asI (<- JR.getInherited this "FileAuthenticationTag" "SKIP_BODY"))
                            pure ()
                        else
                            if JR.truth (<- JR.call (<- JR.getStatic "LogConfigTypes" "LOGGING") "contains_1" #[(<- JR.getField (<- JR.callStatic "LogConfigTypeFactory" "getInstance_0" #[]) "JSPTAG")]) then
                                let _ := (<- JR.call (<- JR.getField this "logUtil") "putF_3" #[(JV.str "Role is not valid - Processing new login"), this, (<- JR.getField (<- JR.getInherited this "FileAuthenticationTag" "tagStrings") "DO_START_TAG")])
                                pure ()
                            let _ := (<- JR.call (<- JR.call (<- JR.getInherited this "FileAuthenticationTag" "pageContext") "getOut_0" #[]) "print_1" #[(<- JR.call this "invalidRole_0" #[])])
                            if JR.truth (<- JR.eq (<- JR.call (<- JR.getField this "command") "compareTo_1" #[(<- JR.getStatic "GLOBALS2" "PROCESSBODYIFAUTHENTICATED")]) (JV.int 0)) then
                                return (JR.asI (<- JR.getInherited this "FileAuthenticationTag" "SKIP_BODY"))
                            else
                                return (JR.asI (<- JR.getInherited this "FileAuthenticationTag" "EVAL_BODY_INCLUDE"))
                            pure ()
                        pure ()
                    else
                        if JR.truth (<- JR.call (<- JR.getStatic "LogConfigTypes" "LOGGING") "contains_1" #[(<- JR.getField (<- JR.callStatic "LogConfigTypeFactory" "getInstance_0" #[]) "JSPTAG")]) then
                            let _ := (<- JR.call (<- JR.getField this "logUtil") "putF_3" #[(JV.str "Invalid Login"), this, (<- JR.getField (<- JR.getInherited this "FileAuthenticationTag" "tagStrings") "DO_START_TAG")])
                            pure ()
                        if JR.truth (<- JR.cand (<- JR.cand (<- JR.cand (<- JR.ne (<- JR.getField this "userName") JV.null) (do pure (<- JR.ne (<- JR.call (<- JR.getField this "userName") "compareTo_1" #[(<- JR.getField (<- JR.callStatic "StringUtil" "getInstance_0" #[]) "EMPTY_STRING")]) (JV.int 0)))) (do pure (<- JR.ne (<- JR.getField this "password") JV.null))) (do pure (<- JR.ne (<- JR.call (<- JR.getField this "password") "compareTo_1" #[(<- JR.getField (<- JR.callStatic "StringUtil" "getInstance_0" #[]) "EMPTY_STRING")]) (JV.int 0)))) then
                            let _ := (<- JR.call (<- JR.call (<- JR.getInherited this "FileAuthenticationTag" "pageContext") "getOut_0" #[]) "print_1" #[(JV.str "Sorry your username and/or password is invalid.<p>")])
                            pure ()
                        pure ()
                    if JR.truth (<- JR.call (<- JR.getStatic "LogConfigTypes" "LOGGING") "contains_1" #[(<- JR.getField (<- JR.callStatic "LogConfigTypeFactory" "getInstance_0" #[]) "JSPTAG")]) then
                        let mut l_stringBuffer : JV := (<- JR.new "StringMaker" #[])
                        let _ := (<- JR.call l_stringBuffer "append_1" #[(JV.str "Major authentication error - userName: ")])
                        let _ := (<- JR.call l_stringBuffer "append_1" #[(<- JR.getField this "userName")])
                        let _ := (<- JR.call l_stringBuffer "append_1" #[(JV.str " Password: ")])
                        let _ := (<- JR.call l_stringBuffer "append_1" #[(<- JR.getField this "password")])
                        let _ := (<- JR.call l_stringBuffer "append_1" #[(JV.str " Command: ")])
                        let _ := (<- JR.call l_stringBuffer "append_1" #[(<- JR.getField this "command")])
                        let _ := (<- JR.call (<- JR.getField this "logUtil") "putF_3" #[(<- JR.call l_stringBuffer "toString_0" #[]), this, (<- JR.getField (<- JR.getInherited this "FileAuthenticationTag" "tagStrings") "DO_START_TAG")])
                        pure ()
                    if JR.truth (<- JR.eq (<- JR.call (<- JR.getField this "command") "compareTo_1" #[(<- JR.getStatic "GLOBALS2" "PROCESSBODYIFAUTHENTICATED")]) (JV.int 0)) then
                        return (JR.asI (<- JR.getStatic "TagSupport" "SKIP_BODY"))
                    else
                        return (JR.asI (<- JR.getStatic "TagSupport" "EVAL_BODY_INCLUDE"))
                    pure ()
            pure ()
        return (JR.asI (<- JR.getInherited this "FileAuthenticationTag" "SKIP_BODY"))
    catch jex9 =>
        if (<- JR.isInstanceOfAny jex9 #["LicensingException"]) then
            let mut l_e : JV := jex9
            let _ := (<- JR.callStatic "AbResponseHandler" "sendJspTagLicensingRedirect_2" #[(<- JR.getInherited this "FileAuthenticationTag" "pageContext"), l_e])
            return (JR.asI (<- JR.getInherited this "FileAuthenticationTag" "SKIP_BODY"))
        else if (<- JR.isInstanceOfAny jex9 #["Exception"]) then
            let mut l_e : JV := jex9
            let _ := (<- JR.callStatic "AbResponseHandler" "sendJspTagRedirect_2" #[(<- JR.getInherited this "FileAuthenticationTag" "pageContext"), l_e])
            return (JR.asI (<- JR.getInherited this "FileAuthenticationTag" "SKIP_BODY"))
        else
            throw jex9
    pure JV.null


def jinit_0 (this : JV) (jargs : Array JV) : JM JV := do
    let _ <- JR.superInit "CustomTagSupport" this #[]
    let _ <- jfields this
    pure this

initialize JR.registerClass {
    name := "FileAuthenticationTag",
    javaName := "admin.tags.FileAuthenticationTag",
    super := "CustomTagSupport",
    interfaces := #[],
    isInterface := false,
    fields := #[("logUtil", JV.null), ("attemptsInteger", JV.null), ("weblisketSession", JV.null), ("request", JV.null), ("command", JV.null), ("userName", JV.null), ("password", JV.null), ("newPassword", JV.null), ("authenticated", JV.null), ("sessionUserName", JV.null), ("role", JV.null), ("timeout", JV.null), ("roles", JV.null)],
    statics := #[],
    methods := #[
        ("setCommand_1", #["String"], false, m_setCommand_1), 
        ("setUserName_1", #["String"], false, m_setUserName_1), 
        ("setPassword_1", #["String"], false, m_setPassword_1), 
        ("setNewPassword_1", #["String"], false, m_setNewPassword_1), 
        ("setRoles_1", #["BasicArrayList"], false, m_setRoles_1), 
        ("makeSessionValid_2", #["BasicUserRole", "String"], false, m_makeSessionValid_2), 
        ("getFormData_0", #[], false, m_getFormData_0), 
        ("nextAttempt_0", #[], false, m_nextAttempt_0), 
        ("changePassword_0", #[], false, m_changePassword_0), 
        ("invalidateSession_0", #[], false, m_invalidateSession_0), 
        ("isSessionOld_0", #[], false, m_isSessionOld_0), 
        ("isRarelyUsedSession_0", #[], false, m_isRarelyUsedSession_0), 
        ("isRoleValid_0", #[], false, m_isRoleValid_0), 
        ("validRole_0", #[], false, m_validRole_0), 
        ("invalidRole_0", #[], false, m_invalidRole_0), 
        ("isAuthenticationSessionValid_0", #[], false, m_isAuthenticationSessionValid_0), 
        ("processIfNewLogin_0", #[], false, m_processIfNewLogin_0), 
        ("processInvalidation_0", #[], false, m_processInvalidation_0), 
        ("doStartTag_0", #[], false, m_doStartTag_0), 
        ("jinit_0", #[], false, jinit_0)],
    fieldInit := jfields,
    clinit := jclinit }

end jclass_FileAuthenticationTag


