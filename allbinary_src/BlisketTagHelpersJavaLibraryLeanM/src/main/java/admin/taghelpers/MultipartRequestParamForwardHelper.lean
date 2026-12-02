-- Generated Code Do Not Modify
-- package admin.taghelpers
import AllBinaryJava
set_option linter.unusedVariables false
set_option maxHeartbeats 0
set_option maxRecDepth 20000


namespace jclass_MultipartRequestParamForwardHelper

def jfields (this : JV) : JM JV := do
    JR.setField this "logUtil" (<- JR.callStatic "LogUtil" "getInstance_0" #[])
    pure JV.null

def jclinit : JM JV := do
    pure JV.null


def m_forward_0 (this : JV) (jargs : Array JV) : JM JV := do
    try
        if JR.truth (<- JR.call this "shouldForward_0" #[]) then
            let mut l_params : JV := (<- JR.call this "getParams_0" #[])
            let mut l_stringBuffer : JV := (<- JR.new "StringMaker" #[])
            let _ := (<- JR.call l_stringBuffer "append_1" #[(<- JR.getField this "page")])
            let _ := (<- JR.call l_stringBuffer "append_1" #[l_params])
            let _ := (<- JR.call (<- JR.getField this "pageContext") "forward_1" #[(<- JR.call l_stringBuffer "toString_0" #[])])
            pure ()
        pure ()
    catch jex0 =>
        if (<- JR.isInstanceOfAny jex0 #["Exception"]) then
            let mut l_e : JV := jex0
            let mut l_commonStrings : JV := (<- JR.callStatic "CommonStrings" "getInstance_0" #[])
            if JR.truth (<- JR.call (<- JR.getStatic "LogConfigTypes" "LOGGING") "contains_1" #[(<- JR.getField (<- JR.callStatic "LogConfigTypeFactory" "getInstance_0" #[]) "SQLTAGSERROR")]) then
                let _ := (<- JR.call (<- JR.getField this "logUtil") "put_4" #[(<- JR.getField l_commonStrings "EXCEPTION"), this, (JV.str "forward()"), l_e])
                pure ()
            pure ()
        else
            throw jex0
    pure JV.null


def m_getParams_0 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_commonSeps : JV := (<- JR.callStatic "CommonSeps" "getInstance_0" #[])
    let mut l_AMP : JV := (<- JR.getField l_commonSeps "AMPERSAND")
    let mut l_QUESTION : JV := (<- JR.getField l_commonSeps "QUESTION")
    let mut l_EQUALS : JV := (<- JR.getField l_commonSeps "EQUALS")
    let mut l_hashMap : JV := (<- JR.call (<- JR.getField this "requestMapInterface") "getRequestHashMap_0" #[])
    let mut l_stringBuffer : JV := (<- JR.new "StringMaker" #[])
    let mut l_size : JV := (JR.asI (<- JR.call (<- JR.getField this "paramVector") "size_0" #[]))
    if true then
        let mut l_index : JV := (JR.asI (JV.int 0))
        repeat
            if !(JR.truth (<- JR.lt l_index l_size)) then break
            let mut l_key : JV := (<- JR.call (<- JR.getField this "paramVector") "get_1" #[l_index])
            let mut l_value : JV := (<- JR.call l_hashMap "get_1" #[l_key])
            if JR.truth (<- JR.ne l_index (JV.int 0)) then
                let _ := (<- JR.call l_stringBuffer "append_1" #[l_AMP])
                pure ()
            else
                let _ := (<- JR.call l_stringBuffer "append_1" #[l_QUESTION])
                pure ()
            let _ := (<- JR.call l_stringBuffer "append_1" #[l_key])
            let _ := (<- JR.call l_stringBuffer "append_1" #[l_EQUALS])
            let _ := (<- JR.call l_stringBuffer "append_1" #[l_value])
            l_index := (JR.inc l_index)
            pure ()
        pure ()
    return (<- JR.call l_stringBuffer "toString_0" #[])


def m_shouldForward_0 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_hashMap : JV := (<- JR.call (<- JR.getField this "requestMapInterface") "getRequestHashMap_0" #[])
    let mut l_requestCommand : JV := (<- JR.call l_hashMap "get_1" #[(<- JR.getStatic "GLOBALS2" "ADMINCOMMAND")])
    if JR.truth (<- JR.cor (<- JR.call (<- JR.callStatic "StringValidationUtil" "getInstance_0" #[]) "isEmpty_1" #[(<- JR.getField this "command")]) (do pure ((<- JR.cand (JR.not (<- JR.call (<- JR.callStatic "StringValidationUtil" "getInstance_0" #[]) "isEmpty_1" #[l_requestCommand])) (do pure (<- JR.eq (<- JR.call (<- JR.getField this "command") "compareTo_1" #[l_requestCommand]) (JV.int 0))))))) then
        return (JV.bool true)
    return (JV.bool false)


def jinit_5 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_parentHelperTag : JV := (JR.arg jargs 0)
    let mut l_page : JV := (JR.arg jargs 1)
    let mut l_command : JV := (JR.arg jargs 2)
    let mut l_paramVector : JV := (JR.arg jargs 3)
    let mut l_pageContext : JV := (JR.arg jargs 4)
    let _ <- JR.superInit "Object" this #[]
    let _ <- jfields this
    JR.setField this "pageContext" l_pageContext
    JR.setField this "page" l_page
    JR.setField this "command" l_command
    JR.setField this "paramVector" l_paramVector
    JR.setField this "requestMapInterface" (<- JR.call (<- JR.callStatic "InventoryItemViewParentTagHelper" "getInstance_0" #[]) "getRequestMapInterface_1" #[l_parentHelperTag])
    pure this

initialize JR.registerClass {
    name := "MultipartRequestParamForwardHelper",
    javaName := "admin.taghelpers.MultipartRequestParamForwardHelper",
    super := "Object",
    interfaces := #[],
    isInterface := false,
    fields := #[("logUtil", JV.null), ("pageContext", JV.null), ("requestMapInterface", JV.null), ("page", JV.null), ("command", JV.null), ("paramVector", JV.null)],
    statics := #[],
    methods := #[
        ("forward_0", #[], false, m_forward_0), 
        ("getParams_0", #[], false, m_getParams_0), 
        ("shouldForward_0", #[], false, m_shouldForward_0), 
        ("jinit_5", #["HelperTag", "String", "String", "BasicArrayList", "PageContext"], false, jinit_5)],
    fieldInit := jfields,
    clinit := jclinit }

end jclass_MultipartRequestParamForwardHelper


