-- Generated Code Do Not Modify
-- package tags.admin
import AllBinaryJava
set_option linter.unusedVariables false
set_option maxHeartbeats 0
set_option maxRecDepth 20000


namespace jclass_DateRangeOrderHistoryTag

def jfields (this : JV) : JM JV := do
    JR.setField this "logUtil_DateRangeOrderHistoryTag" (<- JR.callStatic "LogUtil" "getInstance_0" #[])
    pure JV.null

def jclinit : JM JV := do
    pure JV.null


def m_setStatus_1 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_value : JV := (JR.arg jargs 0)
    JR.setField this "status" l_value
    pure JV.null


def m_doStartTag_0 (this : JV) (jargs : Array JV) : JM JV := do
    try
        if JR.truth (<- JR.call (<- JR.getStatic "LogConfigTypes" "LOGGING") "contains_1" #[(<- JR.getField (<- JR.callStatic "LogConfigTypeFactory" "getInstance_0" #[]) "JSPTAG")]) then
            let _ := (<- JR.call (<- JR.getField this "logUtil_DateRangeOrderHistoryTag") "putF_3" #[(JV.str "Tag Start"), this, (<- JR.getField (<- JR.getInherited this "DateRangeOrderHistoryTag" "tagStrings") "DO_START_TAG")])
            pure ()
        let _ := (<- JR.callInherited this "DateRangeOrderHistoryTag" "setName_1" #[(JV.str "Range Order History View")])
        let _ := (<- JR.callInherited this "DateRangeOrderHistoryTag" "setObjectFile_1" #[(JV.str "views.admin.orderhistory.DateRangeOrderHistoryView")])
        if JR.truth (<- JR.ne (<- JR.callInherited this "DateRangeOrderHistoryTag" "getCommand_0" #[]) JV.null) then
            if JR.truth (<- JR.eq (<- JR.call (<- JR.callInherited this "DateRangeOrderHistoryTag" "getCommand_0" #[]) "compareTo_1" #[(<- JR.getStatic "GLOBALS2" "VIEW")]) (JV.int 0)) then
                pure ()
            else
                throw (<- JR.new "Exception" #[(<- JR.concat (JV.str "No Such View Command: ") (<- JR.callInherited this "DateRangeOrderHistoryTag" "getCommand_0" #[]))])
            return (JR.asI (<- JR.callSuper "StoreValidationTransformTag" this "doStartTag_0" #[]))
        throw (<- JR.new "Exception" #[(JV.str "Command Null")])
    catch jex0 =>
        if (<- JR.isInstanceOfAny jex0 #["Exception"]) then
            let mut l_e : JV := jex0
            let _ := (<- JR.callStatic "AbResponseHandler" "sendJspTagRedirect_2" #[(<- JR.getInherited this "DateRangeOrderHistoryTag" "pageContext"), l_e])
            return (JR.asI (<- JR.getInherited this "DateRangeOrderHistoryTag" "SKIP_BODY"))
        else
            throw jex0
    pure JV.null


def jinit_0 (this : JV) (jargs : Array JV) : JM JV := do
    let _ <- JR.superInit "StoreValidationTransformTag" this #[]
    let _ <- jfields this
    pure this

initialize JR.registerClass {
    name := "DateRangeOrderHistoryTag",
    javaName := "tags.admin.DateRangeOrderHistoryTag",
    super := "StoreValidationTransformTag",
    interfaces := #[],
    isInterface := false,
    fields := #[("logUtil_DateRangeOrderHistoryTag", JV.null), ("status", JV.null)],
    statics := #[],
    methods := #[
        ("setStatus_1", #["String"], false, m_setStatus_1), 
        ("doStartTag_0", #[], false, m_doStartTag_0), 
        ("jinit_0", #[], false, jinit_0)],
    fieldInit := jfields,
    clinit := jclinit }

end jclass_DateRangeOrderHistoryTag


