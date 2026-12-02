-- Generated Code Do Not Modify
-- package admin.taghelpers
import AllBinaryJava
set_option linter.unusedVariables false
set_option maxHeartbeats 0
set_option maxRecDepth 20000


namespace jclass_CustomLoaderHelper

def jfields (this : JV) : JM JV := do
    JR.setField this "logUtil" (<- JR.callStatic "LogUtil" "getInstance_0" #[])
    JR.setField this "commonStrings" (<- JR.callStatic "CommonStrings" "getInstance_0" #[])
    pure JV.null

def jclinit : JM JV := do
    pure JV.null


def m_getWebappPath_0 (this : JV) (jargs : Array JV) : JM JV := do
    try
        return (<- JR.callStatic "URLGLOBALS" "getWebappPath_0" #[])
    catch jex0 =>
        if (<- JR.isInstanceOfAny jex0 #["Exception"]) then
            let mut l_e : JV := jex0
            return JV.null
        else
            throw jex0
    pure JV.null


def m_setWebappPath_1 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_path : JV := (JR.arg jargs 0)
    try
        let mut l_urlGlobals : JV := (<- JR.new "AppUrlGlobals" #[])
        let _ := (<- JR.call l_urlGlobals "setWebappPath_1" #[l_path])
        let _ := (<- JR.callStatic "URLGLOBALS" "init_1" #[l_urlGlobals])
        pure ()
    catch jex1 =>
        if (<- JR.isInstanceOfAny jex1 #["Exception"]) then
            let mut l_e : JV := jex1
            if JR.truth (<- JR.call (<- JR.getStatic "LogConfigTypes" "LOGGING") "contains_1" #[(<- JR.getField (<- JR.callStatic "LogConfigTypeFactory" "getInstance_0" #[]) "TAGHELPERERROR")]) then
                let _ := (<- JR.call (<- JR.getField this "logUtil") "put_4" #[(<- JR.getField (<- JR.getField this "commonStrings") "EXCEPTION"), this, (JV.str "setWebappPath()"), l_e])
                pure ()
            pure ()
        else
            throw jex1
    pure JV.null


def jinit_2 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_hashMap : JV := (JR.arg jargs 0)
    let mut l_pageContext : JV := (JR.arg jargs 1)
    let _ <- JR.superInit "Object" this #[]
    let _ <- jfields this
    pure this


def jinit_0 (this : JV) (jargs : Array JV) : JM JV := do
    let _ <- JR.superInit "Object" this #[]
    let _ <- jfields this
    pure this

initialize JR.registerClass {
    name := "CustomLoaderHelper",
    javaName := "admin.taghelpers.CustomLoaderHelper",
    super := "Object",
    interfaces := #[],
    isInterface := false,
    fields := #[("logUtil", JV.null), ("commonStrings", JV.null)],
    statics := #[],
    methods := #[
        ("getWebappPath_0", #[], false, m_getWebappPath_0), 
        ("setWebappPath_1", #["String"], false, m_setWebappPath_1), 
        ("jinit_2", #["HashMap", "PageContext"], false, jinit_2), 
        ("jinit_0", #[], false, jinit_0)],
    fieldInit := jfields,
    clinit := jclinit }

end jclass_CustomLoaderHelper


