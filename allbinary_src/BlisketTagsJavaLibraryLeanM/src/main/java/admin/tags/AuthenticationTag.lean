-- Generated Code Do Not Modify
-- package admin.tags
import AllBinaryJava
set_option linter.unusedVariables false
set_option maxHeartbeats 0
set_option maxRecDepth 20000


namespace jclass_AuthenticationTag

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


def m_changePassword_0 (this : JV) (jargs : Array JV) : JM JV := do
    try
        let mut l_anyType : JV := (<- JR.call (<- JR.new "AuthenticationRequestHelperFactory" #[]) "getInstance_2" #[(<- JR.getField this "propertiesHashMap"), (<- JR.getInherited this "AuthenticationTag" "pageContext")])
        let mut l_addressHelperClass : JV := (<- JR.call l_anyType "getClass_0" #[])
        let mut l_method : JV := (<- JR.call l_addressHelperClass "getMethod_2" #[(JV.str "changePassword"), JV.null])
        let mut l_result : JV := (<- JR.call l_method "invoke_2" #[l_anyType, JV.null])
        return (<- JR.call l_result "booleanValue_0" #[])
    catch jex0 =>
        if (<- JR.isInstanceOfAny jex0 #["LicensingException"]) then
            let mut l_e : JV := jex0
            throw l_e
        else if (<- JR.isInstanceOfAny jex0 #["Exception"]) then
            let mut l_e : JV := jex0
            if JR.truth (<- JR.call (<- JR.getStatic "LogConfigTypes" "LOGGING") "contains_1" #[(<- JR.getField (<- JR.callStatic "LogConfigTypeFactory" "getInstance_0" #[]) "JSPTAGERROR")]) then
                let _ := (<- JR.call (<- JR.getField this "logUtil") "put_4" #[(<- JR.getField (<- JR.getInherited this "AuthenticationTag" "commonStrings") "EXCEPTION"), this, (JV.str "changePassword()"), l_e])
                pure ()
            return (JV.bool false)
        else
            throw jex0
    pure JV.null


def m_newPassword_0 (this : JV) (jargs : Array JV) : JM JV := do
    try
        let mut l_anyType : JV := (<- JR.call (<- JR.new "AuthenticationRequestHelperFactory" #[]) "getInstance_2" #[(<- JR.getField this "propertiesHashMap"), (<- JR.getInherited this "AuthenticationTag" "pageContext")])
        let mut l_addressHelperClass : JV := (<- JR.call l_anyType "getClass_0" #[])
        let mut l_method : JV := (<- JR.call l_addressHelperClass "getMethod_2" #[(JV.str "newPassword"), JV.null])
        let mut l_result : JV := (<- JR.call l_method "invoke_2" #[l_anyType, JV.null])
        return (<- JR.call l_result "booleanValue_0" #[])
    catch jex1 =>
        if (<- JR.isInstanceOfAny jex1 #["LicensingException"]) then
            let mut l_e : JV := jex1
            throw l_e
        else if (<- JR.isInstanceOfAny jex1 #["Exception"]) then
            let mut l_e : JV := jex1
            if JR.truth (<- JR.call (<- JR.getStatic "LogConfigTypes" "LOGGING") "contains_1" #[(<- JR.getField (<- JR.callStatic "LogConfigTypeFactory" "getInstance_0" #[]) "JSPTAGERROR")]) then
                let _ := (<- JR.call (<- JR.getField this "logUtil") "put_4" #[(<- JR.getField (<- JR.getInherited this "AuthenticationTag" "commonStrings") "EXCEPTION"), this, (JV.str "newPassword()"), l_e])
                pure ()
            return (JV.bool false)
        else
            throw jex1
    pure JV.null


def m_invalidateSession_0 (this : JV) (jargs : Array JV) : JM JV := do
    try
        let mut l_anyType : JV := (<- JR.call (<- JR.new "AuthenticationHelperFactory" #[]) "getInstance_2" #[(<- JR.getField this "propertiesHashMap"), (<- JR.getInherited this "AuthenticationTag" "pageContext")])
        let mut l_addressHelperClass : JV := (<- JR.call l_anyType "getClass_0" #[])
        let mut l_method : JV := (<- JR.call l_addressHelperClass "getMethod_2" #[(JV.str "invalidateSession"), JV.null])
        let mut l_resultInteger : JV := (<- JR.call l_method "invoke_2" #[l_anyType, JV.null])
        return (JR.asI (<- JR.call l_resultInteger "intValue_0" #[]))
    catch jex2 =>
        if (<- JR.isInstanceOfAny jex2 #["LicensingException"]) then
            let mut l_e : JV := jex2
            throw l_e
        else if (<- JR.isInstanceOfAny jex2 #["Exception"]) then
            let mut l_e : JV := jex2
            if JR.truth (<- JR.call (<- JR.getStatic "LogConfigTypes" "LOGGING") "contains_1" #[(<- JR.getField (<- JR.callStatic "LogConfigTypeFactory" "getInstance_0" #[]) "JSPTAGERROR")]) then
                let _ := (<- JR.call (<- JR.getField this "logUtil") "put_4" #[(<- JR.getField (<- JR.getInherited this "AuthenticationTag" "commonStrings") "EXCEPTION"), this, (JV.str "invalidateSession()"), l_e])
                pure ()
            return (JR.asI (<- JR.getStatic "TagSupport" "SKIP_BODY"))
        else
            throw jex2
    pure JV.null


def m_isSessionOld_0 (this : JV) (jargs : Array JV) : JM JV := do
    try
        let mut l_anyType : JV := (<- JR.call (<- JR.new "AuthenticationHelperFactory" #[]) "getInstance_2" #[(<- JR.getField this "propertiesHashMap"), (<- JR.getInherited this "AuthenticationTag" "pageContext")])
        let mut l_helperClass : JV := (<- JR.call l_anyType "getClass_0" #[])
        let mut l_method : JV := (<- JR.call l_helperClass "getMethod_2" #[(JV.str "isSessionOld"), JV.null])
        let mut l_resultBoolean : JV := (<- JR.call l_method "invoke_2" #[l_anyType, JV.null])
        return (<- JR.call l_resultBoolean "booleanValue_0" #[])
    catch jex3 =>
        if (<- JR.isInstanceOfAny jex3 #["LicensingException"]) then
            let mut l_e : JV := jex3
            throw l_e
        else if (<- JR.isInstanceOfAny jex3 #["Exception"]) then
            let mut l_e : JV := jex3
            if JR.truth (<- JR.call (<- JR.getStatic "LogConfigTypes" "LOGGING") "contains_1" #[(<- JR.getField (<- JR.callStatic "LogConfigTypeFactory" "getInstance_0" #[]) "JSPTAGERROR")]) then
                let _ := (<- JR.call (<- JR.getField this "logUtil") "put_4" #[(<- JR.getField (<- JR.getInherited this "AuthenticationTag" "commonStrings") "EXCEPTION"), this, (JV.str "isSessionOld()"), l_e])
                pure ()
            return (JV.bool false)
        else
            throw jex3
    pure JV.null


def m_isRoleValid_0 (this : JV) (jargs : Array JV) : JM JV := do
    try
        let mut l_anyType : JV := (<- JR.call (<- JR.new "AuthenticationRequestHelperFactory" #[]) "getInstance_2" #[(<- JR.getField this "propertiesHashMap"), (<- JR.getInherited this "AuthenticationTag" "pageContext")])
        let mut l_addressHelperClass : JV := (<- JR.call l_anyType "getClass_0" #[])
        let mut l_methodParams : JV := (<- JR.arrayOf "L" #[(<- JR.call (<- JR.getField this "userName") "getClass_0" #[]), (<- JR.call (<- JR.getField this "password") "getClass_0" #[]), (<- JR.call (<- JR.getField this "roles") "getClass_0" #[])])
        let mut l_method : JV := (<- JR.call l_addressHelperClass "getMethod_2" #[(JV.str "isRoleValid"), l_methodParams])
        let mut l_methodArgs : JV := (<- JR.arrayOf "L" #[(<- JR.getField this "userName"), (<- JR.getField this "password"), (<- JR.getField this "roles")])
        let mut l_resultBoolean : JV := (<- JR.call l_method "invoke_2" #[l_anyType, l_methodArgs])
        return (<- JR.call l_resultBoolean "booleanValue_0" #[])
    catch jex4 =>
        if (<- JR.isInstanceOfAny jex4 #["LicensingException"]) then
            let mut l_e : JV := jex4
            throw l_e
        else if (<- JR.isInstanceOfAny jex4 #["Exception"]) then
            let mut l_e : JV := jex4
            if JR.truth (<- JR.call (<- JR.getStatic "LogConfigTypes" "LOGGING") "contains_1" #[(<- JR.getField (<- JR.callStatic "LogConfigTypeFactory" "getInstance_0" #[]) "JSPTAGERROR")]) then
                let _ := (<- JR.call (<- JR.getField this "logUtil") "put_4" #[(<- JR.getField (<- JR.getInherited this "AuthenticationTag" "commonStrings") "EXCEPTION"), this, (JV.str "isRoleValid()"), l_e])
                pure ()
            return (JV.bool false)
        else
            throw jex4
    pure JV.null


def m_validRole_0 (this : JV) (jargs : Array JV) : JM JV := do
    try
        let mut l_anyType : JV := (<- JR.call (<- JR.new "AuthenticationHelperFactory" #[]) "getInstance_2" #[(<- JR.getField this "propertiesHashMap"), (<- JR.getInherited this "AuthenticationTag" "pageContext")])
        let mut l_addressHelperClass : JV := (<- JR.call l_anyType "getClass_0" #[])
        let mut l_method : JV := (<- JR.call l_addressHelperClass "getMethod_2" #[(JV.str "validRole"), JV.null])
        let mut l_result : JV := (<- JR.call l_method "invoke_2" #[l_anyType, JV.null])
        return l_result
    catch jex5 =>
        if (<- JR.isInstanceOfAny jex5 #["LicensingException"]) then
            let mut l_e : JV := jex5
            throw l_e
        else if (<- JR.isInstanceOfAny jex5 #["Exception"]) then
            let mut l_e : JV := jex5
            let mut l_error : JV := (JV.str "Failed to set valid role")
            if JR.truth (<- JR.call (<- JR.getStatic "LogConfigTypes" "LOGGING") "contains_1" #[(<- JR.getField (<- JR.callStatic "LogConfigTypeFactory" "getInstance_0" #[]) "JSPTAGERROR")]) then
                let _ := (<- JR.call (<- JR.getField this "logUtil") "put_4" #[(<- JR.getField (<- JR.getInherited this "AuthenticationTag" "commonStrings") "EXCEPTION"), this, (JV.str "validRole()"), l_e])
                pure ()
            return l_error
        else
            throw jex5
    pure JV.null


def m_invalidRole_0 (this : JV) (jargs : Array JV) : JM JV := do
    try
        let mut l_anyType : JV := (<- JR.call (<- JR.new "AuthenticationHelperFactory" #[]) "getInstance_2" #[(<- JR.getField this "propertiesHashMap"), (<- JR.getInherited this "AuthenticationTag" "pageContext")])
        let mut l_addressHelperClass : JV := (<- JR.call l_anyType "getClass_0" #[])
        let mut l_method : JV := (<- JR.call l_addressHelperClass "getMethod_2" #[(JV.str "invalidRole"), JV.null])
        let mut l_result : JV := (<- JR.call l_method "invoke_2" #[l_anyType, JV.null])
        return l_result
    catch jex6 =>
        if (<- JR.isInstanceOfAny jex6 #["LicensingException"]) then
            let mut l_e : JV := jex6
            throw l_e
        else if (<- JR.isInstanceOfAny jex6 #["Exception"]) then
            let mut l_e : JV := jex6
            let mut l_error : JV := (JV.str "Failed to set role invalid")
            if JR.truth (<- JR.call (<- JR.getStatic "LogConfigTypes" "LOGGING") "contains_1" #[(<- JR.getField (<- JR.callStatic "LogConfigTypeFactory" "getInstance_0" #[]) "JSPTAGERROR")]) then
                let _ := (<- JR.call (<- JR.getField this "logUtil") "put_4" #[(<- JR.getField (<- JR.getInherited this "AuthenticationTag" "commonStrings") "EXCEPTION"), this, (JV.str "invalidRole()"), l_e])
                pure ()
            return l_error
        else
            throw jex6
    pure JV.null


def m_isAuthenticationSessionValid_0 (this : JV) (jargs : Array JV) : JM JV := do
    try
        let mut l_anyType : JV := (<- JR.call (<- JR.new "AuthenticationHelperFactory" #[]) "getInstance_2" #[(<- JR.getField this "propertiesHashMap"), (<- JR.getInherited this "AuthenticationTag" "pageContext")])
        let mut l_addressHelperClass : JV := (<- JR.call l_anyType "getClass_0" #[])
        let mut l_methodParams : JV := (<- JR.arrayOf "L" #[(<- JR.call (<- JR.getField this "roles") "getClass_0" #[])])
        let mut l_method : JV := (<- JR.call l_addressHelperClass "getMethod_2" #[(JV.str "isAuthenticationSessionValid"), l_methodParams])
        let mut l_methodArgs : JV := (<- JR.arrayOf "L" #[(<- JR.getField this "roles")])
        let mut l_resultBoolean : JV := (<- JR.call l_method "invoke_2" #[l_anyType, l_methodArgs])
        return (<- JR.call l_resultBoolean "booleanValue_0" #[])
    catch jex7 =>
        if (<- JR.isInstanceOfAny jex7 #["LicensingException"]) then
            let mut l_e : JV := jex7
            throw l_e
        else if (<- JR.isInstanceOfAny jex7 #["Exception"]) then
            let mut l_e : JV := jex7
            if JR.truth (<- JR.call (<- JR.getStatic "LogConfigTypes" "LOGGING") "contains_1" #[(<- JR.getField (<- JR.callStatic "LogConfigTypeFactory" "getInstance_0" #[]) "JSPTAGERROR")]) then
                let _ := (<- JR.call (<- JR.getField this "logUtil") "put_4" #[(<- JR.getField (<- JR.getInherited this "AuthenticationTag" "commonStrings") "EXCEPTION"), this, (JV.str "isAuthenticationSessionValid()"), l_e])
                pure ()
            return (JV.bool false)
        else
            throw jex7
    pure JV.null


def m_processIfNewLogin_0 (this : JV) (jargs : Array JV) : JM JV := do
    try
        let mut l_anyType : JV := (<- JR.call (<- JR.new "AuthenticationHelperFactory" #[]) "getInstance_2" #[(<- JR.getField this "propertiesHashMap"), (<- JR.getInherited this "AuthenticationTag" "pageContext")])
        let mut l_helperClass : JV := (<- JR.call l_anyType "getClass_0" #[])
        let mut l_methodParams : JV := (<- JR.arrayOf "L" #[(<- JR.call (<- JR.getField this "userName") "getClass_0" #[]), (<- JR.call (<- JR.getField this "password") "getClass_0" #[])])
        let mut l_method : JV := (<- JR.call l_helperClass "getMethod_2" #[(JV.str "processIfNewLogin"), l_methodParams])
        let mut l_methodArgs : JV := (<- JR.arrayOf "L" #[(<- JR.getField this "userName"), (<- JR.getField this "password")])
        let mut l_resultBoolean : JV := (<- JR.call l_method "invoke_2" #[l_anyType, l_methodArgs])
        return (<- JR.call l_resultBoolean "booleanValue_0" #[])
    catch jex8 =>
        if (<- JR.isInstanceOfAny jex8 #["LicensingException"]) then
            let mut l_e : JV := jex8
            throw l_e
        else if (<- JR.isInstanceOfAny jex8 #["Exception"]) then
            let mut l_e : JV := jex8
            if JR.truth (<- JR.call (<- JR.getStatic "LogConfigTypes" "LOGGING") "contains_1" #[(<- JR.getField (<- JR.callStatic "LogConfigTypeFactory" "getInstance_0" #[]) "JSPTAGERROR")]) then
                let _ := (<- JR.call (<- JR.getField this "logUtil") "put_4" #[(<- JR.getField (<- JR.getInherited this "AuthenticationTag" "commonStrings") "EXCEPTION"), this, (JV.str "processIfNewLogin()"), l_e])
                pure ()
            return (JV.bool false)
        else
            throw jex8
    pure JV.null


def m_processInvalidation_0 (this : JV) (jargs : Array JV) : JM JV := do
    try
        let mut l_anyType : JV := (<- JR.call (<- JR.new "AuthenticationHelperFactory" #[]) "getInstance_2" #[(<- JR.getField this "propertiesHashMap"), (<- JR.getInherited this "AuthenticationTag" "pageContext")])
        let mut l_addressHelperClass : JV := (<- JR.call l_anyType "getClass_0" #[])
        let mut l_method : JV := (<- JR.call l_addressHelperClass "getMethod_2" #[(JV.str "processInvalidation"), JV.null])
        let mut l_resultBoolean : JV := (<- JR.call l_method "invoke_2" #[l_anyType, JV.null])
        return (<- JR.call l_resultBoolean "booleanValue_0" #[])
    catch jex9 =>
        if (<- JR.isInstanceOfAny jex9 #["LicensingException"]) then
            let mut l_e : JV := jex9
            throw l_e
        else if (<- JR.isInstanceOfAny jex9 #["Exception"]) then
            let mut l_e : JV := jex9
            if JR.truth (<- JR.call (<- JR.getStatic "LogConfigTypes" "LOGGING") "contains_1" #[(<- JR.getField (<- JR.callStatic "LogConfigTypeFactory" "getInstance_0" #[]) "JSPTAGERROR")]) then
                let _ := (<- JR.call (<- JR.getField this "logUtil") "put_4" #[(<- JR.getField (<- JR.getInherited this "AuthenticationTag" "commonStrings") "EXCEPTION"), this, (JV.str "isSetToInvalidate()"), l_e])
                pure ()
            return (JV.bool false)
        else
            throw jex9
    pure JV.null


def m_doStartTag_0 (this : JV) (jargs : Array JV) : JM JV := do
    try
        let mut l_stringUtil : JV := (<- JR.callStatic "StringUtil" "getInstance_0" #[])
        if JR.truth (<- JR.call (<- JR.getStatic "LogConfigTypes" "LOGGING") "contains_1" #[(<- JR.getField (<- JR.callStatic "LogConfigTypeFactory" "getInstance_0" #[]) "JSPTAG")]) then
            let mut l_request : JV := (<- JR.call (<- JR.getInherited this "AuthenticationTag" "pageContext") "getRequest_0" #[])
            let mut l_stringBuffer : JV := (<- JR.new "StringMaker" #[])
            let _ := (<- JR.call l_stringBuffer "append_1" #[(JV.str " Request URI: ")])
            let _ := (<- JR.call l_stringBuffer "append_1" #[(<- JR.call l_request "getRequestURI_0" #[])])
            let _ := (<- JR.call (<- JR.getField this "logUtil") "putF_3" #[(<- JR.call l_stringBuffer "toString_0" #[]), this, (<- JR.getField (<- JR.getInherited this "AuthenticationTag" "tagStrings") "DO_START_TAG")])
            pure ()
        if JR.truth (<- JR.ne (<- JR.getField this "command") JV.null) then
            JR.setField this "propertiesHashMap" (<- JR.call (<- JR.callStatic "StdUtil" "getInstance_0" #[]) "createHashMap_0" #[])
            if JR.truth (<- JR.eq (<- JR.call (<- JR.getField this "command") "compareTo_1" #[(<- JR.getStatic "GLOBALS2" "NEWPASSWORD")]) (JV.int 0)) then
                if JR.truth (<- JR.call (<- JR.getStatic "LogConfigTypes" "LOGGING") "contains_1" #[(<- JR.getField (<- JR.callStatic "LogConfigTypeFactory" "getInstance_0" #[]) "JSPTAG")]) then
                    let _ := (<- JR.call (<- JR.getField this "logUtil") "putF_3" #[(JV.str "New Password"), this, (<- JR.getField (<- JR.getInherited this "AuthenticationTag" "tagStrings") "DO_START_TAG")])
                    pure ()
                if JR.truth (JR.not (<- JR.call this "newPassword_0" #[])) then
                    let _ := (<- JR.call (<- JR.call (<- JR.getInherited this "AuthenticationTag" "pageContext") "getOut_0" #[]) "print_1" #[(JV.str "New Password Request Failed.<p/>")])
                    return (JR.asI (<- JR.getInherited this "AuthenticationTag" "EVAL_BODY_INCLUDE"))
                else
                    let _ := (<- JR.call (<- JR.call (<- JR.getInherited this "AuthenticationTag" "pageContext") "getOut_0" #[]) "print_1" #[(JV.str "New Password Was Sent.<p/>")])
                    return (JR.asI (<- JR.getInherited this "AuthenticationTag" "SKIP_BODY"))
                pure ()
            else
                if JR.truth (<- JR.eq (<- JR.call (<- JR.getField this "command") "compareTo_1" #[(<- JR.getStatic "GLOBALS2" "CHANGEPASSWORD")]) (JV.int 0)) then
                    if JR.truth (<- JR.call (<- JR.getStatic "LogConfigTypes" "LOGGING") "contains_1" #[(<- JR.getField (<- JR.callStatic "LogConfigTypeFactory" "getInstance_0" #[]) "JSPTAG")]) then
                        let _ := (<- JR.call (<- JR.getField this "logUtil") "putF_3" #[(JV.str "Change Password"), this, (<- JR.getField (<- JR.getInherited this "AuthenticationTag" "tagStrings") "DO_START_TAG")])
                        pure ()
                    if JR.truth (JR.not (<- JR.call this "changePassword_0" #[])) then
                        let _ := (<- JR.call (<- JR.call (<- JR.getInherited this "AuthenticationTag" "pageContext") "getOut_0" #[]) "print_1" #[(JV.str "Password Change Attempt Failed.<p/>")])
                        return (JR.asI (<- JR.getInherited this "AuthenticationTag" "EVAL_BODY_INCLUDE"))
                    else
                        let _ := (<- JR.call (<- JR.call (<- JR.getInherited this "AuthenticationTag" "pageContext") "getOut_0" #[]) "print_1" #[(JV.str "Password Changed Successfully.<p/>")])
                        return (JR.asI (<- JR.getInherited this "AuthenticationTag" "SKIP_BODY"))
                    pure ()
                else
                    if JR.truth (<- JR.eq (<- JR.call (<- JR.getField this "command") "compareTo_1" #[(<- JR.getStatic "WeblisketSessionData" "INVALIDATESESSION")]) (JV.int 0)) then
                        if JR.truth (<- JR.call (<- JR.getStatic "LogConfigTypes" "LOGGING") "contains_1" #[(<- JR.getField (<- JR.callStatic "LogConfigTypeFactory" "getInstance_0" #[]) "JSPTAG")]) then
                            let _ := (<- JR.call (<- JR.getField this "logUtil") "putF_3" #[(JV.str "INVALIDATESESSION"), this, (<- JR.getField (<- JR.getInherited this "AuthenticationTag" "tagStrings") "DO_START_TAG")])
                            pure ()
                        return (JR.asI (<- JR.call this "invalidateSession_0" #[]))
                    else
                        if JR.truth (<- JR.call this "isSessionOld_0" #[]) then
                            if JR.truth (<- JR.call this "processInvalidation_0" #[]) then
                                if JR.truth (<- JR.call (<- JR.getStatic "LogConfigTypes" "LOGGING") "contains_1" #[(<- JR.getField (<- JR.callStatic "LogConfigTypeFactory" "getInstance_0" #[]) "JSPTAG")]) then
                                    let _ := (<- JR.call (<- JR.getField this "logUtil") "putF_3" #[(JV.str "Processing Invalidation"), this, (<- JR.getField (<- JR.getInherited this "AuthenticationTag" "tagStrings") "DO_START_TAG")])
                                    pure ()
                                let _ := (<- JR.call (<- JR.call (<- JR.getInherited this "AuthenticationTag" "pageContext") "getOut_0" #[]) "print_1" #[(JV.str "Please login again.<p>")])
                                if JR.truth (<- JR.eq (<- JR.call (<- JR.getField this "command") "compareTo_1" #[(<- JR.getStatic "GLOBALS2" "PROCESSBODYIFAUTHENTICATED")]) (JV.int 0)) then
                                    return (JR.asI (<- JR.getStatic "TagSupport" "SKIP_BODY"))
                                else
                                    return (JR.asI (<- JR.getStatic "TagSupport" "EVAL_BODY_INCLUDE"))
                                pure ()
                            else
                                if JR.truth (<- JR.call (<- JR.getStatic "LogConfigTypes" "LOGGING") "contains_1" #[(<- JR.getField (<- JR.callStatic "LogConfigTypeFactory" "getInstance_0" #[]) "JSPTAG")]) then
                                    let _ := (<- JR.call (<- JR.getField this "logUtil") "putF_3" #[(JV.str "Preparing session for invalidation"), this, (<- JR.getField (<- JR.getInherited this "AuthenticationTag" "tagStrings") "DO_START_TAG")])
                                    pure ()
                                if JR.truth (<- JR.eq (<- JR.call (<- JR.getField this "command") "compareTo_1" #[(<- JR.getStatic "GLOBALS2" "PROCESSBODYIFAUTHENTICATED")]) (JV.int 0)) then
                                    return (JR.asI (<- JR.getStatic "TagSupport" "SKIP_BODY"))
                                else
                                    return (JR.asI (<- JR.getStatic "TagSupport" "EVAL_BODY_INCLUDE"))
                                pure ()
                            pure ()
                        if JR.truth (<- JR.cand (<- JR.cand (<- JR.cand ((<- JR.cor (<- JR.eq (<- JR.getField this "userName") JV.null) (do pure (<- JR.eq (<- JR.call (<- JR.getField this "userName") "compareTo_1" #[(<- JR.getField l_stringUtil "EMPTY_STRING")]) (JV.int 0))))) (do pure ((<- JR.cor (<- JR.eq (<- JR.getField this "password") JV.null) (do pure (<- JR.eq (<- JR.call (<- JR.getField this "password") "compareTo_1" #[(<- JR.getField l_stringUtil "EMPTY_STRING")]) (JV.int 0))))))) (do pure (<- JR.ne (<- JR.getField this "roles") JV.null))) (do pure (<- JR.call this "isAuthenticationSessionValid_0" #[]))) then
                            if JR.truth (<- JR.call (<- JR.getStatic "LogConfigTypes" "LOGGING") "contains_1" #[(<- JR.getField (<- JR.callStatic "LogConfigTypeFactory" "getInstance_0" #[]) "JSPTAG")]) then
                                let _ := (<- JR.call (<- JR.getField this "logUtil") "putF_3" #[(JV.str "Authenticated session is valid"), this, (<- JR.getField (<- JR.getInherited this "AuthenticationTag" "tagStrings") "DO_START_TAG")])
                                pure ()
                            if JR.truth (<- JR.eq (<- JR.call (<- JR.getField this "command") "compareTo_1" #[(<- JR.getStatic "GLOBALS2" "PROCESSBODYIFAUTHENTICATED")]) (JV.int 0)) then
                                return (JR.asI (<- JR.getStatic "TagSupport" "EVAL_BODY_INCLUDE"))
                            else
                                return (JR.asI (<- JR.getStatic "TagSupport" "SKIP_BODY"))
                            pure ()
                        if JR.truth (<- JR.cand (<- JR.cand (<- JR.ne (<- JR.getField this "userName") JV.null) (do pure (<- JR.ne (<- JR.getField this "password") JV.null))) (do pure (<- JR.call this "processIfNewLogin_0" #[]))) then
                            if JR.truth (<- JR.call (<- JR.getStatic "LogConfigTypes" "LOGGING") "contains_1" #[(<- JR.getField (<- JR.callStatic "LogConfigTypeFactory" "getInstance_0" #[]) "JSPTAG")]) then
                                let _ := (<- JR.call (<- JR.getField this "logUtil") "putF_3" #[(JV.str "Processing new login."), this, (<- JR.getField (<- JR.getInherited this "AuthenticationTag" "tagStrings") "DO_START_TAG")])
                                pure ()
                            if JR.truth (<- JR.call this "isRoleValid_0" #[]) then
                                if JR.truth (<- JR.call (<- JR.getStatic "LogConfigTypes" "LOGGING") "contains_1" #[(<- JR.getField (<- JR.callStatic "LogConfigTypeFactory" "getInstance_0" #[]) "JSPTAG")]) then
                                    let _ := (<- JR.call (<- JR.getField this "logUtil") "putF_3" #[(JV.str "Role is valid - Processing new login"), this, (<- JR.getField (<- JR.getInherited this "AuthenticationTag" "tagStrings") "DO_START_TAG")])
                                    pure ()
                                let _ := (<- JR.call (<- JR.call (<- JR.getInherited this "AuthenticationTag" "pageContext") "getOut_0" #[]) "print_1" #[(<- JR.call this "validRole_0" #[])])
                                if JR.truth (<- JR.eq (<- JR.call (<- JR.getField this "command") "compareTo_1" #[(<- JR.getStatic "GLOBALS2" "PROCESSBODYIFAUTHENTICATED")]) (JV.int 0)) then
                                    return (JR.asI (<- JR.getInherited this "AuthenticationTag" "EVAL_BODY_INCLUDE"))
                                else
                                    return (JR.asI (<- JR.getInherited this "AuthenticationTag" "SKIP_BODY"))
                                pure ()
                            else
                                if JR.truth (<- JR.call (<- JR.getStatic "LogConfigTypes" "LOGGING") "contains_1" #[(<- JR.getField (<- JR.callStatic "LogConfigTypeFactory" "getInstance_0" #[]) "JSPTAG")]) then
                                    let _ := (<- JR.call (<- JR.getField this "logUtil") "putF_3" #[(JV.str "Role is not valid - Processing new login"), this, (<- JR.getField (<- JR.getInherited this "AuthenticationTag" "tagStrings") "DO_START_TAG")])
                                    pure ()
                                let _ := (<- JR.call (<- JR.call (<- JR.getInherited this "AuthenticationTag" "pageContext") "getOut_0" #[]) "print_1" #[(<- JR.call this "invalidRole_0" #[])])
                                if JR.truth (<- JR.eq (<- JR.call (<- JR.getField this "command") "compareTo_1" #[(<- JR.getStatic "GLOBALS2" "PROCESSBODYIFAUTHENTICATED")]) (JV.int 0)) then
                                    return (JR.asI (<- JR.getInherited this "AuthenticationTag" "SKIP_BODY"))
                                else
                                    return (JR.asI (<- JR.getInherited this "AuthenticationTag" "EVAL_BODY_INCLUDE"))
                                pure ()
                            pure ()
                        else
                            if JR.truth (<- JR.call (<- JR.getStatic "LogConfigTypes" "LOGGING") "contains_1" #[(<- JR.getField (<- JR.callStatic "LogConfigTypeFactory" "getInstance_0" #[]) "JSPTAG")]) then
                                let _ := (<- JR.call (<- JR.getField this "logUtil") "putF_3" #[(JV.str "Invalid Login"), this, (<- JR.getField (<- JR.getInherited this "AuthenticationTag" "tagStrings") "DO_START_TAG")])
                                pure ()
                            if JR.truth (<- JR.cand (<- JR.cand (<- JR.cand (<- JR.ne (<- JR.getField this "userName") JV.null) (do pure (<- JR.ne (<- JR.call (<- JR.getField this "userName") "compareTo_1" #[(<- JR.getField l_stringUtil "EMPTY_STRING")]) (JV.int 0)))) (do pure (<- JR.ne (<- JR.getField this "password") JV.null))) (do pure (<- JR.ne (<- JR.call (<- JR.getField this "password") "compareTo_1" #[(<- JR.getField l_stringUtil "EMPTY_STRING")]) (JV.int 0)))) then
                                let _ := (<- JR.call (<- JR.call (<- JR.getInherited this "AuthenticationTag" "pageContext") "getOut_0" #[]) "print_1" #[(JV.str "Sorry your username and/or password is invalid.<p/>")])
                                pure ()
                            pure ()
                        if JR.truth (<- JR.call (<- JR.getStatic "LogConfigTypes" "LOGGING") "contains_1" #[(<- JR.getField (<- JR.callStatic "LogConfigTypeFactory" "getInstance_0" #[]) "JSPTAG")]) then
                            let _ := (<- JR.call (<- JR.getField this "logUtil") "putF_3" #[(<- JR.call (<- JR.call (<- JR.call (<- JR.call (<- JR.call (<- JR.call (<- JR.call (<- JR.new "StringMaker" #[]) "append_1" #[(JV.str "Major authentication error - userName: ")]) "append_1" #[(<- JR.getField this "userName")]) "append_1" #[(JV.str " Password: ")]) "append_1" #[(<- JR.getField this "password")]) "append_1" #[(JV.str " Command: ")]) "append_1" #[(<- JR.getField this "command")]) "toString_0" #[]), this, (<- JR.getField (<- JR.getInherited this "AuthenticationTag" "tagStrings") "DO_START_TAG")])
                            pure ()
                        if JR.truth (<- JR.eq (<- JR.call (<- JR.getField this "command") "compareTo_1" #[(<- JR.getStatic "GLOBALS2" "PROCESSBODYIFAUTHENTICATED")]) (JV.int 0)) then
                            return (JR.asI (<- JR.getStatic "TagSupport" "SKIP_BODY"))
                        else
                            return (JR.asI (<- JR.getStatic "TagSupport" "EVAL_BODY_INCLUDE"))
                        pure ()
            pure ()
        return (JR.asI (<- JR.getInherited this "AuthenticationTag" "SKIP_BODY"))
    catch jex10 =>
        if (<- JR.isInstanceOfAny jex10 #["LicensingException"]) then
            let mut l_e : JV := jex10
            let _ := (<- JR.callStatic "AbResponseHandler" "sendJspTagLicensingRedirect_2" #[(<- JR.getInherited this "AuthenticationTag" "pageContext"), l_e])
            return (JR.asI (<- JR.getInherited this "AuthenticationTag" "SKIP_BODY"))
        else if (<- JR.isInstanceOfAny jex10 #["Exception"]) then
            let mut l_e : JV := jex10
            let _ := (<- JR.callStatic "AbResponseHandler" "sendJspTagRedirect_2" #[(<- JR.getInherited this "AuthenticationTag" "pageContext"), l_e])
            return (JR.asI (<- JR.getInherited this "AuthenticationTag" "SKIP_BODY"))
        else
            throw jex10
    pure JV.null


def jinit_0 (this : JV) (jargs : Array JV) : JM JV := do
    let _ <- JR.superInit "CustomTagSupport" this #[]
    let _ <- jfields this
    let mut l_stringUtil : JV := (<- JR.callStatic "StringUtil" "getInstance_0" #[])
    JR.setField this "userName" (<- JR.getField l_stringUtil "EMPTY_STRING")
    JR.setField this "password" (<- JR.getField l_stringUtil "EMPTY_STRING")
    pure this

initialize JR.registerClass {
    name := "AuthenticationTag",
    javaName := "admin.tags.AuthenticationTag",
    super := "CustomTagSupport",
    interfaces := #[],
    isInterface := false,
    fields := #[("logUtil", JV.null), ("command", JV.null), ("userName", JV.null), ("password", JV.null), ("newPassword", JV.null), ("roles", JV.null), ("propertiesHashMap", JV.null)],
    statics := #[],
    methods := #[
        ("setCommand_1", #["String"], false, m_setCommand_1), 
        ("setUserName_1", #["String"], false, m_setUserName_1), 
        ("setPassword_1", #["String"], false, m_setPassword_1), 
        ("setNewPassword_1", #["String"], false, m_setNewPassword_1), 
        ("setRoles_1", #["BasicArrayList"], false, m_setRoles_1), 
        ("changePassword_0", #[], false, m_changePassword_0), 
        ("newPassword_0", #[], false, m_newPassword_0), 
        ("invalidateSession_0", #[], false, m_invalidateSession_0), 
        ("isSessionOld_0", #[], false, m_isSessionOld_0), 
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

end jclass_AuthenticationTag


