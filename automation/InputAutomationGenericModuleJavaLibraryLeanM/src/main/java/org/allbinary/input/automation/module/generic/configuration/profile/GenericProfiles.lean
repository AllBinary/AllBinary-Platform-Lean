-- Generated Code Do Not Modify
-- package org.allbinary.input.automation.module.generic.configuration.profile
import AllBinaryJava
set_option linter.unusedVariables false
set_option maxHeartbeats 0
set_option maxRecDepth 20000


namespace jclass_GenericProfiles

def jfields (this : JV) : JM JV := do
    JR.setField this "logUtil" (<- JR.callStatic "LogUtil" "getInstance_0" #[])
    pure JV.null

def jclinit : JM JV := do
    JR.setStatic "GenericProfiles" "DEFAULT_PROFILE_ACTIONS_PATH" (<- JR.concat (<- JR.getStatic "GenericProfiles" "DEFAULT_PROFILES_PATH") (JV.str "actions/"))
    JR.setStatic "GenericProfiles" "DEFAULT_FILE" (<- JR.concat (<- JR.getStatic "GenericProfiles" "DEFAULT_PROFILES_PATH") (JV.str "profiles.xml"))
    pure JV.null


def m_initProfiles_1 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_node : JV := (JR.arg jargs 0)
    let mut l_nodeList : JV := (<- JR.call l_node "getChildNodes_0" #[])
    if true then
        let mut l_index : JV := (JR.asI (JV.int 0))
        repeat
            if !(JR.truth (<- JR.lt l_index (<- JR.call l_nodeList "getLength_0" #[]))) then break
            let mut l_profileNameNode : JV := (<- JR.call l_nodeList "item_1" #[l_index])
            if JR.truth (<- JR.eq (<- JR.call (<- JR.call l_profileNameNode "getNodeName_0" #[]) "compareTo_1" #[(<- JR.getStatic "GenericProfileData" "NAME")]) (JV.int 0)) then
                let mut l_genericProfile : JV := (<- JR.new "GenericProfile" #[l_profileNameNode])
                let _ := (<- JR.call (<- JR.getField this "hashMap") "put_2" #[(<- JR.call l_genericProfile "getName_0" #[]), l_genericProfile])
                let _ := (<- JR.call (<- JR.call this "getDefaultListModelHelper_0" #[]) "add_1" #[(<- JR.call l_genericProfile "getName_0" #[])])
                pure ()
            l_index := (JR.inc l_index)
            pure ()
        pure ()
    pure JV.null


def m_getDefaultListModelHelper_0 (this : JV) (jargs : Array JV) : JM JV := do
    return (<- JR.getField this "profilesDefaultListModelHelper")


def m_get_1 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_name : JV := (JR.arg jargs 0)
    let mut l_genericProfile : JV := (<- JR.call (<- JR.getField this "hashMap") "get_1" #[l_name])
    if JR.truth (<- JR.eq l_genericProfile JV.null) then
        let mut l_commonStrings : JV := (<- JR.callStatic "CommonStrings" "getInstance_0" #[])
        let _ := (<- JR.call (<- JR.getField this "logUtil") "putF_3" #[(<- JR.concat (<- JR.concat (<- JR.concat (JV.str "No Generic Profile Named: ") l_name) (JV.str " availability was: ")) (<- JR.getField this "hashMap")), this, (<- JR.getField l_commonStrings "GET")])
        pure ()
    return l_genericProfile


def m_add_1 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_name : JV := (JR.arg jargs 0)
    let _ := (<- JR.call (<- JR.getField this "hashMap") "put_2" #[l_name, (<- JR.new "GenericProfile" #[l_name])])
    let _ := (<- JR.call (<- JR.call this "getDefaultListModelHelper_0" #[]) "add_1" #[l_name])
    let _ := (<- JR.call (<- JR.call this "getDefaultListModelHelper_0" #[]) "initDefaultModelList_0" #[])
    let _ := (<- JR.call this "save_0" #[])
    pure JV.null


def m_remove_1 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_name : JV := (JR.arg jargs 0)
    let _ := (<- JR.call (<- JR.getField this "hashMap") "remove_1" #[l_name])
    let _ := (<- JR.call (<- JR.call this "getDefaultListModelHelper_0" #[]) "remove_1" #[l_name])
    let _ := (<- JR.call (<- JR.call this "getDefaultListModelHelper_0" #[]) "initDefaultModelList_0" #[])
    let _ := (<- JR.call this "save_0" #[])
    pure JV.null


def m_toXmlNode_1 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_document : JV := (JR.arg jargs 0)
    let mut l_node : JV := (<- JR.call l_document "createElement_1" #[(<- JR.getStatic "GenericProfilesData" "NAME")])
    let mut l_set : JV := (<- JR.call (<- JR.getField this "hashMap") "keySet_0" #[])
    let mut l_nameArray : JV := (<- JR.call l_set "toArray_0" #[])
    let mut l_size : JV := (JR.asI (<- JR.alen l_nameArray))
    if true then
        let mut l_index : JV := (JR.asI (JV.int 0))
        repeat
            if !(JR.truth (<- JR.lt l_index l_size)) then break
            let mut l_genericProfile : JV := (<- JR.call (<- JR.getField this "hashMap") "get_1" #[(<- JR.aget l_nameArray l_index)])
            let _ := (<- JR.call l_node "appendChild_1" #[(<- JR.call l_genericProfile "toXmlNode_1" #[l_document])])
            l_index := (JR.inc l_index)
            pure ()
        pure ()
    return l_node


def m_toXmlDoc_0 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_document : JV := (<- JR.callStatic "DomDocumentHelper" "create_0" #[])
    let mut l_node : JV := (<- JR.call this "toXmlNode_1" #[l_document])
    let _ := (<- JR.call l_document "appendChild_1" #[l_node])
    return l_document


def m_save_0 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_idFile : JV := (<- JR.new "FileOutputStream" #[(<- JR.getField this "fileName")])
    let mut l_idOutData : JV := (<- JR.new "DataOutputStream" #[l_idFile])
    let mut l_documentString : JV := (<- JR.callStatic "XmlDocumentHelper" "toString_1" #[(<- JR.call this "toXmlDoc_0" #[])])
    let _ := (<- JR.call l_idOutData "writeBytes_1" #[l_documentString])
    pure JV.null


def jinit_1 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_fileName : JV := (JR.arg jargs 0)
    let _ <- JR.superInit "Object" this #[]
    let _ <- jfields this
    JR.setField this "fileName" l_fileName
    JR.setField this "profilesDefaultListModelHelper" (<- JR.new "DefaultListModelHelper" #[])
    JR.setField this "hashMap" (<- JR.call (<- JR.callStatic "StdUtil" "getInstance_0" #[]) "createHashMap_0" #[])
    if JR.truth (<- JR.call (<- JR.new "File" #[l_fileName]) "isFile_0" #[]) then
        let mut l_bytes : JV := (<- JR.newArray "B" 1 #[(JV.int 100000)])
        let mut l_idFile : JV := (<- JR.new "FileInputStream" #[l_fileName])
        let mut l_length : JV := (JR.asI (<- JR.call l_idFile "read_1" #[l_bytes]))
        let mut l_data : JV := (<- JR.new "String" #[l_bytes])
        let mut l_endIndex : JV := (JR.asI (<- JR.call l_data "lastIndexOf_1" #[(JV.char 62)]))
        let mut l_document : JV := (<- JR.callStatic "DomDocumentHelper" "create_1" #[(<- JR.call l_data "substring_2" #[(JV.int 0), (<- JR.add l_endIndex (JV.int 1))])])
        let mut l_nodeList : JV := (<- JR.call l_document "getElementsByTagName_1" #[(<- JR.getStatic "GenericProfilesData" "NAME")])
        let _ := (<- JR.call (<- JR.getField this "logUtil") "putF_3" #[(<- JR.concat (JV.str "Number Of Profiles Specified: ") (<- JR.call l_nodeList "getLength_0" #[])), this, (JV.str "Contructor")])
        if JR.truth (<- JR.ne l_nodeList JV.null) then
            let _ := (<- JR.call this "initProfiles_1" #[(<- JR.call l_nodeList "item_1" #[(JV.int 0)])])
            pure ()
        else
            throw (<- JR.new "Exception" #[(<- JR.concat (<- JR.getStatic "GenericProfileActionData" "NAME") (JV.str " Name Node Node Children"))])
        let _ := (<- JR.call (<- JR.getField this "logUtil") "putF_3" #[(<- JR.concat (<- JR.concat (JV.str "Loaded: ") (<- JR.call (<- JR.getField this "hashMap") "size_0" #[])) (JV.str " Configuration Profile Actions")), this, (JV.str "Contructor")])
        pure ()
    else
        let _ := (<- JR.call (<- JR.getField this "logUtil") "putF_3" #[(<- JR.concat (JV.str "No Generic Profile: ") l_fileName), this, (JV.str "Contructor")])
        pure ()
    let _ := (<- JR.call (<- JR.call this "getDefaultListModelHelper_0" #[]) "initDefaultModelList_0" #[])
    pure this

initialize JR.registerClass {
    name := "GenericProfiles",
    javaName := "org.allbinary.input.automation.module.generic.configuration.profile.GenericProfiles",
    super := "Object",
    interfaces := #["DomNodeInterface", "DomDocumentMappingInterface"],
    isInterface := false,
    fields := #[("logUtil", JV.null), ("hashMap", JV.null), ("profilesDefaultListModelHelper", JV.null), ("fileName", JV.null)],
    statics := #[("DEFAULT_PROFILES_PATH", (JV.str "./modules/configs/profiles/")), ("DEFAULT_PROFILE_ACTIONS_PATH", JV.null), ("DEFAULT_FILE", JV.null)],
    methods := #[
        ("initProfiles_1", #["Node"], false, m_initProfiles_1), 
        ("getDefaultListModelHelper_0", #[], false, m_getDefaultListModelHelper_0), 
        ("get_1", #["String"], false, m_get_1), 
        ("add_1", #["String"], false, m_add_1), 
        ("remove_1", #["String"], false, m_remove_1), 
        ("toXmlNode_1", #["Document"], false, m_toXmlNode_1), 
        ("toXmlDoc_0", #[], false, m_toXmlDoc_0), 
        ("save_0", #[], false, m_save_0), 
        ("jinit_1", #["String"], false, jinit_1)],
    fieldInit := jfields,
    clinit := jclinit }

end jclass_GenericProfiles


