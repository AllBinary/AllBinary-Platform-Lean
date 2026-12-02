-- Generated Code Do Not Modify
-- package admin.taghelpers
import AllBinaryJava
set_option linter.unusedVariables false
set_option maxHeartbeats 0
set_option maxRecDepth 20000


namespace jclass_AuthenticationRequestHelperFactory

def jfields (this : JV) : JM JV := do
    JR.setField this "logUtil" (<- JR.callStatic "LogUtil" "getInstance_0" #[])
    pure JV.null

def jclinit : JM JV := do
    pure JV.null


def m_getInstance_2_HashMap_PageContext (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_hashMap : JV := (JR.arg jargs 0)
    let mut l_pageContext : JV := (JR.arg jargs 1)
    try
        return (<- JR.new "AuthenticationRequestHelper" #[l_hashMap, l_pageContext])
    catch jex0 =>
        if (<- JR.isInstanceOfAny jex0 #["Exception"]) then
            let mut l_e : JV := jex0
            if JR.truth (<- JR.call (<- JR.getStatic "LogConfigTypes" "LOGGING") "contains_1" #[(<- JR.getField (<- JR.callStatic "LogConfigTypeFactory" "getInstance_0" #[]) "TAGHELPERFACTORYERROR")]) then
                let _ := (<- JR.call (<- JR.getField this "logUtil") "put_4" #[(<- JR.getField (<- JR.getInherited this "AuthenticationRequestHelperFactory" "commonStrings") "EXCEPTION"), this, (<- JR.getField (<- JR.getInherited this "AuthenticationRequestHelperFactory" "commonStrings") "GET_INSTANCE"), l_e])
                pure ()
            return JV.null
        else
            throw jex0
    pure JV.null


def m_getInstance_2_HashMap_HttpServletRequest (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_hashMap : JV := (JR.arg jargs 0)
    let mut l_httpServletRequest : JV := (JR.arg jargs 1)
    try
        return (<- JR.new "AuthenticationRequestHelper" #[l_hashMap, l_httpServletRequest])
    catch jex1 =>
        if (<- JR.isInstanceOfAny jex1 #["Exception"]) then
            let mut l_e : JV := jex1
            if JR.truth (<- JR.call (<- JR.getStatic "LogConfigTypes" "LOGGING") "contains_1" #[(<- JR.getField (<- JR.callStatic "LogConfigTypeFactory" "getInstance_0" #[]) "TAGHELPERFACTORYERROR")]) then
                let _ := (<- JR.call (<- JR.getField this "logUtil") "put_4" #[(<- JR.getField (<- JR.getInherited this "AuthenticationRequestHelperFactory" "commonStrings") "EXCEPTION"), this, (<- JR.getField (<- JR.getInherited this "AuthenticationRequestHelperFactory" "commonStrings") "GET_INSTANCE"), l_e])
                pure ()
            return JV.null
        else
            throw jex1
    pure JV.null


def jinit_0 (this : JV) (jargs : Array JV) : JM JV := do
    let _ <- JR.superInit "TagHelperFactory" this #[]
    let _ <- jfields this
    pure this

initialize JR.registerClass {
    name := "AuthenticationRequestHelperFactory",
    javaName := "admin.taghelpers.AuthenticationRequestHelperFactory",
    super := "TagHelperFactory",
    interfaces := #[],
    isInterface := false,
    fields := #[("logUtil", JV.null)],
    statics := #[],
    methods := #[
        ("getInstance_2", #["HashMap", "PageContext"], false, m_getInstance_2_HashMap_PageContext), 
        ("getInstance_2", #["HashMap", "HttpServletRequest"], false, m_getInstance_2_HashMap_HttpServletRequest), 
        ("jinit_0", #[], false, jinit_0)],
    fieldInit := jfields,
    clinit := jclinit }

end jclass_AuthenticationRequestHelperFactory


