-- Generated Code Do Not Modify
-- package admin.taghelpers
import AllBinaryJava
set_option linter.unusedVariables false
set_option maxHeartbeats 0
set_option maxRecDepth 20000


namespace jclass_AuthenticationRequestHelper

def jfields (this : JV) : JM JV := do
    JR.setField this "logUtil" (<- JR.callStatic "LogUtil" "getInstance_0" #[])
    JR.setField this "abeClientInformation" (<- JR.callStatic "ServiceClientInformationInterfaceFactory" "getInstance_0" #[])
    pure JV.null

def jclinit : JM JV := do
    pure JV.null


def m_generateNewPassword_0 (this : JV) (jargs : Array JV) : JM JV := do
    if JR.truth (<- JR.cand (<- JR.ne (<- JR.getField this "weblisketSession") JV.null) (do pure (<- JR.ne (<- JR.call (<- JR.getField this "weblisketSession") "getId_0" #[]) JV.null))) then
        let mut l_startIndex : JV := (JR.asI (<- JR.call (<- JR.call (<- JR.getField this "weblisketSession") "getId_0" #[]) "length_0" #[]))
        if JR.truth (<- JR.ge l_startIndex (JV.int 8)) then
            return (<- JR.call (<- JR.call (<- JR.getField this "weblisketSession") "getId_0" #[]) "substring_1" #[(<- JR.sub l_startIndex (JV.int 8))])
        else
            throw (<- JR.new "Exception" #[(JV.str "Error Generating New Password")])
        pure ()
    else
        throw (<- JR.new "Exception" #[(JV.str "No Session Available For Generating New Password")])
    pure JV.null


def m_newPassword_0 (this : JV) (jargs : Array JV) : JM JV := do
    try
        let mut l_userName : JV := (<- JR.call (<- JR.getField this "request") "getParameter_1" #[(<- JR.getStatic "WeblisketSessionData" "REMOVABLEUSERNAME")])
        let mut l_email : JV := (<- JR.call (<- JR.getField this "request") "getParameter_1" #[(<- JR.getStatic "UserData" "MAINEMAIL")])
        if JR.truth (<- JR.call (<- JR.getStatic "LogConfigTypes" "LOGGING") "contains_1" #[(<- JR.getField (<- JR.callStatic "LogConfigTypeFactory" "getInstance_0" #[]) "TAGHELPER")]) then
            let _ := (<- JR.call (<- JR.getField this "logUtil") "putF_3" #[(<- JR.concat (JV.str "Generating New Password For: ") l_userName), this, (JV.str "newPassword()")])
            pure ()
        let mut l_userEntityInterface : JV := (<- JR.callStatic "UserEntityFactory" "getInstance_0" #[])
        let mut l_userInterface : JV := (<- JR.call l_userEntityInterface "getUser_1" #[l_userName])
        if JR.truth (<- JR.ne (<- JR.call (<- JR.call l_userInterface "getMainEmail_0" #[]) "compareTo_1" #[l_email]) (JV.int 0)) then
            if JR.truth (<- JR.cand (<- JR.ne (<- JR.call l_userInterface "getSecondaryEmail_0" #[]) JV.null) (do pure (<- JR.ne (<- JR.call (<- JR.call l_userInterface "getSecondaryEmail_0" #[]) "compareTo_1" #[l_email]) (JV.int 0)))) then
                if JR.truth (<- JR.call (<- JR.getStatic "LogConfigTypes" "LOGGING") "contains_1" #[(<- JR.getField (<- JR.callStatic "LogConfigTypeFactory" "getInstance_0" #[]) "TAGHELPER")]) then
                    let _ := (<- JR.call (<- JR.getField this "logUtil") "putF_3" #[(JV.str "Requested Email Is Not In User Profile"), this, (JV.str "newPassword()")])
                    pure ()
                return (JV.bool false)
            pure ()
        let mut l_newPassword : JV := (<- JR.call this "generateNewPassword_0" #[])
        let _ := (<- JR.call l_userInterface "setPassword_1" #[l_newPassword])
        let mut l_newPasswordHashMap : JV := (<- JR.call l_userInterface "toPasswordHashMap_0" #[])
        let _ := (<- JR.call (<- JR.callStatic "UserEntityFactory" "getInstance_0" #[]) "update_2" #[l_userName, l_newPasswordHashMap])
        let _ := (<- JR.call (<- JR.new "NewPasswordEmail" #[(<- JR.getField this "abeClientInformation"), l_userInterface, l_newPassword]) "process_0" #[])
        if JR.truth (<- JR.call (<- JR.getStatic "LogConfigTypes" "LOGGING") "contains_1" #[(<- JR.getField (<- JR.callStatic "LogConfigTypeFactory" "getInstance_0" #[]) "TAGHELPER")]) then
            let _ := (<- JR.call (<- JR.getField this "logUtil") "putF_3" #[(<- JR.concat (JV.str "Generated New Password For: ") l_userName), this, (JV.str "newPassword()")])
            pure ()
        return (JV.bool true)
    catch jex0 =>
        if (<- JR.isInstanceOfAny jex0 #["Exception"]) then
            let mut l_e : JV := jex0
            if JR.truth (<- JR.call (<- JR.getStatic "LogConfigTypes" "LOGGING") "contains_1" #[(<- JR.getField (<- JR.callStatic "LogConfigTypeFactory" "getInstance_0" #[]) "TAGHELPERERROR")]) then
                let _ := (<- JR.call (<- JR.getField this "logUtil") "put_4" #[(<- JR.getField (<- JR.getInherited this "AuthenticationRequestHelper" "commonStrings") "EXCEPTION"), this, (JV.str "newPassword()"), l_e])
                pure ()
            return (JV.bool false)
        else
            throw jex0
    pure JV.null


def m_changePassword_0 (this : JV) (jargs : Array JV) : JM JV := do
    try
        let mut l_userName : JV := (<- JR.call (<- JR.getField this "request") "getParameter_1" #[(<- JR.getStatic "WeblisketSessionData" "REMOVABLEUSERNAME")])
        let mut l_passwordString : JV := (<- JR.call (<- JR.getField this "request") "getParameter_1" #[(<- JR.getStatic "WeblisketSessionData" "REMOVABLEPASSWORD")])
        let mut l_newPassword : JV := (<- JR.call (<- JR.getField this "request") "getParameter_1" #[(<- JR.getStatic "WeblisketSessionData" "REMOVABLENEWPASSWORD")])
        let mut l_newReenteredPassword : JV := (<- JR.call (<- JR.getField this "request") "getParameter_1" #[(<- JR.getStatic "WeblisketSessionData" "REMOVABLEREENTERNEWPASSWORD")])
        if JR.truth (<- JR.call (<- JR.getStatic "LogConfigTypes" "LOGGING") "contains_1" #[(<- JR.getField (<- JR.callStatic "LogConfigTypeFactory" "getInstance_0" #[]) "TAGHELPER")]) then
            let _ := (<- JR.call (<- JR.getField this "logUtil") "putF_3" #[(<- JR.concat (JV.str "Changing Password For User: ") l_userName), this, (JV.str "changePassword()")])
            pure ()
        let mut l_password : JV := (<- JR.new "Password" #[l_newPassword])
        if JR.truth (JR.not (<- JR.call (<- JR.call l_password "isValid_0" #[]) "booleanValue_0" #[])) then
            if JR.truth (<- JR.call (<- JR.getStatic "LogConfigTypes" "LOGGING") "contains_1" #[(<- JR.getField (<- JR.callStatic "LogConfigTypeFactory" "getInstance_0" #[]) "TAGHELPER")]) then
                let _ := (<- JR.call (<- JR.getField this "logUtil") "putF_3" #[(JV.str "New Password Is Not Valid"), this, (JV.str "changePassword()")])
                pure ()
            return (JV.bool false)
        if JR.truth (<- JR.ne (<- JR.call l_newPassword "compareTo_1" #[l_newReenteredPassword]) (JV.int 0)) then
            if JR.truth (<- JR.call (<- JR.getStatic "LogConfigTypes" "LOGGING") "contains_1" #[(<- JR.getField (<- JR.callStatic "LogConfigTypeFactory" "getInstance_0" #[]) "TAGHELPER")]) then
                let _ := (<- JR.call (<- JR.getField this "logUtil") "putF_3" #[(JV.str "New Password Fields Do Not Match"), this, (JV.str "changePassword()")])
                pure ()
            return (JV.bool false)
        let mut l_sessionPassword : JV := (<- JR.call (<- JR.getField this "weblisketSession") "getPassword_0" #[])
        let mut l_userEntityInterface : JV := (<- JR.callStatic "UserEntityFactory" "getInstance_0" #[])
        let mut l_userInterface : JV := (<- JR.call l_userEntityInterface "getUser_1" #[l_userName])
        let mut l_login : JV := (<- JR.call l_userEntityInterface "login_2" #[l_userName, l_passwordString])
        if JR.truth (<- JR.eq (<- JR.call l_login "compareTo_1" #[(<- JR.getStatic "GLOBALS2" "LOGINSUCCESS")]) (JV.int 0)) then
            if JR.truth (<- JR.call (<- JR.getStatic "LogConfigTypes" "LOGGING") "contains_1" #[(<- JR.getField (<- JR.callStatic "LogConfigTypeFactory" "getInstance_0" #[]) "TAGHELPER")]) then
                let _ := (<- JR.call (<- JR.getField this "logUtil") "putF_3" #[(JV.str "Authentication Successful"), this, (JV.str "changePassword()")])
                pure ()
            let mut l_newPasswordHashMap : JV := (<- JR.call l_password "toHashMap_1" #[JV.null])
            let _ := (<- JR.call (<- JR.callStatic "UserEntityFactory" "getInstance_0" #[]) "update_2" #[l_userName, l_newPasswordHashMap])
            let _ := (<- JR.call (<- JR.new "NewPasswordEmail" #[(<- JR.getField this "abeClientInformation"), l_userInterface, l_newPassword]) "process_0" #[])
            return (JV.bool true)
        if JR.truth (<- JR.call (<- JR.getStatic "LogConfigTypes" "LOGGING") "contains_1" #[(<- JR.getField (<- JR.callStatic "LogConfigTypeFactory" "getInstance_0" #[]) "TAGHELPER")]) then
            let _ := (<- JR.call (<- JR.getField this "logUtil") "putF_3" #[(JV.str "Authentication Failed"), this, (JV.str "changePassword()")])
            pure ()
        return (JV.bool false)
    catch jex1 =>
        if (<- JR.isInstanceOfAny jex1 #["Exception"]) then
            let mut l_e : JV := jex1
            if JR.truth (<- JR.call (<- JR.getStatic "LogConfigTypes" "LOGGING") "contains_1" #[(<- JR.getField (<- JR.callStatic "LogConfigTypeFactory" "getInstance_0" #[]) "TAGHELPERERROR")]) then
                let _ := (<- JR.call (<- JR.getField this "logUtil") "put_4" #[(JV.str "Authentication Failed"), this, (JV.str "changePassword()"), l_e])
                pure ()
            return (JV.bool false)
        else
            throw jex1
    pure JV.null


def m_isRoleValid_3 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_userName : JV := (JR.arg jargs 0)
    let mut l_password : JV := (JR.arg jargs 1)
    let mut l_roles : JV := (JR.arg jargs 2)
    try
        let mut l_userEntityInterface : JV := (<- JR.callStatic "UserEntityFactory" "getInstance_0" #[])
        let mut l_userInterface : JV := (<- JR.call l_userEntityInterface "getUser_1" #[l_userName])
        if JR.truth (<- JR.eq (<- JR.call l_userInterface "getRole_0" #[]) JV.null) then
            if JR.truth (<- JR.call (<- JR.getStatic "LogConfigTypes" "LOGGING") "contains_1" #[(<- JR.getField (<- JR.callStatic "LogConfigTypeFactory" "getInstance_0" #[]) "TAGHELPER")]) then
                let _ := (<- JR.call (<- JR.getField this "logUtil") "putF_3" #[(<- JR.concat (<- JR.concat (<- JR.concat (JV.str "Role is null: ") (<- JR.call l_userInterface "getRole_0" #[])) (JV.str " Valid Roles: ")) (<- JR.call l_roles "toString_0" #[])), this, (JV.str "isRoleValid()")])
                pure ()
            return (JV.bool false)
        let mut l_basicUserRoleArray : JV := (<- JR.call l_roles "toArray_0" #[])
        let mut l_size : JV := (JR.asI (<- JR.alen l_basicUserRoleArray))
        if true then
            let mut l_index : JV := (JR.asI (JV.int 0))
            repeat
                if !(JR.truth (<- JR.lt l_index l_size)) then break
                let mut l_nextRole : JV := (<- JR.aget l_basicUserRoleArray l_index)
                if JR.truth (<- JR.call (<- JR.call (<- JR.call l_userInterface "getRole_0" #[]) "getBasicUserRole_0" #[]) "equals_1" #[l_nextRole]) then
                    let _ := (<- JR.call l_userInterface "validateSession_1" #[(<- JR.getField this "weblisketSession")])
                    let _ := (<- JR.call (<- JR.getField this "request") "removeAttribute_1" #[(<- JR.getStatic "WeblisketSessionData" "REMOVABLEUSERNAME")])
                    let _ := (<- JR.call (<- JR.getField this "request") "removeAttribute_1" #[(<- JR.getStatic "WeblisketSessionData" "REMOVABLEPASSWORD")])
                    return (JV.bool true)
                l_index := (JR.inc l_index)
                pure ()
            pure ()
        if JR.truth (<- JR.call (<- JR.getStatic "LogConfigTypes" "LOGGING") "contains_1" #[(<- JR.getField (<- JR.callStatic "LogConfigTypeFactory" "getInstance_0" #[]) "TAGHELPER")]) then
            let mut l_stringBuffer : JV := (<- JR.new "StringMaker" #[])
            let _ := (<- JR.call l_stringBuffer "append_1" #[(JV.str "Role is not valid: ")])
            let _ := (<- JR.call l_stringBuffer "append_1" #[(<- JR.call (<- JR.call l_userInterface "getRole_0" #[]) "toString_0" #[])])
            let _ := (<- JR.call l_stringBuffer "append_1" #[(JV.str " Valid Roles: ")])
            let _ := (<- JR.call l_stringBuffer "append_1" #[(<- JR.call l_roles "toString_0" #[])])
            let _ := (<- JR.call (<- JR.getField this "logUtil") "putF_3" #[(<- JR.call l_stringBuffer "toString_0" #[]), this, (JV.str "isRoleValid()")])
            pure ()
        return (JV.bool false)
    catch jex2 =>
        if (<- JR.isInstanceOfAny jex2 #["Exception"]) then
            let mut l_e : JV := jex2
            if JR.truth (<- JR.call (<- JR.getStatic "LogConfigTypes" "LOGGING") "contains_1" #[(<- JR.getField (<- JR.callStatic "LogConfigTypeFactory" "getInstance_0" #[]) "TAGHELPERERROR")]) then
                let _ := (<- JR.call (<- JR.getField this "logUtil") "put_4" #[(<- JR.getField (<- JR.getInherited this "AuthenticationRequestHelper" "commonStrings") "EXCEPTION"), this, (JV.str "isRoleValid()"), l_e])
                pure ()
            return (JV.bool false)
        else
            throw jex2
    pure JV.null


def jinit_2_HashMap_PageContext (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_hashMap : JV := (JR.arg jargs 0)
    let mut l_pageContext : JV := (JR.arg jargs 1)
    let _ <- JR.superInit "TagHelper" this #[]
    let _ <- jfields this
    JR.setField this "weblisketSession" (<- JR.new "WeblisketSession" #[l_hashMap, l_pageContext])
    JR.setField this "request" (<- JR.call l_pageContext "getRequest_0" #[])
    pure this


def jinit_2_HashMap_HttpServletRequest (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_hashMap : JV := (JR.arg jargs 0)
    let mut l_httpServletRequest : JV := (JR.arg jargs 1)
    let _ <- JR.superInit "TagHelper" this #[]
    let _ <- jfields this
    JR.setField this "weblisketSession" (<- JR.new "WeblisketSession" #[l_hashMap, l_httpServletRequest])
    JR.setField this "request" l_httpServletRequest
    pure this

initialize JR.registerClass {
    name := "AuthenticationRequestHelper",
    javaName := "admin.taghelpers.AuthenticationRequestHelper",
    super := "TagHelper",
    interfaces := #[],
    isInterface := false,
    fields := #[("logUtil", JV.null), ("abeClientInformation", JV.null), ("weblisketSession", JV.null), ("request", JV.null)],
    statics := #[],
    methods := #[
        ("generateNewPassword_0", #[], false, m_generateNewPassword_0), 
        ("newPassword_0", #[], false, m_newPassword_0), 
        ("changePassword_0", #[], false, m_changePassword_0), 
        ("isRoleValid_3", #["String", "String", "BasicArrayList"], false, m_isRoleValid_3), 
        ("jinit_2", #["HashMap", "PageContext"], false, jinit_2_HashMap_PageContext), 
        ("jinit_2", #["HashMap", "HttpServletRequest"], false, jinit_2_HashMap_HttpServletRequest)],
    fieldInit := jfields,
    clinit := jclinit }

end jclass_AuthenticationRequestHelper


