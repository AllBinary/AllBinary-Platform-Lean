-- Generated Code Do Not Modify
-- package org.allbinary.data.tree.category
import AllBinaryJava
set_option linter.unusedVariables false
set_option maxHeartbeats 0
set_option maxRecDepth 20000


namespace jclass_CategoryLoader

def jfields (this : JV) : JM JV := do
    JR.setField this "logUtil_CategoryLoader" (<- JR.callStatic "LogUtil" "getInstance_0" #[])
    pure JV.null

def jclinit : JM JV := do
    pure JV.null


def m_getDoc_1 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_categoryInterface : JV := (JR.arg jargs 0)
    try
        if JR.truth (<- JR.ne (<- JR.call (<- JR.call l_categoryInterface "getProperties_0" #[]) "getPath_1" #[(<- JR.call l_categoryInterface "getHierarchy_0" #[])]) JV.null) then
            if JR.truth (<- JR.eq (<- JR.call (<- JR.call l_categoryInterface "getHierarchy_0" #[]) "getLevel_0" #[]) (JV.int 1)) then
                let mut l_rootAbFile : JV := (<- JR.callStatic "AbFile" "createAbFileFromAbPath_1" #[(<- JR.call l_categoryInterface "getRootFilePath_0" #[])])
                if JR.truth (JR.not (<- JR.call l_rootAbFile "isDirectory_0" #[])) then
                    let _ := (<- JR.call l_rootAbFile "mkdirs_0" #[])
                    if JR.truth (JR.not (<- JR.call l_rootAbFile "isDirectory_0" #[])) then
                        throw (<- JR.new "Exception" #[(JV.str "Could Not Create Directory")])
                    let _ := (<- JR.callInherited this "CategoryLoader" "save_1" #[l_categoryInterface])
                    pure ()
                pure ()
            let mut l_fileAbPath : JV := (<- JR.call l_categoryInterface "getFilePath_0" #[])
            let mut l_cryptFileReader : JV := (<- JR.new "CryptFileReader" #[(<- JR.getField (<- JR.callStatic "CategoryData" "getInstance_0" #[]) "UNCRYPTED_EXTENSION"), (<- JR.getField (<- JR.callStatic "CategoryData" "getInstance_0" #[]) "ENCRYPTED_EXTENSION")])
            let mut l_document : JV := (<- JR.callStatic "DomDocumentHelper" "create_1" #[(<- JR.call l_cryptFileReader "get_1" #[l_fileAbPath])])
            return l_document
        else
            throw (<- JR.new "Exception" #[(JV.str "Null Category")])
        pure ()
    catch jex0 =>
        if (<- JR.isInstanceOfAny jex0 #["Exception"]) then
            let mut l_e : JV := jex0
            if JR.truth (<- JR.call (<- JR.getStatic "LogConfigTypes" "LOGGING") "contains_1" #[(<- JR.getField (<- JR.callStatic "LogConfigTypeFactory" "getInstance_0" #[]) "SQLLOGGING")]) then
                try
                    let _ := (<- JR.call l_categoryInterface "log_0" #[])
                    pure ()
                catch jex1 =>
                    if (<- JR.isInstanceOfAny jex1 #["Exception"]) then
                        let mut l_e2 : JV := jex1
                        let _ := (<- JR.call (<- JR.getField this "logUtil_CategoryLoader") "put_4" #[(JV.str "Could Not Log Category"), this, (JV.str "getDoc"), l_e])
                        pure ()
                    else
                        throw jex1
                let _ := (<- JR.call (<- JR.getField this "logUtil_CategoryLoader") "put_4" #[(<- JR.getField (<- JR.getInherited this "CategoryLoader" "commonStrings") "FAILURE"), this, (JV.str "getDoc"), l_e])
                pure ()
            return JV.null
        else
            throw jex0
    pure JV.null


def m_get_1_CategoryInterface (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_categoryInterface : JV := (JR.arg jargs 0)
    try
        let mut l_document : JV := (<- JR.call this "getDoc_1" #[l_categoryInterface])
        let mut l_categoryNode : JV := (<- JR.callStatic "DomSearchHelper" "getNode_2" #[(<- JR.getField (<- JR.callStatic "CategoryData" "getInstance_0" #[]) "NAME"), (<- JR.call l_document "getChildNodes_0" #[])])
        return (<- JR.call this "addProperties_2" #[l_categoryInterface, (<- JR.call l_categoryNode "getChildNodes_0" #[])])
    catch jex2 =>
        if (<- JR.isInstanceOfAny jex2 #["Exception"]) then
            let mut l_e : JV := jex2
            if JR.truth (<- JR.call (<- JR.getStatic "LogConfigTypes" "LOGGING") "contains_1" #[(<- JR.getField (<- JR.callStatic "LogConfigTypeFactory" "getInstance_0" #[]) "SQLLOGGING")]) then
                let _ := (<- JR.call (<- JR.getField this "logUtil_CategoryLoader") "put_4" #[(<- JR.getField (<- JR.getInherited this "CategoryLoader" "commonStrings") "FAILURE"), this, (<- JR.getField (<- JR.getInherited this "CategoryLoader" "commonStrings") "GET"), l_e])
                pure ()
            return JV.null
        else
            throw jex2
    pure JV.null


def m_get_1_Document (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_document : JV := (JR.arg jargs 0)
    try
        let mut l_categoryNode : JV := (<- JR.callStatic "DomSearchHelper" "getNode_2" #[(<- JR.getField (<- JR.callStatic "CategoryData" "getInstance_0" #[]) "NAME"), (<- JR.call l_document "getChildNodes_0" #[])])
        let mut l_loadedCategoryInterface : JV := (<- JR.call (<- JR.getInherited this "CategoryLoader" "categoryFactoryInterface") "getRootInstanceFromNode_1" #[l_categoryNode])
        return (<- JR.call this "addProperties_2" #[l_loadedCategoryInterface, (<- JR.call l_categoryNode "getChildNodes_0" #[])])
    catch jex3 =>
        if (<- JR.isInstanceOfAny jex3 #["Exception"]) then
            let mut l_e : JV := jex3
            if JR.truth (<- JR.call (<- JR.getStatic "LogConfigTypes" "LOGGING") "contains_1" #[(<- JR.getField (<- JR.callStatic "LogConfigTypeFactory" "getInstance_0" #[]) "SQLLOGGING")]) then
                let _ := (<- JR.call (<- JR.getField this "logUtil_CategoryLoader") "put_4" #[(<- JR.getField (<- JR.getInherited this "CategoryLoader" "commonStrings") "FAILURE"), this, (<- JR.getField (<- JR.getInherited this "CategoryLoader" "commonStrings") "GET"), l_e])
                pure ()
            return JV.null
        else
            throw jex3
    pure JV.null


def m_getAll_1_CategoryInterface (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_categoryInterface : JV := (JR.arg jargs 0)
    try
        let mut l_document : JV := (<- JR.call this "getDoc_1" #[l_categoryInterface])
        return (<- JR.call this "getAll_1" #[l_document])
    catch jex4 =>
        if (<- JR.isInstanceOfAny jex4 #["Exception"]) then
            let mut l_e : JV := jex4
            if JR.truth (<- JR.call (<- JR.getStatic "LogConfigTypes" "LOGGING") "contains_1" #[(<- JR.getField (<- JR.callStatic "LogConfigTypeFactory" "getInstance_0" #[]) "SQLLOGGING")]) then
                let _ := (<- JR.call (<- JR.getField this "logUtil_CategoryLoader") "put_4" #[(<- JR.getField (<- JR.getInherited this "CategoryLoader" "commonStrings") "FAILURE"), this, (<- JR.getField (<- JR.getInherited this "CategoryLoader" "commonStrings") "GET"), l_e])
                pure ()
            return JV.null
        else
            throw jex4
    pure JV.null


def m_getAll_1_Document (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_document : JV := (JR.arg jargs 0)
    try
        let mut l_categoryNode : JV := (<- JR.callStatic "DomSearchHelper" "getNode_2" #[(<- JR.getField (<- JR.callStatic "CategoryData" "getInstance_0" #[]) "NAME"), (<- JR.call l_document "getChildNodes_0" #[])])
        let mut l_loadedCategoryInterface : JV := (<- JR.call (<- JR.getInherited this "CategoryLoader" "categoryFactoryInterface") "getRootInstanceFromNode_1" #[l_categoryNode])
        return (<- JR.call this "addProperties_2" #[l_loadedCategoryInterface, (<- JR.call l_categoryNode "getChildNodes_0" #[])])
    catch jex5 =>
        if (<- JR.isInstanceOfAny jex5 #["Exception"]) then
            let mut l_e : JV := jex5
            if JR.truth (<- JR.call (<- JR.getStatic "LogConfigTypes" "LOGGING") "contains_1" #[(<- JR.getField (<- JR.callStatic "LogConfigTypeFactory" "getInstance_0" #[]) "SQLLOGGING")]) then
                let _ := (<- JR.call (<- JR.getField this "logUtil_CategoryLoader") "put_4" #[(<- JR.getField (<- JR.getInherited this "CategoryLoader" "commonStrings") "FAILURE"), this, (<- JR.getField (<- JR.getInherited this "CategoryLoader" "commonStrings") "GET"), l_e])
                pure ()
            return JV.null
        else
            throw jex5
    pure JV.null


def m_getAll_2 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_parentCategoryInterface : JV := (JR.arg jargs 0)
    let mut l_categoryNodeList : JV := (JR.arg jargs 1)
    try
        if JR.truth (<- JR.ne l_categoryNodeList JV.null) then
            if true then
                let mut l_index : JV := (JR.asI (JV.int 0))
                repeat
                    if !(JR.truth (<- JR.lt l_index (<- JR.call l_categoryNodeList "getLength_0" #[]))) then break
                    let mut l_categoryNode : JV := (<- JR.call l_categoryNodeList "item_1" #[l_index])
                    if JR.truth (<- JR.cand (<- JR.ne l_categoryNode JV.null) (do pure (<- JR.eq (<- JR.call (<- JR.call l_categoryNode "getNodeName_0" #[]) "compareTo_1" #[(<- JR.getField (<- JR.callStatic "CategoryData" "getInstance_0" #[]) "NAME")]) (JV.int 0)))) then
                        let mut l_categoryInterface : JV := (<- JR.call (<- JR.getInherited this "CategoryLoader" "categoryFactoryInterface") "getInstance_3" #[(<- JR.call (<- JR.call l_parentCategoryInterface "getHierarchy_0" #[]) "getRoot_0" #[]), l_parentCategoryInterface, l_categoryNode])
                        let _ := (<- JR.call l_parentCategoryInterface "addChild_1" #[l_categoryInterface])
                        pure ()
                    l_index := (JR.inc l_index)
                    pure ()
                pure ()
            pure ()
        return l_parentCategoryInterface
    catch jex6 =>
        if (<- JR.isInstanceOfAny jex6 #["Exception"]) then
            let mut l_e : JV := jex6
            if JR.truth (<- JR.call (<- JR.getStatic "LogConfigTypes" "LOGGING") "contains_1" #[(<- JR.getField (<- JR.callStatic "LogConfigTypeFactory" "getInstance_0" #[]) "SQLLOGGING")]) then
                let _ := (<- JR.call (<- JR.getField this "logUtil_CategoryLoader") "put_4" #[(<- JR.getField (<- JR.getInherited this "CategoryLoader" "commonStrings") "FAILURE"), this, (<- JR.getField (<- JR.getInherited this "CategoryLoader" "commonStrings") "GET"), l_e])
                pure ()
            return JV.null
        else
            throw jex6
    pure JV.null


def m_addProperties_2 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_loadedCategoryInterface : JV := (JR.arg jargs 0)
    let mut l_categoryNodeList : JV := (JR.arg jargs 1)
    try
        if JR.truth (<- JR.ne l_categoryNodeList JV.null) then
            if true then
                let mut l_index : JV := (JR.asI (JV.int 0))
                repeat
                    if !(JR.truth (<- JR.lt l_index (<- JR.call l_categoryNodeList "getLength_0" #[]))) then break
                    let mut l_categoryNode : JV := (<- JR.call l_categoryNodeList "item_1" #[l_index])
                    if JR.truth (<- JR.cand (<- JR.ne l_categoryNode JV.null) (do pure (<- JR.eq (<- JR.call (<- JR.call l_categoryNode "getNodeName_0" #[]) "compareTo_1" #[(<- JR.getField (<- JR.callStatic "CategoryData" "getInstance_0" #[]) "NAME")]) (JV.int 0)))) then
                        let mut l_categoryPropertiesInterface : JV := (<- JR.new "CategoryProperties" #[l_categoryNode])
                        let _ := (<- JR.call l_loadedCategoryInterface "addChildProperty_1" #[l_categoryPropertiesInterface])
                        pure ()
                    l_index := (JR.inc l_index)
                    pure ()
                pure ()
            pure ()
        return l_loadedCategoryInterface
    catch jex7 =>
        if (<- JR.isInstanceOfAny jex7 #["Exception"]) then
            let mut l_e : JV := jex7
            if JR.truth (<- JR.call (<- JR.getStatic "LogConfigTypes" "LOGGING") "contains_1" #[(<- JR.getField (<- JR.callStatic "LogConfigTypeFactory" "getInstance_0" #[]) "SQLLOGGING")]) then
                let _ := (<- JR.call (<- JR.getField this "logUtil_CategoryLoader") "put_4" #[(<- JR.getField (<- JR.getInherited this "CategoryLoader" "commonStrings") "FAILURE"), this, (<- JR.getField (<- JR.getInherited this "CategoryLoader" "commonStrings") "GET"), l_e])
                pure ()
            return JV.null
        else
            throw jex7
    pure JV.null


def jinit_1 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_categoryFactoryInterface : JV := (JR.arg jargs 0)
    let _ <- JR.superInit "CategoryModifierTree" this #[l_categoryFactoryInterface]
    let _ <- jfields this
    if JR.truth (<- JR.call (<- JR.getStatic "LogConfigTypes" "LOGGING") "contains_1" #[(<- JR.getField (<- JR.callStatic "LogConfigTypeFactory" "getInstance_0" #[]) "CATEGORY")]) then
        let _ := (<- JR.call (<- JR.getField this "logUtil_CategoryLoader") "putF_3" #[(<- JR.getField (<- JR.getInherited this "CategoryLoader" "commonStrings") "START"), this, (JV.str "CategoryLoader(CategoryFactoryInterface categoryFactoryInterface)")])
        pure ()
    pure this

initialize JR.registerClass {
    name := "CategoryLoader",
    javaName := "org.allbinary.data.tree.category.CategoryLoader",
    super := "CategoryModifierTree",
    interfaces := #["CategoryLoaderInterface"],
    isInterface := false,
    fields := #[("logUtil_CategoryLoader", JV.null)],
    statics := #[],
    methods := #[
        ("getDoc_1", #["CategoryInterface"], false, m_getDoc_1), 
        ("get_1", #["CategoryInterface"], false, m_get_1_CategoryInterface), 
        ("get_1", #["Document"], false, m_get_1_Document), 
        ("getAll_1", #["CategoryInterface"], false, m_getAll_1_CategoryInterface), 
        ("getAll_1", #["Document"], false, m_getAll_1_Document), 
        ("getAll_2", #["CategoryInterface", "NodeList"], false, m_getAll_2), 
        ("addProperties_2", #["CategoryInterface", "NodeList"], false, m_addProperties_2), 
        ("jinit_1", #["CategoryFactoryInterface"], false, jinit_1)],
    fieldInit := jfields,
    clinit := jclinit }

end jclass_CategoryLoader


