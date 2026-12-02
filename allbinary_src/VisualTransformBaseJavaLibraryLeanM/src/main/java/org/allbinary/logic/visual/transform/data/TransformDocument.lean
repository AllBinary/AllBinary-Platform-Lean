-- Generated Code Do Not Modify
-- package org.allbinary.logic.visual.transform.data
import AllBinaryJava
set_option linter.unusedVariables false
set_option maxHeartbeats 0
set_option maxRecDepth 20000


namespace jclass_TransformDocument

def jfields (this : JV) : JM JV := do
    JR.setField this "logUtil" (<- JR.callStatic "LogUtil" "getInstance_0" #[])
    JR.setField this "commonStrings" (<- JR.callStatic "CommonStrings" "getInstance_0" #[])
    pure JV.null

def jclinit : JM JV := do
    pure JV.null


def m_getBaseNode_0 (this : JV) (jargs : Array JV) : JM JV := do
    return (<- JR.getField this "baseNode")


def m_getDoc_0 (this : JV) (jargs : Array JV) : JM JV := do
    return (<- JR.getField this "document")


def m_log_0 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_stringBuffer : JV := (<- JR.new "StringMaker" #[])
    if JR.truth (<- JR.ne (<- JR.getField this "baseNode") JV.null) then
        let _ := (<- JR.call l_stringBuffer "append_1" #[(JV.str "BaseNode: ")])
        let _ := (<- JR.call l_stringBuffer "append_1" #[(<- JR.call (<- JR.getField this "baseNode") "getNodeName_0" #[])])
        pure ()
    else
        let _ := (<- JR.call l_stringBuffer "append_1" #[(JV.str "Log-Error: BaseNode is Null")])
        pure ()
    let _ := (<- JR.call l_stringBuffer "append_1" #[(JV.str "\nDocument: ")])
    let _ := (<- JR.call l_stringBuffer "append_1" #[(<- JR.callStatic "XmlDocumentHelper" "toString_1" #[(<- JR.getField this "document")])])
    return (<- JR.call l_stringBuffer "toString_0" #[])


def jinit_0 (this : JV) (jargs : Array JV) : JM JV := do
    let _ <- JR.superInit "Object" this #[]
    let _ <- jfields this
    try
        JR.setField this "document" (<- JR.callStatic "DomDocumentHelper" "create_0" #[])
        let mut l_allbinaryNode : JV := (<- JR.call (<- JR.getField this "document") "createElement_1" #[(JV.str "allbinary")])
        JR.setField this "baseNode" l_allbinaryNode
        let _ := (<- JR.call (<- JR.getField this "document") "appendChild_1" #[(<- JR.getField this "baseNode")])
        if JR.truth (<- JR.call (<- JR.getStatic "LogConfigTypes" "LOGGING") "contains_1" #[(<- JR.getField (<- JR.callStatic "LogConfigTypeFactory" "getInstance_0" #[]) "SQLTAGSERROR")]) then
            let _ := (<- JR.call (<- JR.getField this "logUtil") "putF_3" #[(<- JR.call this "log_0" #[]), this, (<- JR.getField (<- JR.getField this "commonStrings") "CONSTRUCTOR")])
            pure ()
        pure ()
    catch jex0 =>
        if (<- JR.isInstanceOfAny jex0 #["Exception"]) then
            let mut l_e : JV := jex0
            if JR.truth (<- JR.call (<- JR.getStatic "LogConfigTypes" "LOGGING") "contains_1" #[(<- JR.getField (<- JR.callStatic "LogConfigTypeFactory" "getInstance_0" #[]) "SQLTAGSERROR")]) then
                let _ := (<- JR.call (<- JR.getField this "logUtil") "put_4" #[(<- JR.getField (<- JR.getField this "commonStrings") "EXCEPTION"), this, (<- JR.getField (<- JR.getField this "commonStrings") "CONSTRUCTOR"), l_e])
                pure ()
            throw l_e
        else
            throw jex0
    pure this

initialize JR.registerClass {
    name := "TransformDocument",
    javaName := "org.allbinary.logic.visual.transform.data.TransformDocument",
    super := "Object",
    interfaces := #["TransformDocumentInterface"],
    isInterface := false,
    fields := #[("logUtil", JV.null), ("commonStrings", JV.null), ("baseNode", JV.null), ("document", JV.null)],
    statics := #[],
    methods := #[
        ("getBaseNode_0", #[], false, m_getBaseNode_0), 
        ("getDoc_0", #[], false, m_getDoc_0), 
        ("log_0", #[], false, m_log_0), 
        ("jinit_0", #[], false, jinit_0)],
    fieldInit := jfields,
    clinit := jclinit }

end jclass_TransformDocument


