-- Generated Code Do Not Modify
-- package org.allbinary.data.tree.dom.document
import AllBinaryJava
set_option linter.unusedVariables false
set_option maxHeartbeats 0
set_option maxRecDepth 20000


namespace jclass_DomDocumentFileHelper

def jfields (this : JV) : JM JV := do
    pure JV.null

def jclinit : JM JV := do
    pure JV.null


def m_createDocument_1 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_xmlFile : JV := (JR.arg jargs 0)
    try
        return (<- JR.callStatic "DomDocumentHelper" "create_1" #[(<- JR.callStatic "AbFileInputStream" "createFromAbFile_1" #[l_xmlFile])])
    catch jex0 =>
        if (<- JR.isInstanceOfAny jex0 #["Exception"]) then
            let mut l_e : JV := jex0
            throw l_e
        else
            throw jex0
    pure JV.null


def m_save_2 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_file : JV := (JR.arg jargs 0)
    let mut l_document : JV := (JR.arg jargs 1)
    let mut l_dataOutputStream : JV := JV.null
    try
        let mut l_copyTransformerFactory : JV := (<- JR.callStatic "TransformerFactory" "newInstance_0" #[])
        let mut l_copyTransformer : JV := (<- JR.call l_copyTransformerFactory "newTransformer_0" #[])
        let mut l_domSource : JV := (<- JR.new "DOMSource" #[l_document])
        if JR.truth (<- JR.call l_file "isFile_0" #[]) then
            let _ := (<- JR.call l_file "delete_0" #[])
            pure ()
        let _ := (<- JR.call l_file "createNewFile_0" #[])
        l_dataOutputStream := (<- JR.call (<- JR.callStatic "DataOutputStreamFactory" "getInstance_0" #[]) "getInstanceForAbFile_1" #[l_file])
        let mut l_streamResult : JV := (<- JR.new "StreamResult" #[l_dataOutputStream])
        let _ := (<- JR.call l_copyTransformer "transform_2" #[l_domSource, l_streamResult])
        let _ := (<- JR.call l_dataOutputStream "flush_0" #[])
        pure ()
    catch jex1 =>
        if (<- JR.isInstanceOfAny jex1 #["Exception"]) then
            let mut l_e : JV := jex1
            throw l_e
        else
            throw jex1
    finally
        let _ := (<- JR.call (<- JR.callStatic "StreamUtil" "getInstance_0" #[]) "close_1" #[l_dataOutputStream])
        pure ()
    pure JV.null


def jinit_0 (this : JV) (jargs : Array JV) : JM JV := do
    let _ <- JR.superInit "Object" this #[]
    let _ <- jfields this
    pure this

initialize JR.registerClass {
    name := "DomDocumentFileHelper",
    javaName := "org.allbinary.data.tree.dom.document.DomDocumentFileHelper",
    super := "Object",
    interfaces := #[],
    isInterface := false,
    fields := #[],
    statics := #[],
    methods := #[
        ("createDocument_1", #["AbFile"], true, m_createDocument_1), 
        ("save_2", #["AbFile", "Document"], true, m_save_2), 
        ("jinit_0", #[], false, jinit_0)],
    fieldInit := jfields,
    clinit := jclinit }

end jclass_DomDocumentFileHelper


