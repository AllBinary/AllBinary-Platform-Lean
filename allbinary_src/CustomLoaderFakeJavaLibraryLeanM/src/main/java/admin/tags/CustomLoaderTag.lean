-- Generated Code Do Not Modify
-- package admin.tags
import AllBinaryJava
set_option linter.unusedVariables false
set_option maxHeartbeats 0
set_option maxRecDepth 20000


namespace jclass_CustomLoaderTag

def jfields (this : JV) : JM JV := do
    JR.setField this "logUtil" (<- JR.callStatic "LogUtil" "getInstance_0" #[])
    pure JV.null

def jclinit : JM JV := do
    pure JV.null


def m_setCommand_1 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_command : JV := (JR.arg jargs 0)
    JR.setField this "command" l_command
    pure JV.null


def m_setWebappPath_1 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_value : JV := (JR.arg jargs 0)
    JR.setField this "webappPath" l_value
    pure JV.null


def m_setCustomLoaderWebappPath_0 (this : JV) (jargs : Array JV) : JM JV := do
    try
        let mut l_urlGlobals : JV := (<- JR.new "AppUrlGlobals" #[])
        let _ := (<- JR.call l_urlGlobals "setWebappPath_1" #[(<- JR.getField this "webappPath")])
        let _ := (<- JR.callStatic "URLGLOBALS" "init_1" #[l_urlGlobals])
        pure ()
    catch jex0 =>
        if (<- JR.isInstanceOfAny jex0 #["Exception"]) then
            let mut l_e : JV := jex0
            if JR.truth (<- JR.call (<- JR.getStatic "LogConfigTypes" "LOGGING") "contains_1" #[(<- JR.getField (<- JR.callStatic "LogConfigTypeFactory" "getInstance_0" #[]) "JSPTAGERROR")]) then
                let _ := (<- JR.call (<- JR.getField this "logUtil") "put_4" #[(<- JR.getField (<- JR.getInherited this "CustomLoaderTag" "commonStrings") "EXCEPTION"), this, (JV.str "setCustomLoaderWebappPath()"), l_e])
                pure ()
            pure ()
        else
            throw jex0
    pure JV.null


def m_doStartTag_0 (this : JV) (jargs : Array JV) : JM JV := do
    try
        if JR.truth (<- JR.call (<- JR.getStatic "LogConfigTypes" "LOGGING") "contains_1" #[(<- JR.getField (<- JR.callStatic "LogConfigTypeFactory" "getInstance_0" #[]) "JSPTAG")]) then
            let _ := (<- JR.call (<- JR.getField this "logUtil") "putF_3" #[(<- JR.getField (<- JR.getInherited this "CustomLoaderTag" "commonStrings") "START"), this, (<- JR.getField (<- JR.getInherited this "CustomLoaderTag" "tagStrings") "DO_START_TAG")])
            pure ()
        if JR.truth (<- JR.ne (<- JR.getField this "command") JV.null) then
            if JR.truth (<- JR.eq (<- JR.call (<- JR.getField this "command") "compareTo_1" #[(<- JR.getStatic "GLOBALS2" "SET")]) (JV.int 0)) then
                let _ := (<- JR.call this "setCustomLoaderWebappPath_0" #[])
                pure ()
            pure ()
        return (JR.asI (<- JR.getInherited this "CustomLoaderTag" "SKIP_BODY"))
    catch jex1 =>
        if (<- JR.isInstanceOfAny jex1 #["LicensingException"]) then
            let mut l_e : JV := jex1
            let _ := (<- JR.callStatic "AbResponseHandler" "sendJspTagLicensingRedirect_2" #[(<- JR.getInherited this "CustomLoaderTag" "pageContext"), l_e])
            return (JR.asI (<- JR.getInherited this "CustomLoaderTag" "SKIP_BODY"))
        else if (<- JR.isInstanceOfAny jex1 #["Exception"]) then
            let mut l_e : JV := jex1
            let _ := (<- JR.callStatic "AbResponseHandler" "sendJspTagRedirect_2" #[(<- JR.getInherited this "CustomLoaderTag" "pageContext"), l_e])
            return (JR.asI (<- JR.getInherited this "CustomLoaderTag" "SKIP_BODY"))
        else
            throw jex1
    pure JV.null


def jinit_0 (this : JV) (jargs : Array JV) : JM JV := do
    let _ <- JR.superInit "CustomTagSupport" this #[]
    let _ <- jfields this
    pure this

initialize JR.registerClass {
    name := "CustomLoaderTag",
    javaName := "admin.tags.CustomLoaderTag",
    super := "CustomTagSupport",
    interfaces := #[],
    isInterface := false,
    fields := #[("logUtil", JV.null), ("command", JV.null), ("webappPath", JV.null)],
    statics := #[],
    methods := #[
        ("setCommand_1", #["String"], false, m_setCommand_1), 
        ("setWebappPath_1", #["String"], false, m_setWebappPath_1), 
        ("setCustomLoaderWebappPath_0", #[], false, m_setCustomLoaderWebappPath_0), 
        ("doStartTag_0", #[], false, m_doStartTag_0), 
        ("jinit_0", #[], false, jinit_0)],
    fieldInit := jfields,
    clinit := jclinit }

end jclass_CustomLoaderTag


