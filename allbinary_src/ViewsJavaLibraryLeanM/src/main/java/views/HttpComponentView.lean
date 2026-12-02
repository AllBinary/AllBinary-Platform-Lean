-- Generated Code Do Not Modify
-- package views
import AllBinaryJava
set_option linter.unusedVariables false
set_option maxHeartbeats 0
set_option maxRecDepth 20000


namespace jclass_HttpComponentView

def jfields (this : JV) : JM JV := do
    JR.setField this "logUtil_HttpComponentView" (<- JR.callStatic "LogUtil" "getInstance_0" #[])
    JR.setField this "abeClientInformation" (<- JR.callStatic "ServiceClientInformationInterfaceFactory" "getInstance_0" #[])
    JR.setField this "NO_TYPE" (JR.asI (JV.int 0))
    pure JV.null

def jclinit : JM JV := do
    pure JV.null


def m_getTypeId_0 (this : JV) (jargs : Array JV) : JM JV := do
    return (JR.asI (<- JR.getField this "NO_TYPE"))


def m_getTransformDocumentInterface_0 (this : JV) (jargs : Array JV) : JM JV := do
    return (<- JR.getField this "transformDocumentInterface")


def m_setTransformDocumentInterface_1 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_transformDocumentInterface : JV := (JR.arg jargs 0)
    JR.setField this "transformDocumentInterface" l_transformDocumentInterface
    pure JV.null


def m_addDomNodeInterface_1 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_domNodeInterface : JV := (JR.arg jargs 0)
    let _ := (<- JR.call (<- JR.getField this "domNodeInterfaceVector") "add_1" #[l_domNodeInterface])
    pure JV.null


def m_toXmlDoc_0 (this : JV) (jargs : Array JV) : JM JV := do
    try
        let mut l_size : JV := (JR.asI (<- JR.call (<- JR.getField this "domNodeInterfaceVector") "size_0" #[]))
        if true then
            let mut l_index : JV := (JR.asI (JV.int 0))
            repeat
                if !(JR.truth (<- JR.lt l_index l_size)) then break
                let mut l_domNodeInterface : JV := (<- JR.call (<- JR.getField this "domNodeInterfaceVector") "get_1" #[l_index])
                let _ := (<- JR.call (<- JR.call (<- JR.getField this "transformDocumentInterface") "getBaseNode_0" #[]) "appendChild_1" #[(<- JR.call l_domNodeInterface "toXmlNode_1" #[(<- JR.call (<- JR.getField this "transformDocumentInterface") "getDoc_0" #[])])])
                l_index := (JR.inc l_index)
                pure ()
            pure ()
        return (<- JR.call (<- JR.call this "getTransformDocumentInterface_0" #[]) "getDoc_0" #[])
    catch jex0 =>
        if (<- JR.isInstanceOfAny jex0 #["Exception"]) then
            let mut l_e : JV := jex0
            if JR.truth (<- JR.call (<- JR.getStatic "LogConfigTypes" "LOGGING") "contains_1" #[(<- JR.getField (<- JR.callStatic "LogConfigTypeFactory" "getInstance_0" #[]) "VIEWERROR")]) then
                let _ := (<- JR.call (<- JR.getField this "logUtil_HttpComponentView") "put_4" #[(<- JR.getField (<- JR.getInherited this "HttpComponentView" "commonStrings") "EXCEPTION"), this, (JV.str "toXmlDoc()"), l_e])
                pure ()
            throw l_e
        else
            throw jex0
    pure JV.null


def m_getDoc_0 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_document : JV := (<- JR.call (<- JR.call this "getTransformInfoInterface_0" #[]) "getDataDocument_0" #[])
    let mut l_node : JV := (<- JR.callStatic "DomNodeHelper" "getFirstChildElement_1" #[l_document])
    if JR.truth (<- JR.ne l_node JV.null) then
        let mut l_dataNode : JV := (<- JR.call (<- JR.call (<- JR.call this "getTransformDocumentInterface_0" #[]) "getDoc_0" #[]) "importNode_2" #[l_node, (JV.bool true)])
        if JR.truth (<- JR.ne l_dataNode JV.null) then
            let _ := (<- JR.call (<- JR.call (<- JR.call this "getTransformDocumentInterface_0" #[]) "getBaseNode_0" #[]) "appendChild_1" #[l_dataNode])
            pure ()
        pure ()
    return (<- JR.call (<- JR.call this "getTransformDocumentInterface_0" #[]) "getDoc_0" #[])


def m_view_0 (this : JV) (jargs : Array JV) : JM JV := do
    try
        let _ := (<- JR.call this "toXmlDoc_0" #[])
        let mut l_success : JV := (<- JR.callStatic "XmlDocumentHelper" "toString_1" #[(<- JR.call this "getDoc_0" #[])])
        let mut l_result : JV := (<- JR.call (<- JR.new "BasicTransformer" #[(<- JR.getField this "abeClientInformation"), (<- JR.call this "getTransformInfoInterface_0" #[])]) "translate_1" #[l_success])
        return l_result
    catch jex1 =>
        if (<- JR.isInstanceOfAny jex1 #["Exception"]) then
            let mut l_e : JV := jex1
            if JR.truth (<- JR.call (<- JR.getStatic "LogConfigTypes" "LOGGING") "contains_1" #[(<- JR.getField (<- JR.callStatic "LogConfigTypeFactory" "getInstance_0" #[]) "TAGHELPERERROR")]) then
                let _ := (<- JR.call (<- JR.getField this "logUtil_HttpComponentView") "put_4" #[(<- JR.getField (<- JR.getInherited this "HttpComponentView" "commonStrings") "EXCEPTION"), this, (JV.str "view()"), l_e])
                pure ()
            throw l_e
        else
            throw jex1
    pure JV.null


def m_getTransformInfoInterface_0 (this : JV) (jargs : Array JV) : JM JV := do
    return (<- JR.callSuper "TransformInfoHttpComposite" this "getTransformInfoInterface_0" #[])


def jinit_1 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_transformInfoInterface : JV := (JR.arg jargs 0)
    let _ <- JR.superInit "TransformInfoHttpComposite" this #[l_transformInfoInterface]
    let _ <- jfields this
    if JR.truth (<- JR.call (<- JR.getStatic "LogConfigTypes" "LOGGING") "contains_1" #[(<- JR.getField (<- JR.callStatic "LogConfigTypeFactory" "getInstance_0" #[]) "VIEW")]) then
        let _ := (<- JR.call (<- JR.getField this "logUtil_HttpComponentView") "putF_3" #[(<- JR.concat (JV.str "View Name: ") (<- JR.call l_transformInfoInterface "getName_0" #[])), this, (<- JR.getField (<- JR.getInherited this "HttpComponentView" "commonStrings") "CONSTRUCTOR")])
        pure ()
    JR.setField this "domNodeInterfaceVector" (<- JR.new "BasicArrayListD" #[])
    let _ := (<- JR.call this "setTransformDocumentInterface_1" #[(<- JR.callStatic "TransformHttpRequestDocumentFactory" "getInstance_2" #[(<- JR.callInherited this "HttpComponentView" "getPageContext_0" #[]), (<- JR.callInherited this "HttpComponentView" "getWeblisketSession_0" #[])])])
    pure this

initialize JR.registerClass {
    name := "HttpComponentView",
    javaName := "views.HttpComponentView",
    super := "TransformInfoHttpComposite",
    interfaces := #["TransformInterface"],
    isInterface := false,
    fields := #[("logUtil_HttpComponentView", JV.null), ("abeClientInformation", JV.null), ("domNodeInterfaceVector", JV.null), ("transformDocumentInterface", JV.null), ("NO_TYPE", (JV.int 0))],
    statics := #[],
    methods := #[
        ("getTypeId_0", #[], false, m_getTypeId_0), 
        ("getTransformDocumentInterface_0", #[], false, m_getTransformDocumentInterface_0), 
        ("setTransformDocumentInterface_1", #["TransformDocumentInterface"], false, m_setTransformDocumentInterface_1), 
        ("addDomNodeInterface_1", #["DomNodeInterface"], false, m_addDomNodeInterface_1), 
        ("toXmlDoc_0", #[], false, m_toXmlDoc_0), 
        ("getDoc_0", #[], false, m_getDoc_0), 
        ("view_0", #[], false, m_view_0), 
        ("getTransformInfoInterface_0", #[], false, m_getTransformInfoInterface_0), 
        ("jinit_1", #["TransformInfoInterface"], false, jinit_1)],
    fieldInit := jfields,
    clinit := jclinit }

end jclass_HttpComponentView


