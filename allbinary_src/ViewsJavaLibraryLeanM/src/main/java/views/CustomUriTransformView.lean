-- Generated Code Do Not Modify
-- package views
import AllBinaryJava
set_option linter.unusedVariables false
set_option maxHeartbeats 0
set_option maxRecDepth 20000


namespace jclass_CustomUriTransformView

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


def m_getTransformInfoInterface_0 (this : JV) (jargs : Array JV) : JM JV := do
    return (<- JR.getField this "transformInfoInterface")


def m_setTransformInfoInterface_1 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_transformInfoInterface : JV := (JR.arg jargs 0)
    JR.setField this "transformInfoInterface" l_transformInfoInterface
    pure JV.null


def m_getTransformDocumentInterface_0 (this : JV) (jargs : Array JV) : JM JV := do
    return (<- JR.getField this "transformDocumentInterface")


def m_setTransformDocumentInterface_1 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_transformDocumentInterface : JV := (JR.arg jargs 0)
    JR.setField this "transformDocumentInterface" l_transformDocumentInterface
    pure JV.null


def m_toXmlDoc_0 (this : JV) (jargs : Array JV) : JM JV := do
    return (<- JR.call (<- JR.getField this "transformDocumentInterface") "getDoc_0" #[])


def m_getDoc_0 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_document : JV := (<- JR.call (<- JR.call this "getTransformInfoInterface_0" #[]) "getDataDocument_0" #[])
    let mut l_dataNode : JV := (<- JR.call (<- JR.call (<- JR.call this "getTransformDocumentInterface_0" #[]) "getDoc_0" #[]) "importNode_2" #[(<- JR.call l_document "getFirstChild_0" #[]), (JV.bool true)])
    if JR.truth (<- JR.ne l_dataNode JV.null) then
        let _ := (<- JR.call (<- JR.call (<- JR.call this "getTransformDocumentInterface_0" #[]) "getBaseNode_0" #[]) "appendChild_1" #[l_dataNode])
        pure ()
    return (<- JR.call (<- JR.call this "getTransformDocumentInterface_0" #[]) "getDoc_0" #[])


def m_view_0 (this : JV) (jargs : Array JV) : JM JV := do
    try
        let mut l_success : JV := (<- JR.callStatic "XmlDocumentHelper" "toString_1" #[(<- JR.call this "getDoc_0" #[])])
        let mut l_result : JV := (<- JR.call (<- JR.new "TransformInfoCustomUriTransformer" #[(<- JR.getField this "abeClientInformation"), (<- JR.call this "getTransformInfoInterface_0" #[])]) "translate_1" #[l_success])
        return l_result
    catch jex0 =>
        if (<- JR.isInstanceOfAny jex0 #["Exception"]) then
            let mut l_e : JV := jex0
            if JR.truth (<- JR.call (<- JR.getStatic "LogConfigTypes" "LOGGING") "contains_1" #[(<- JR.getField (<- JR.callStatic "LogConfigTypeFactory" "getInstance_0" #[]) "VIEWERROR")]) then
                let _ := (<- JR.call (<- JR.getField this "logUtil") "put_4" #[(<- JR.getField (<- JR.getField this "commonStrings") "EXCEPTION"), this, (JV.str "view()"), l_e])
                pure ()
            throw l_e
        else
            throw jex0
    pure JV.null


def jinit_1 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_transformInfoInterface : JV := (JR.arg jargs 0)
    let _ <- JR.superInit "Object" this #[]
    let _ <- jfields this
    if JR.truth (<- JR.call (<- JR.getStatic "LogConfigTypes" "LOGGING") "contains_1" #[(<- JR.getField (<- JR.callStatic "LogConfigTypeFactory" "getInstance_0" #[]) "VIEW")]) then
        let _ := (<- JR.call (<- JR.getField this "logUtil") "putF_3" #[(<- JR.concat (JV.str "View Name: ") (<- JR.call l_transformInfoInterface "getName_0" #[])), this, (<- JR.getField (<- JR.getField this "commonStrings") "CONSTRUCTOR")])
        pure ()
    let _ := (<- JR.call this "setTransformInfoInterface_1" #[l_transformInfoInterface])
    let _ := (<- JR.call this "setTransformDocumentInterface_1" #[(<- JR.callStatic "TransformDocumentFactory" "getInstance_0" #[])])
    pure this

initialize JR.registerClass {
    name := "CustomUriTransformView",
    javaName := "views.CustomUriTransformView",
    super := "Object",
    interfaces := #["TransformInterface"],
    isInterface := false,
    fields := #[("logUtil", JV.null), ("commonStrings", JV.null), ("abeClientInformation", JV.null), ("transformInfoInterface", JV.null), ("transformDocumentInterface", JV.null), ("NO_TYPE", (JV.int 0))],
    statics := #[],
    methods := #[
        ("getTypeId_0", #[], false, m_getTypeId_0), 
        ("getTransformInfoInterface_0", #[], false, m_getTransformInfoInterface_0), 
        ("setTransformInfoInterface_1", #["TransformInfoInterface"], false, m_setTransformInfoInterface_1), 
        ("getTransformDocumentInterface_0", #[], false, m_getTransformDocumentInterface_0), 
        ("setTransformDocumentInterface_1", #["TransformDocumentInterface"], false, m_setTransformDocumentInterface_1), 
        ("toXmlDoc_0", #[], false, m_toXmlDoc_0), 
        ("getDoc_0", #[], false, m_getDoc_0), 
        ("view_0", #[], false, m_view_0), 
        ("jinit_1", #["TransformInfoInterface"], false, jinit_1)],
    fieldInit := jfields,
    clinit := jclinit }

end jclass_CustomUriTransformView


