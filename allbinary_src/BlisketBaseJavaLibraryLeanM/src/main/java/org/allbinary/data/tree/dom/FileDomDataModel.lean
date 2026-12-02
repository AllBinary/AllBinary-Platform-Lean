-- Generated Code Do Not Modify
-- package org.allbinary.data.tree.dom
import AllBinaryJava
set_option linter.unusedVariables false
set_option maxHeartbeats 0
set_option maxRecDepth 20000


namespace jclass_FileDomDataModel

def jfields (this : JV) : JM JV := do
    pure JV.null

def jclinit : JM JV := do
    pure JV.null


def m_toXmlNode_1 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_document : JV := (JR.arg jargs 0)
    let mut l_tableMappingInterface : JV := (<- JR.new "FileTableMapping" #[(<- JR.getField this "file")])
    let mut l_hashMap : JV := (<- JR.call l_tableMappingInterface "toHashMap_0" #[])
    return (<- JR.callStatic "ModDomHelper" "createNodeWithValueNodes_3" #[l_document, (JV.str "file"), l_hashMap])


def jinit_1 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_file : JV := (JR.arg jargs 0)
    let _ <- JR.superInit "Object" this #[]
    let _ <- jfields this
    JR.setField this "file" l_file
    pure this

initialize JR.registerClass {
    name := "FileDomDataModel",
    javaName := "org.allbinary.data.tree.dom.FileDomDataModel",
    super := "Object",
    interfaces := #["DomNodeInterface"],
    isInterface := false,
    fields := #[("file", JV.null)],
    statics := #[],
    methods := #[
        ("toXmlNode_1", #["Document"], false, m_toXmlNode_1), 
        ("jinit_1", #["AbFile"], false, jinit_1)],
    fieldInit := jfields,
    clinit := jclinit }

end jclass_FileDomDataModel


