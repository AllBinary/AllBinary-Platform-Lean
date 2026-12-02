-- Generated Code Do Not Modify
-- package org.allbinary.input.automation.module.generic.configuration.profile.actions
import AllBinaryJava
set_option linter.unusedVariables false
set_option maxHeartbeats 0
set_option maxRecDepth 20000


namespace jclass_GenericProfileActions

def jfields (this : JV) : JM JV := do
    JR.setField this "logUtil" (<- JR.callStatic "LogUtil" "getInstance_0" #[])
    JR.setField this "commonFileStrings" (<- JR.callStatic "CommonDataFileStrings" "getInstance_0" #[])
    pure JV.null

def jclinit : JM JV := do
    JR.setStatic "GenericProfileActions" "DEFAULT_PROFILE_ACTIONS_PATH" (<- JR.concat (<- JR.getStatic "GenericProfiles" "DEFAULT_PROFILES_PATH") (JV.str "actions/"))
    pure JV.null


def m_init_1 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_genericProfileActionsJPanel : JV := (JR.arg jargs 0)
    let _ := (<- JR.call this "setGenericProfileActionsJPanel_1" #[l_genericProfileActionsJPanel])
    JR.setField this "actionsDefaultListModelHelper" (<- JR.new "DefaultListModelHelper" #[])
    let _ := (<- JR.call this "setHashMap_1" #[(<- JR.new "HashMap" #[])])
    pure JV.null


def m_save_0 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_idFile : JV := (<- JR.new "FileOutputStream" #[(<- JR.concat (<- JR.concat (<- JR.getStatic "GenericProfileActions" "DEFAULT_PROFILE_ACTIONS_PATH") (<- JR.call this "getName_0" #[])) (<- JR.getField (<- JR.getField this "commonFileStrings") "_XML"))])
    let mut l_idOutData : JV := (<- JR.new "DataOutputStream" #[l_idFile])
    let _ := (<- JR.call l_idOutData "writeBytes_1" #[(<- JR.callStatic "XmlDocumentHelper" "toString_1" #[(<- JR.call this "toXmlDoc_0" #[])])])
    pure JV.null


def m_getFile_1 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_name : JV := (JR.arg jargs 0)
    let mut l_fileName : JV := (<- JR.concat (<- JR.concat (<- JR.getStatic "GenericProfileActions" "DEFAULT_PROFILE_ACTIONS_PATH") l_name) (<- JR.getField (<- JR.getField this "commonFileStrings") "_XML"))
    return (<- JR.new "File" #[l_fileName])


def m_load_0 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_file : JV := (<- JR.call this "getFile_1" #[(<- JR.call this "getName_0" #[])])
    if JR.truth (<- JR.call l_file "isFile_0" #[]) then
        let mut l_idFile : JV := (<- JR.new "FileInputStream" #[l_file])
        let _ := (<- JR.call this "fileInit_1" #[l_idFile])
        pure ()
    else
        let _ := (<- JR.call (<- JR.getField this "logUtil") "putF_3" #[(<- JR.concat (JV.str "No Profile: ") (<- JR.call l_file "getAbsolutePath_0" #[])), this, (JV.str "Contructor")])
        pure ()
    pure JV.null


def m_fileInit_1 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_fileInputStream : JV := (JR.arg jargs 0)
    let mut l_bytes : JV := (<- JR.newArray "B" 1 #[(JV.int 100000)])
    let mut l_length : JV := (JR.asI (<- JR.call l_fileInputStream "read_1" #[l_bytes]))
    let mut l_data : JV := (<- JR.new "String" #[l_bytes])
    let mut l_endIndex : JV := (JR.asI (<- JR.call l_data "lastIndexOf_1" #[(JV.char 62)]))
    let mut l_document : JV := (<- JR.callStatic "DomDocumentHelper" "create_1" #[(<- JR.call l_data "substring_2" #[(JV.int 0), (<- JR.add l_endIndex (JV.int 1))])])
    let mut l_nameNodeList : JV := (<- JR.call l_document "getElementsByTagName_1" #[(<- JR.getStatic "GenericProfileActionsData" "NAME")])
    let _ := (<- JR.call (<- JR.getField this "logUtil") "putF_3" #[(<- JR.concat (JV.str "Number Of Profiles Specified: ") (<- JR.call l_nameNodeList "getLength_0" #[])), this, (JV.str "Contructor")])
    if true then
        let mut l_index : JV := (JR.asI (JV.int 0))
        repeat
            if !(JR.truth (<- JR.lt l_index (<- JR.call l_nameNodeList "getLength_0" #[]))) then break
            let mut l_node : JV := (<- JR.call l_nameNodeList "item_1" #[l_index])
            let mut l_nodeList : JV := (<- JR.call l_node "getChildNodes_0" #[])
            if JR.truth (<- JR.ne l_nodeList JV.null) then
                let _ := (<- JR.call this "initActions_1" #[l_nodeList])
                pure ()
            else
                throw (<- JR.new "Exception" #[(<- JR.concat (<- JR.getStatic "GenericProfileActionData" "NAME") (JV.str " Name Node Node Children"))])
            l_index := (JR.inc l_index)
            pure ()
        pure ()
    let _ := (<- JR.call (<- JR.getField this "logUtil") "putF_3" #[(<- JR.concat (<- JR.concat (JV.str "Loaded: ") (<- JR.call (<- JR.call this "getHashMap_0" #[]) "size_0" #[])) (JV.str " Configuration Profile Action(s)")), this, (JV.str "Contructor")])
    let _ := (<- JR.call (<- JR.call this "getDefaultListModelHelper_0" #[]) "initDefaultModelList_0" #[])
    pure JV.null


def m_initActions_1 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_nodeList : JV := (JR.arg jargs 0)
    if true then
        let mut l_index : JV := (JR.asI (JV.int 0))
        repeat
            if !(JR.truth (<- JR.lt l_index (<- JR.call l_nodeList "getLength_0" #[]))) then break
            let mut l_actionNode : JV := (<- JR.call l_nodeList "item_1" #[l_index])
            if JR.truth (<- JR.ne l_actionNode JV.null) then
                let mut l_genericConfigurationProfileAction : JV := (<- JR.new "GenericProfileAction" #[(<- JR.call (<- JR.call this "getGenericProfileActionsJPanel_0" #[]) "getGenericProfileActionJPanel_0" #[]), l_actionNode])
                let _ := (<- JR.call (<- JR.call this "getHashMap_0" #[]) "put_2" #[(<- JR.call l_genericConfigurationProfileAction "getName_0" #[]), l_genericConfigurationProfileAction])
                let _ := (<- JR.call (<- JR.call this "getDefaultListModelHelper_0" #[]) "add_1" #[(<- JR.call l_genericConfigurationProfileAction "getName_0" #[])])
                pure ()
            else
                throw (<- JR.new "Exception" #[(<- JR.concat (<- JR.getStatic "GenericProfileActionData" "NAME") (JV.str " Node Null"))])
            l_index := (JR.inc l_index)
            pure ()
        pure ()
    pure JV.null


def m_getDefaultListModelHelper_0 (this : JV) (jargs : Array JV) : JM JV := do
    return (<- JR.getField this "actionsDefaultListModelHelper")


def m_getAction_1 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_string : JV := (JR.arg jargs 0)
    return (<- JR.call (<- JR.call this "getHashMap_0" #[]) "get_1" #[l_string])


def m_add_1 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_name : JV := (JR.arg jargs 0)
    let mut l_genericProfileAction : JV := (<- JR.new "GenericProfileAction" #[l_name])
    let _ := (<- JR.call (<- JR.call this "getHashMap_0" #[]) "put_2" #[(<- JR.call l_genericProfileAction "getName_0" #[]), l_genericProfileAction])
    let _ := (<- JR.call (<- JR.call this "getDefaultListModelHelper_0" #[]) "add_1" #[(<- JR.call l_genericProfileAction "getName_0" #[])])
    let _ := (<- JR.call (<- JR.call this "getDefaultListModelHelper_0" #[]) "initDefaultModelList_0" #[])
    let _ := (<- JR.call this "save_0" #[])
    pure JV.null


def m_remove_1 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_name : JV := (JR.arg jargs 0)
    let _ := (<- JR.call (<- JR.call this "getHashMap_0" #[]) "remove_1" #[l_name])
    let _ := (<- JR.call (<- JR.call this "getDefaultListModelHelper_0" #[]) "remove_1" #[l_name])
    let _ := (<- JR.call (<- JR.call this "getDefaultListModelHelper_0" #[]) "initDefaultModelList_0" #[])
    let _ := (<- JR.call this "save_0" #[])
    pure JV.null


def m_toHashMap_0 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_hashMap : JV := (<- JR.call (<- JR.callStatic "StdUtil" "getInstance_0" #[]) "createHashMap_0" #[])
    let _ := (<- JR.call (<- JR.getField this "logUtil") "putF_3" #[(<- JR.concat (JV.str "HashMap: ") (<- JR.call l_hashMap "toString_0" #[])), this, (JV.str "toHashMap()")])
    return l_hashMap


def m_toXmlNode_1 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_document : JV := (JR.arg jargs 0)
    let mut l_node : JV := (<- JR.call l_document "createElement_1" #[(<- JR.getStatic "GenericProfileActionsData" "NAME")])
    let mut l_set : JV := (<- JR.call (<- JR.call this "getHashMap_0" #[]) "keySet_0" #[])
    let mut l_actionNameArray : JV := (<- JR.call l_set "toArray_0" #[])
    let mut l_size : JV := (JR.asI (<- JR.alen l_actionNameArray))
    if true then
        let mut l_index : JV := (JR.asI (JV.int 0))
        repeat
            if !(JR.truth (<- JR.lt l_index l_size)) then break
            let mut l_nextActionName : JV := (<- JR.aget l_actionNameArray l_index)
            let mut l_nextGenericProfileAction : JV := (<- JR.call this "getAction_1" #[l_nextActionName])
            let _ := (<- JR.call l_node "appendChild_1" #[(<- JR.call l_nextGenericProfileAction "toXmlNode_1" #[l_document])])
            l_index := (JR.inc l_index)
            pure ()
        pure ()
    return l_node


def m_toXmlDoc_0 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_document : JV := (<- JR.callStatic "DomDocumentHelper" "create_0" #[])
    let mut l_node : JV := (<- JR.call this "toXmlNode_1" #[l_document])
    let _ := (<- JR.call l_document "appendChild_1" #[l_node])
    return l_document


def m_getGenericProfileActionsJPanel_0 (this : JV) (jargs : Array JV) : JM JV := do
    return (<- JR.getField this "genericProfileActionsJPanel")


def m_setGenericProfileActionsJPanel_1 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_genericProfileActionsJPanel : JV := (JR.arg jargs 0)
    JR.setField this "genericProfileActionsJPanel" l_genericProfileActionsJPanel
    pure JV.null


def m_getHashMap_0 (this : JV) (jargs : Array JV) : JM JV := do
    return (<- JR.getField this "hashMap")


def m_setHashMap_1 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_hashMap : JV := (JR.arg jargs 0)
    JR.setField this "hashMap" l_hashMap
    pure JV.null


def m_getName_0 (this : JV) (jargs : Array JV) : JM JV := do
    return (<- JR.getField this "name")


def m_setName_1 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_name : JV := (JR.arg jargs 0)
    JR.setField this "name" l_name
    pure JV.null


def jinit_2 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_genericProfileActionsJPanel : JV := (JR.arg jargs 0)
    let mut l_name : JV := (JR.arg jargs 1)
    let _ <- JR.superInit "Object" this #[]
    let _ <- jfields this
    let _ := (<- JR.call this "setName_1" #[l_name])
    let _ := (<- JR.call this "init_1" #[l_genericProfileActionsJPanel])
    let _ := (<- JR.call this "load_0" #[])
    pure this


def jinit_3_GenericProfileActionsJPanel_AbPath_String (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_genericProfileActionsJPanel : JV := (JR.arg jargs 0)
    let mut l_abPath : JV := (JR.arg jargs 1)
    let mut l_name : JV := (JR.arg jargs 2)
    let _ <- JR.superInit "Object" this #[]
    let _ <- jfields this
    let _ := (<- JR.call this "setName_1" #[l_name])
    let _ := (<- JR.call this "init_1" #[l_genericProfileActionsJPanel])
    let _ := (<- JR.call this "load_0" #[])
    pure this


def jinit_3_GenericProfileActionsJPanel_FileInputStream_String (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_genericProfileActionsJPanel : JV := (JR.arg jargs 0)
    let mut l_fileInputStream : JV := (JR.arg jargs 1)
    let mut l_name : JV := (JR.arg jargs 2)
    let _ <- JR.superInit "Object" this #[]
    let _ <- jfields this
    let _ := (<- JR.call this "setName_1" #[l_name])
    let _ := (<- JR.call this "init_1" #[l_genericProfileActionsJPanel])
    let _ := (<- JR.call this "fileInit_1" #[l_fileInputStream])
    pure this

initialize JR.registerClass {
    name := "GenericProfileActions",
    javaName := "org.allbinary.input.automation.module.generic.configuration.profile.actions.GenericProfileActions",
    super := "Object",
    interfaces := #["DomNodeInterface", "DomDocumentMappingInterface"],
    isInterface := false,
    fields := #[("logUtil", JV.null), ("commonFileStrings", JV.null), ("name", JV.null), ("genericProfileActionsJPanel", JV.null), ("actionsDefaultListModelHelper", JV.null), ("hashMap", JV.null)],
    statics := #[("DEFAULT_PROFILE_ACTIONS_PATH", JV.null)],
    methods := #[
        ("init_1", #["GenericProfileActionsJPanel"], false, m_init_1), 
        ("save_0", #[], false, m_save_0), 
        ("getFile_1", #["String"], false, m_getFile_1), 
        ("load_0", #[], false, m_load_0), 
        ("fileInit_1", #["FileInputStream"], false, m_fileInit_1), 
        ("initActions_1", #["NodeList"], false, m_initActions_1), 
        ("getDefaultListModelHelper_0", #[], false, m_getDefaultListModelHelper_0), 
        ("getAction_1", #["String"], false, m_getAction_1), 
        ("add_1", #["String"], false, m_add_1), 
        ("remove_1", #["String"], false, m_remove_1), 
        ("toHashMap_0", #[], false, m_toHashMap_0), 
        ("toXmlNode_1", #["Document"], false, m_toXmlNode_1), 
        ("toXmlDoc_0", #[], false, m_toXmlDoc_0), 
        ("getGenericProfileActionsJPanel_0", #[], false, m_getGenericProfileActionsJPanel_0), 
        ("setGenericProfileActionsJPanel_1", #["GenericProfileActionsJPanel"], false, m_setGenericProfileActionsJPanel_1), 
        ("getHashMap_0", #[], false, m_getHashMap_0), 
        ("setHashMap_1", #["HashMap"], false, m_setHashMap_1), 
        ("getName_0", #[], false, m_getName_0), 
        ("setName_1", #["String"], false, m_setName_1), 
        ("jinit_2", #["GenericProfileActionsJPanel", "String"], false, jinit_2), 
        ("jinit_3", #["GenericProfileActionsJPanel", "AbPath", "String"], false, jinit_3_GenericProfileActionsJPanel_AbPath_String), 
        ("jinit_3", #["GenericProfileActionsJPanel", "FileInputStream", "String"], false, jinit_3_GenericProfileActionsJPanel_FileInputStream_String)],
    fieldInit := jfields,
    clinit := jclinit }

end jclass_GenericProfileActions


