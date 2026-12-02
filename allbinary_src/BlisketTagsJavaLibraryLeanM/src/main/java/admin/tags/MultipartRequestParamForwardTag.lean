-- Generated Code Do Not Modify
-- package admin.tags
import AllBinaryJava
set_option linter.unusedVariables false
set_option maxHeartbeats 0
set_option maxRecDepth 20000


namespace jclass_MultipartRequestParamForwardTag

def jfields (this : JV) : JM JV := do
    pure JV.null

def jclinit : JM JV := do
    pure JV.null


def m_setPage_1 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_page : JV := (JR.arg jargs 0)
    JR.setField this "page" l_page
    pure JV.null


def m_setCommand_1 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_command : JV := (JR.arg jargs 0)
    JR.setField this "command" l_command
    pure JV.null


def m_setParamVector_1 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_paramVector : JV := (JR.arg jargs 0)
    JR.setField this "paramVector" l_paramVector
    pure JV.null


def m_doStartTag_0 (this : JV) (jargs : Array JV) : JM JV := do
    try
        let mut l_parentTag : JV := (<- JR.callInherited this "MultipartRequestParamForwardTag" "getParent_0" #[])
        let _ := (<- JR.call (<- JR.callStatic "ParentInventoryTagHelper" "getInstance_0" #[]) "isValid_2" #[this, l_parentTag])
        let mut l_hashMap : JV := (<- JR.call (<- JR.callStatic "StdUtil" "getInstance_0" #[]) "createHashMap_0" #[])
        let _ := (<- JR.call l_hashMap "put_2" #[(<- JR.getStatic "AbTagData" "PARENT"), l_parentTag])
        let mut l_multipartRequestParamForwardHelper : JV := (<- JR.new "MultipartRequestParamForwardHelper" #[l_parentTag, (<- JR.getField this "page"), (<- JR.getField this "command"), (<- JR.getField this "paramVector"), (<- JR.getInherited this "MultipartRequestParamForwardTag" "pageContext")])
        let _ := (<- JR.call l_multipartRequestParamForwardHelper "forward_0" #[])
        return (JR.asI (<- JR.getStatic "Tag" "SKIP_BODY"))
    catch jex0 =>
        if (<- JR.isInstanceOfAny jex0 #["LicensingException"]) then
            let mut l_e : JV := jex0
            let _ := (<- JR.callStatic "AbResponseHandler" "sendJspTagLicensingRedirect_2" #[(<- JR.getInherited this "MultipartRequestParamForwardTag" "pageContext"), l_e])
            return (JR.asI (<- JR.getStatic "Tag" "SKIP_BODY"))
        else if (<- JR.isInstanceOfAny jex0 #["Exception"]) then
            let mut l_e : JV := jex0
            let _ := (<- JR.callStatic "AbResponseHandler" "sendJspTagRedirect_2" #[(<- JR.getInherited this "MultipartRequestParamForwardTag" "pageContext"), l_e])
            return (JR.asI (<- JR.getStatic "Tag" "SKIP_BODY"))
        else
            throw jex0
    pure JV.null


def jinit_0 (this : JV) (jargs : Array JV) : JM JV := do
    let _ <- JR.superInit "CustomTagSupport" this #[]
    let _ <- jfields this
    pure this

initialize JR.registerClass {
    name := "MultipartRequestParamForwardTag",
    javaName := "admin.tags.MultipartRequestParamForwardTag",
    super := "CustomTagSupport",
    interfaces := #[],
    isInterface := false,
    fields := #[("page", JV.null), ("command", JV.null), ("paramVector", JV.null)],
    statics := #[],
    methods := #[
        ("setPage_1", #["String"], false, m_setPage_1), 
        ("setCommand_1", #["String"], false, m_setCommand_1), 
        ("setParamVector_1", #["BasicArrayList"], false, m_setParamVector_1), 
        ("doStartTag_0", #[], false, m_doStartTag_0), 
        ("jinit_0", #[], false, jinit_0)],
    fieldInit := jfields,
    clinit := jclinit }

end jclass_MultipartRequestParamForwardTag


