-- Generated Code Do Not Modify
-- package org.allbinary.data.tree.dom
import AllBinaryJava
set_option linter.unusedVariables false
set_option maxHeartbeats 0
set_option maxRecDepth 20000


namespace jclass_DirectoryDataModel

def jfields (this : JV) : JM JV := do
    JR.setField this "NO_TYPE" (JR.asI (JV.int 0))
    pure JV.null

def jclinit : JM JV := do
    pure JV.null


def m_getTypeId_0 (this : JV) (jargs : Array JV) : JM JV := do
    return (JR.asI (<- JR.getField this "NO_TYPE"))


def m_getTransformInfoInterface_0 (this : JV) (jargs : Array JV) : JM JV := do
    return JV.null


def m_setTransformDocumentInterface_1 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_transformDocumentInterface : JV := (JR.arg jargs 0)
    JR.setField this "transformDocumentInterface" l_transformDocumentInterface
    pure JV.null


def m_getTransformDocumentInterface_0 (this : JV) (jargs : Array JV) : JM JV := do
    return (<- JR.getField this "transformDocumentInterface")


def m_toXmlNode_1 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_document : JV := (JR.arg jargs 0)
    let mut l_dirNode : JV := (<- JR.call l_document "createElement_1" #[(JV.str "dir")])
    let mut l_size : JV := (JR.asI (<- JR.call (<- JR.getField this "fileBasicArrayList") "size_0" #[]))
    let mut l_nextFile : JV := JV.null
    let mut l_fileNode : JV := JV.null
    if true then
        let mut l_index : JV := (JR.asI (JV.int 0))
        repeat
            if !(JR.truth (<- JR.lt l_index l_size)) then break
            l_nextFile := (<- JR.call (<- JR.getField this "fileBasicArrayList") "get_1" #[l_index])
            l_fileNode := (<- JR.call (<- JR.new "FileDomDataModel" #[l_nextFile]) "toXmlNode_1" #[l_document])
            let _ := (<- JR.call l_dirNode "appendChild_1" #[l_fileNode])
            l_index := (JR.inc l_index)
            pure ()
        pure ()
    return l_dirNode


def m_toXmlDoc_0 (this : JV) (jargs : Array JV) : JM JV := do
    return (<- JR.call (<- JR.call this "getTransformDocumentInterface_0" #[]) "getDoc_0" #[])


def m_view_0 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_node : JV := (<- JR.call this "toXmlNode_1" #[(<- JR.call (<- JR.call this "getTransformDocumentInterface_0" #[]) "getDoc_0" #[])])
    let _ := (<- JR.call (<- JR.call (<- JR.call this "getTransformDocumentInterface_0" #[]) "getBaseNode_0" #[]) "appendChild_1" #[l_node])
    return (<- JR.callStatic "XmlDocumentHelper" "toString_1" #[(<- JR.call (<- JR.call this "getTransformDocumentInterface_0" #[]) "getDoc_0" #[])])


def jinit_1 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_file : JV := (JR.arg jargs 0)
    let _ <- JR.superInit "Object" this #[]
    let _ <- jfields this
    JR.setField this "fileBasicArrayList" (<- JR.call (<- JR.callStatic "Directory" "getInstance_0" #[]) "search_1" #[l_file])
    JR.setField this "transformDocumentInterface" (<- JR.callStatic "TransformDocumentFactory" "getInstance_0" #[])
    pure this

initialize JR.registerClass {
    name := "DirectoryDataModel",
    javaName := "org.allbinary.data.tree.dom.DirectoryDataModel",
    super := "Object",
    interfaces := #["DomNodeInterface", "TransformInterface"],
    isInterface := false,
    fields := #[("fileBasicArrayList", JV.null), ("transformDocumentInterface", JV.null), ("NO_TYPE", (JV.int 0))],
    statics := #[],
    methods := #[
        ("getTypeId_0", #[], false, m_getTypeId_0), 
        ("getTransformInfoInterface_0", #[], false, m_getTransformInfoInterface_0), 
        ("setTransformDocumentInterface_1", #["TransformDocumentInterface"], false, m_setTransformDocumentInterface_1), 
        ("getTransformDocumentInterface_0", #[], false, m_getTransformDocumentInterface_0), 
        ("toXmlNode_1", #["Document"], false, m_toXmlNode_1), 
        ("toXmlDoc_0", #[], false, m_toXmlDoc_0), 
        ("view_0", #[], false, m_view_0), 
        ("jinit_1", #["AbFile"], false, jinit_1)],
    fieldInit := jfields,
    clinit := jclinit }

end jclass_DirectoryDataModel


