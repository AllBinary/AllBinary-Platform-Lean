-- Generated Code Do Not Modify
-- package taghelpers
import AllBinaryJava
set_option linter.unusedVariables false
set_option maxHeartbeats 0
set_option maxRecDepth 20000


namespace jclass_ViewHelper

def jfields (this : JV) : JM JV := do
    JR.setField this "logUtil" (<- JR.callStatic "LogUtil" "getInstance_0" #[])
    JR.setField this "commonStrings" (<- JR.callStatic "CommonStrings" "getInstance_0" #[])
    JR.setField this "abeClientInformation" (<- JR.callStatic "ServiceClientInformationInterfaceFactory" "getInstance_0" #[])
    JR.setField this "NO_TYPE" (JR.asI (JV.int 0))
    pure JV.null

def jclinit : JM JV := do
    pure JV.null


def m_getTypeId_0 (this : JV) (jargs : Array JV) : JM JV := do
    return (JR.asI (<- JR.getField this "NO_TYPE"))


def m_view_0 (this : JV) (jargs : Array JV) : JM JV := do
    try
        return (<- JR.call (<- JR.getField this "componentInterface") "view_0" #[])
    catch jex0 =>
        if (<- JR.isInstanceOfAny jex0 #["Exception"]) then
            let mut l_e : JV := jex0
            let mut l_error : JV := (JV.str "Failed to View: ")
            if JR.truth (<- JR.ne (<- JR.getField this "componentInterface") JV.null) then
                l_error := (<- JR.concat l_error (<- JR.call (<- JR.call (<- JR.getField this "componentInterface") "getClass_0" #[]) "getName_0" #[]))
                pure ()
            else
                l_error := (<- JR.concat l_error (JV.str "Unknown"))
                pure ()
            if JR.truth (<- JR.call (<- JR.getStatic "LogConfigTypes" "LOGGING") "contains_1" #[(<- JR.getField (<- JR.callStatic "LogConfigTypeFactory" "getInstance_0" #[]) "SQLTAGSERROR")]) then
                let _ := (<- JR.call (<- JR.getField this "logUtil") "put_4" #[(<- JR.getField (<- JR.getField this "commonStrings") "EXCEPTION"), this, (JV.str "view()"), l_e])
                pure ()
            throw l_e
        else
            throw jex0
    pure JV.null


def m_toXmlDoc_0 (this : JV) (jargs : Array JV) : JM JV := do
    try
        throw (<- JR.new "Exception" #[(<- JR.concat (JV.str "Hmm: ") (<- JR.call (<- JR.call (<- JR.getField this "componentInterface") "getTransformDocumentInterface_0" #[]) "getDoc_0" #[]))])
    catch jex1 =>
        if (<- JR.isInstanceOfAny jex1 #["Exception"]) then
            let mut l_e : JV := jex1
            let mut l_error : JV := (JV.str "Failed to View: ")
            if JR.truth (<- JR.ne (<- JR.getField this "componentInterface") JV.null) then
                l_error := (<- JR.concat l_error (<- JR.call (<- JR.call (<- JR.getField this "componentInterface") "getClass_0" #[]) "getName_0" #[]))
                pure ()
            else
                l_error := (<- JR.concat l_error (JV.str "Unknown"))
                pure ()
            if JR.truth (<- JR.call (<- JR.getStatic "LogConfigTypes" "LOGGING") "contains_1" #[(<- JR.getField (<- JR.callStatic "LogConfigTypeFactory" "getInstance_0" #[]) "SQLTAGSERROR")]) then
                let _ := (<- JR.call (<- JR.getField this "logUtil") "put_4" #[(<- JR.getField (<- JR.getField this "commonStrings") "EXCEPTION"), this, (JV.str "view()"), l_e])
                pure ()
            throw l_e
        else
            throw jex1
    pure JV.null


def m_getViewObject_0 (this : JV) (jargs : Array JV) : JM JV := do
    return (<- JR.getField this "componentInterface")


def m_getTransformInfoInterface_0 (this : JV) (jargs : Array JV) : JM JV := do
    return (<- JR.call (<- JR.getField this "componentInterface") "getTransformInfoInterface_0" #[])


def m_getTransformDocumentInterface_0 (this : JV) (jargs : Array JV) : JM JV := do
    return JV.null


def m_setTransformDocumentInterface_1 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_viewDocumentInterface : JV := (JR.arg jargs 0)
    return JV.null


def jinit_2 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_hashMap : JV := (JR.arg jargs 0)
    let mut l_pageContext : JV := (JR.arg jargs 1)
    let _ <- JR.superInit "Object" this #[]
    let _ <- jfields this
    JR.setField this "componentInterface" (<- JR.call (<- JR.callStatic "TransformFactory" "getInstance_0" #[]) "getInstance_3" #[(<- JR.getField this "abeClientInformation"), l_hashMap, l_pageContext])
    pure this

initialize JR.registerClass {
    name := "ViewHelper",
    javaName := "taghelpers.ViewHelper",
    super := "Object",
    interfaces := #["TransformInterface"],
    isInterface := false,
    fields := #[("logUtil", JV.null), ("commonStrings", JV.null), ("abeClientInformation", JV.null), ("componentInterface", JV.null), ("NO_TYPE", (JV.int 0))],
    statics := #[],
    methods := #[
        ("getTypeId_0", #[], false, m_getTypeId_0), 
        ("view_0", #[], false, m_view_0), 
        ("toXmlDoc_0", #[], false, m_toXmlDoc_0), 
        ("getViewObject_0", #[], false, m_getViewObject_0), 
        ("getTransformInfoInterface_0", #[], false, m_getTransformInfoInterface_0), 
        ("getTransformDocumentInterface_0", #[], false, m_getTransformDocumentInterface_0), 
        ("setTransformDocumentInterface_1", #["TransformDocumentInterface"], false, m_setTransformDocumentInterface_1), 
        ("jinit_2", #["HashMap", "PageContext"], false, jinit_2)],
    fieldInit := jfields,
    clinit := jclinit }

end jclass_ViewHelper


