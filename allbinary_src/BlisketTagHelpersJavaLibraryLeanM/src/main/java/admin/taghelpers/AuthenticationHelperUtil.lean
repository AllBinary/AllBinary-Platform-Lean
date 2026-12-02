-- Generated Code Do Not Modify
-- package admin.taghelpers
import AllBinaryJava
set_option linter.unusedVariables false
set_option maxHeartbeats 0
set_option maxRecDepth 20000


namespace jclass_AuthenticationHelperUtil

def jfields (this : JV) : JM JV := do
    JR.setField this "logUtil" (<- JR.callStatic "LogUtil" "getInstance_0" #[])
    pure JV.null

def jclinit : JM JV := do
    JR.setStatic "AuthenticationHelperUtil" "instance" (<- JR.new "AuthenticationHelperUtil" #[])
    pure JV.null


def m_getInstance_0 (this : JV) (jargs : Array JV) : JM JV := do
    return (<- JR.getStatic "AuthenticationHelperUtil" "instance")


def m_isAuthorized_2 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_authenticationHelper : JV := (JR.arg jargs 0)
    let mut l_filePath : JV := (JR.arg jargs 1)
    if JR.truth (<- JR.call (<- JR.getStatic "LogConfigTypes" "LOGGING") "contains_1" #[(<- JR.getField (<- JR.callStatic "LogConfigTypeFactory" "getInstance_0" #[]) "VIEWERROR")]) then
        let _ := (<- JR.call (<- JR.getField this "logUtil") "putF_3" #[(<- JR.concat (<- JR.getField (<- JR.callStatic "CommonLabels" "getInstance_0" #[]) "START") l_filePath), this, (JV.str "isAuthorized()")])
        pure ()
    let mut l_endIndex : JV := (JR.asI (<- JR.call (<- JR.callStatic "HttpRequestUtil" "getInstance_0" #[]) "getLastSeparatorIndex_1" #[l_filePath]))
    let mut l_fullPath : JV := (<- JR.new "AbPath" #[(<- JR.concat (<- JR.callStatic "URLGLOBALS" "getWebappPath_0" #[]) (<- JR.call l_filePath "substring_2" #[(JV.int 0), l_endIndex])), (<- JR.getField (<- JR.callStatic "StringUtil" "getInstance_0" #[]) "EMPTY_STRING")])
    let mut l_downloadFilePermissions : JV := (<- JR.new "HttpFilePermissions" #[l_fullPath])
    let mut l_userRoles : JV := (<- JR.call l_downloadFilePermissions "getUserRoles_0" #[])
    let mut l_userRole : JV := (<- JR.call l_authenticationHelper "getRole_0" #[])
    let mut l_basicUserRole : JV := (<- JR.call l_userRole "getBasicUserRole_0" #[])
    if JR.truth (<- JR.call l_userRoles "contains_1" #[l_basicUserRole]) then
        if JR.truth (<- JR.call (<- JR.getStatic "LogConfigTypes" "LOGGING") "contains_1" #[(<- JR.getField (<- JR.callStatic "LogConfigTypeFactory" "getInstance_0" #[]) "VIEW")]) then
            let _ := (<- JR.call (<- JR.getField this "logUtil") "putF_3" #[(JV.str "Authorized"), this, (JV.str "isAuthorized()")])
            pure ()
        return (JV.bool true)
    else
        if JR.truth (<- JR.call (<- JR.getStatic "LogConfigTypes" "LOGGING") "contains_1" #[(<- JR.getField (<- JR.callStatic "LogConfigTypeFactory" "getInstance_0" #[]) "VIEW")]) then
            let _ := (<- JR.call (<- JR.getField this "logUtil") "putF_3" #[(<- JR.concat (JV.str "Not Authorized: ") (<- JR.call l_basicUserRole "toString_0" #[])), this, (JV.str "isAuthorized()")])
            pure ()
        return (JV.bool false)
    pure JV.null


def jinit_0 (this : JV) (jargs : Array JV) : JM JV := do
    let _ <- JR.superInit "Object" this #[]
    let _ <- jfields this
    pure this

initialize JR.registerClass {
    name := "AuthenticationHelperUtil",
    javaName := "admin.taghelpers.AuthenticationHelperUtil",
    super := "Object",
    interfaces := #[],
    isInterface := false,
    fields := #[("logUtil", JV.null)],
    statics := #[("instance", JV.null)],
    methods := #[
        ("getInstance_0", #[], true, m_getInstance_0), 
        ("isAuthorized_2", #["AuthenticationHelper", "String"], false, m_isAuthorized_2), 
        ("jinit_0", #[], false, jinit_0)],
    fieldInit := jfields,
    clinit := jclinit }

end jclass_AuthenticationHelperUtil


