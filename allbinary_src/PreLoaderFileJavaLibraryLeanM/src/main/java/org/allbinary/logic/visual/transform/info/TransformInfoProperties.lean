-- Generated Code Do Not Modify
-- package org.allbinary.logic.visual.transform.info
import AllBinaryJava
set_option linter.unusedVariables false
set_option maxHeartbeats 0
set_option maxRecDepth 20000


namespace jclass_TransformInfoProperties

def jfields (this : JV) : JM JV := do
    pure JV.null

def jclinit : JM JV := do
    pure JV.null


def m_setName_1 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_value : JV := (JR.arg jargs 0)
    JR.setField this "name" l_value
    pure JV.null


def m_setDescription_1 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_value : JV := (JR.arg jargs 0)
    JR.setField this "description" l_value
    pure JV.null


def m_setViewFile_1 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_value : JV := (JR.arg jargs 0)
    JR.setField this "objectFileName" l_value
    pure JV.null


def m_setTemplateFile_1 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_value : JV := (JR.arg jargs 0)
    JR.setField this "templateFileName" l_value
    pure JV.null


def m_setObjectConfigFile_1 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_value : JV := (JR.arg jargs 0)
    JR.setField this "objectConfigFileName" l_value
    pure JV.null


def m_getName_0 (this : JV) (jargs : Array JV) : JM JV := do
    return (<- JR.getField this "name")


def m_getLabel_0 (this : JV) (jargs : Array JV) : JM JV := do
    return (<- JR.getField this "label")


def m_getDescription_0 (this : JV) (jargs : Array JV) : JM JV := do
    return (<- JR.getField this "description")


def m_getViewFile_0 (this : JV) (jargs : Array JV) : JM JV := do
    return (<- JR.getField this "objectFileName")


def m_getTemplateFile_0 (this : JV) (jargs : Array JV) : JM JV := do
    return (<- JR.getField this "templateFileName")


def m_getObjectConfigFile_0 (this : JV) (jargs : Array JV) : JM JV := do
    return (<- JR.getField this "objectConfigFileName")


def jinit_6 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_name : JV := (JR.arg jargs 0)
    let mut l_label : JV := (JR.arg jargs 1)
    let mut l_description : JV := (JR.arg jargs 2)
    let mut l_objectFileName : JV := (JR.arg jargs 3)
    let mut l_objectConfigFileName : JV := (JR.arg jargs 4)
    let mut l_templateFileName : JV := (JR.arg jargs 5)
    let _ <- JR.superInit "Object" this #[]
    let _ <- jfields this
    JR.setField this "name" l_name
    JR.setField this "label" l_label
    JR.setField this "description" l_description
    JR.setField this "objectFileName" l_objectFileName
    JR.setField this "templateFileName" l_templateFileName
    JR.setField this "objectConfigFileName" l_objectConfigFileName
    pure this

initialize JR.registerClass {
    name := "TransformInfoProperties",
    javaName := "org.allbinary.logic.visual.transform.info.TransformInfoProperties",
    super := "Object",
    interfaces := #[],
    isInterface := false,
    fields := #[("name", JV.null), ("label", JV.null), ("description", JV.null), ("objectFileName", JV.null), ("objectConfigFileName", JV.null), ("templateFileName", JV.null)],
    statics := #[],
    methods := #[
        ("setName_1", #["String"], false, m_setName_1), 
        ("setDescription_1", #["String"], false, m_setDescription_1), 
        ("setViewFile_1", #["String"], false, m_setViewFile_1), 
        ("setTemplateFile_1", #["String"], false, m_setTemplateFile_1), 
        ("setObjectConfigFile_1", #["String"], false, m_setObjectConfigFile_1), 
        ("getName_0", #[], false, m_getName_0), 
        ("getLabel_0", #[], false, m_getLabel_0), 
        ("getDescription_0", #[], false, m_getDescription_0), 
        ("getViewFile_0", #[], false, m_getViewFile_0), 
        ("getTemplateFile_0", #[], false, m_getTemplateFile_0), 
        ("getObjectConfigFile_0", #[], false, m_getObjectConfigFile_0), 
        ("jinit_6", #["String", "String", "String", "String", "String", "String"], false, jinit_6)],
    fieldInit := jfields,
    clinit := jclinit }

end jclass_TransformInfoProperties


