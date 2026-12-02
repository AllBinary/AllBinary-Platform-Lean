-- Generated Code Do Not Modify
-- package org.allbinary.business.backup
import AllBinaryJava
set_option linter.unusedVariables false
set_option maxHeartbeats 0
set_option maxRecDepth 20000


namespace jclass_BlisketBackupFactory

def jfields (this : JV) : JM JV := do
    JR.setField this "logUtil" (<- JR.callStatic "LogUtil" "getInstance_0" #[])
    JR.setField this "stringUtil" (<- JR.callStatic "StringUtil" "getInstance_0" #[])
    JR.setField this "commonStrings" (<- JR.callStatic "CommonStrings" "getInstance_0" #[])
    JR.setField this "directory" (<- JR.callStatic "Directory" "getInstance_0" #[])
    pure JV.null

def jclinit : JM JV := do
    JR.setStatic "BlisketBackupFactory" "instance" (<- JR.new "BlisketBackupFactory" #[])
    pure JV.null


def m_getInstance_0 (this : JV) (jargs : Array JV) : JM JV := do
    return (<- JR.getStatic "BlisketBackupFactory" "instance")


def m_getFileBasicArrayList_1 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_pathString : JV := (JR.arg jargs 0)
    let mut l_path : JV := (<- JR.new "AbPath" #[l_pathString, (<- JR.getField (<- JR.getField this "stringUtil") "EMPTY_STRING")])
    let mut l_file : JV := (<- JR.callStatic "AbFile" "createAbFileFromAbPath_1" #[l_path])
    return (<- JR.call (<- JR.getField this "directory") "search_2" #[l_file, (JV.bool true)])


def m_backup_0 (this : JV) (jargs : Array JV) : JM JV := do
    try
        let _ := (<- JR.call (<- JR.getField this "logUtil") "putF_3" #[(<- JR.getField (<- JR.getField this "commonStrings") "START"), this, (JV.str "backup()")])
        let mut l_stringBuffer : JV := (<- JR.new "StringMaker" #[])
        let _ := (<- JR.call l_stringBuffer "append_1" #[(<- JR.callStatic "URLGLOBALS" "getWebappPath_0" #[])])
        let _ := (<- JR.call l_stringBuffer "append_1" #[(<- JR.getField (<- JR.callStatic "PATH_GLOBALS" "getInstance_0" #[]) "BACKUP_PATH")])
        let mut l_backupPath : JV := (<- JR.call l_stringBuffer "toString_0" #[])
        let mut l_path : JV := (<- JR.new "AbPath" #[l_backupPath, (<- JR.getField (<- JR.getField this "stringUtil") "EMPTY_STRING")])
        let mut l_fileBasicArrayList : JV := (<- JR.call this "getFileBasicArrayList_1" #[l_backupPath])
        let _ := (<- JR.call this "backup_2" #[l_fileBasicArrayList, (<- JR.concat (<- JR.call l_path "toFileSystemString_0" #[]) (JV.str "backup.zip"))])
        pure ()
    catch jex0 =>
        if (<- JR.isInstanceOfAny jex0 #["Exception"]) then
            let mut l_e : JV := jex0
            let _ := (<- JR.call (<- JR.getField this "logUtil") "put_4" #[(<- JR.getField (<- JR.getField this "commonStrings") "EXCEPTION"), this, (JV.str "backup()"), l_e])
            pure ()
        else
            throw jex0
    pure JV.null


def m_backupViews_0 (this : JV) (jargs : Array JV) : JM JV := do
    try
        let _ := (<- JR.call (<- JR.getField this "logUtil") "putF_3" #[(<- JR.getField (<- JR.getField this "commonStrings") "START"), this, (JV.str "backupViews()")])
        let mut l_stringBuffer : JV := (<- JR.new "StringMaker" #[])
        let _ := (<- JR.call l_stringBuffer "append_1" #[(<- JR.callStatic "URLGLOBALS" "getWebappPath_0" #[])])
        let _ := (<- JR.call l_stringBuffer "append_1" #[(<- JR.getField (<- JR.callStatic "PATH_GLOBALS" "getInstance_0" #[]) "BACKUP_PATH")])
        let mut l_backupPath : JV := (<- JR.call l_stringBuffer "toString_0" #[])
        let mut l_path : JV := (<- JR.new "AbPath" #[l_backupPath, (<- JR.getField (<- JR.getField this "stringUtil") "EMPTY_STRING")])
        let mut l_fileBasicArrayList : JV := (<- JR.new "BasicArrayListD" #[])
        let mut l_storeFrontsEntity : JV := (<- JR.call (<- JR.callStatic "StoreFrontsEntityFactory" "getInstance_0" #[]) "getStoreFrontsEntityInstance_0" #[])
        let mut l_storeFrontNamesBasicArrayList : JV := (<- JR.call l_storeFrontsEntity "getStoreFrontNames_0" #[])
        let mut l_size : JV := (JR.asI (<- JR.call l_storeFrontNamesBasicArrayList "size_0" #[]))
        let mut l_nextStore : JV := JV.null
        let mut l_viewsPath : JV := JV.null
        if true then
            let mut l_index : JV := (JR.asI (JV.int 0))
            repeat
                if !(JR.truth (<- JR.lt l_index l_size)) then break
                l_nextStore := (<- JR.call l_storeFrontNamesBasicArrayList "get_1" #[l_index])
                let _ := (<- JR.call l_stringBuffer "delete_2" #[(JV.int 0), (<- JR.call l_stringBuffer "length_0" #[])])
                let _ := (<- JR.call l_stringBuffer "append_1" #[(<- JR.callStatic "URLGLOBALS" "getWebappPath_0" #[])])
                let _ := (<- JR.call l_stringBuffer "append_1" #[(<- JR.getField (<- JR.callStatic "PATH_GLOBALS" "getInstance_0" #[]) "VIEWS_PATH")])
                let _ := (<- JR.call l_stringBuffer "append_1" #[l_nextStore])
                l_viewsPath := (<- JR.call l_stringBuffer "toString_0" #[])
                let _ := (<- JR.call l_stringBuffer "delete_2" #[(JV.int 0), (<- JR.call l_stringBuffer "length_0" #[])])
                let _ := (<- JR.call l_stringBuffer "append_1" #[(JV.str "Backup Store Views: ")])
                let _ := (<- JR.call l_stringBuffer "append_1" #[l_nextStore])
                let _ := (<- JR.call l_stringBuffer "append_1" #[(JV.str " from: ")])
                let _ := (<- JR.call l_stringBuffer "append_1" #[l_viewsPath])
                let _ := (<- JR.callStatic "PreLogUtil" "put_3" #[(<- JR.call l_stringBuffer "toString_0" #[]), this, (JV.str "backupViews()")])
                let _ := (<- JR.call l_fileBasicArrayList "addAllList_1" #[(<- JR.call this "getFileBasicArrayList_1" #[l_viewsPath])])
                l_index := (JR.inc l_index)
                pure ()
            pure ()
        let _ := (<- JR.call this "backup_2" #[l_fileBasicArrayList, (<- JR.concat (<- JR.call l_path "toFileSystemString_0" #[]) (JV.str "backupViews.zip"))])
        pure ()
    catch jex1 =>
        if (<- JR.isInstanceOfAny jex1 #["Exception"]) then
            let mut l_e : JV := jex1
            let _ := (<- JR.call (<- JR.getField this "logUtil") "put_4" #[(<- JR.getField (<- JR.getField this "commonStrings") "EXCEPTION"), this, (JV.str "backupViews()"), l_e])
            pure ()
        else
            throw jex1
    pure JV.null


def m_backupResources_0 (this : JV) (jargs : Array JV) : JM JV := do
    try
        let _ := (<- JR.call (<- JR.getField this "logUtil") "putF_3" #[(<- JR.getField (<- JR.getField this "commonStrings") "START"), this, (JV.str "backupResources()")])
        let mut l_stringBuffer : JV := (<- JR.new "StringMaker" #[])
        let _ := (<- JR.call l_stringBuffer "append_1" #[(<- JR.callStatic "URLGLOBALS" "getWebappPath_0" #[])])
        let _ := (<- JR.call l_stringBuffer "append_1" #[(<- JR.getField (<- JR.callStatic "PATH_GLOBALS" "getInstance_0" #[]) "BACKUP_PATH")])
        let mut l_backupPath : JV := (<- JR.call l_stringBuffer "toString_0" #[])
        let mut l_path : JV := (<- JR.new "AbPath" #[l_backupPath, (<- JR.getField (<- JR.getField this "stringUtil") "EMPTY_STRING")])
        let mut l_fileBasicArrayList : JV := (<- JR.new "BasicArrayListD" #[])
        let mut l_storeFrontsEntity : JV := (<- JR.call (<- JR.callStatic "StoreFrontsEntityFactory" "getInstance_0" #[]) "getStoreFrontsEntityInstance_0" #[])
        let mut l_storeFrontNamesBasicArrayList : JV := (<- JR.call l_storeFrontsEntity "getStoreFrontNames_0" #[])
        let mut l_size : JV := (JR.asI (<- JR.call l_storeFrontNamesBasicArrayList "size_0" #[]))
        let mut l_nextStore : JV := JV.null
        let mut l_storeFrontInterface : JV := JV.null
        let mut l_resourcesPath : JV := JV.null
        if true then
            let mut l_index : JV := (JR.asI (JV.int 0))
            repeat
                if !(JR.truth (<- JR.lt l_index l_size)) then break
                l_nextStore := (<- JR.call l_storeFrontNamesBasicArrayList "get_1" #[l_index])
                l_storeFrontInterface := (<- JR.call l_storeFrontsEntity "getStoreFrontInterface_1" #[l_nextStore])
                let _ := (<- JR.call l_stringBuffer "delete_2" #[(JV.int 0), (<- JR.call l_stringBuffer "length_0" #[])])
                let _ := (<- JR.call l_stringBuffer "append_1" #[(<- JR.callStatic "URLGLOBALS" "getWebappPath_0" #[])])
                let _ := (<- JR.call l_stringBuffer "append_1" #[(<- JR.call l_storeFrontInterface "getCurrentHostNamePath_0" #[])])
                let _ := (<- JR.call l_stringBuffer "append_1" #[(<- JR.call l_storeFrontInterface "getCategoryPath_0" #[])])
                l_resourcesPath := (<- JR.call l_stringBuffer "toString_0" #[])
                let _ := (<- JR.call l_stringBuffer "delete_2" #[(JV.int 0), (<- JR.call l_stringBuffer "length_0" #[])])
                let _ := (<- JR.call l_stringBuffer "append_1" #[(JV.str "Backup Store Resrouces: ")])
                let _ := (<- JR.call l_stringBuffer "append_1" #[l_nextStore])
                let _ := (<- JR.call l_stringBuffer "append_1" #[(JV.str " from: ")])
                let _ := (<- JR.call l_stringBuffer "append_1" #[l_resourcesPath])
                let _ := (<- JR.callStatic "PreLogUtil" "put_3" #[(<- JR.call l_stringBuffer "toString_0" #[]), this, (JV.str "backupResources()")])
                let _ := (<- JR.call l_fileBasicArrayList "addAllList_1" #[(<- JR.call this "getFileBasicArrayList_1" #[l_resourcesPath])])
                l_index := (JR.inc l_index)
                pure ()
            pure ()
        let _ := (<- JR.call this "backup_2" #[l_fileBasicArrayList, (<- JR.concat (<- JR.call l_path "toFileSystemString_0" #[]) (JV.str "backupResources.zip"))])
        pure ()
    catch jex2 =>
        if (<- JR.isInstanceOfAny jex2 #["Exception"]) then
            let mut l_e : JV := jex2
            let _ := (<- JR.call (<- JR.getField this "logUtil") "put_4" #[(<- JR.getField (<- JR.getField this "commonStrings") "EXCEPTION"), this, (JV.str "backupResources()"), l_e])
            pure ()
        else
            throw jex2
    pure JV.null


def m_backupJsps_0 (this : JV) (jargs : Array JV) : JM JV := do
    try
        let _ := (<- JR.call (<- JR.getField this "logUtil") "putF_3" #[(<- JR.getField (<- JR.getField this "commonStrings") "START"), this, (JV.str "backupJsps()")])
        let mut l_stringBuffer : JV := (<- JR.new "StringMaker" #[])
        let _ := (<- JR.call l_stringBuffer "append_1" #[(<- JR.callStatic "URLGLOBALS" "getWebappPath_0" #[])])
        let _ := (<- JR.call l_stringBuffer "append_1" #[(<- JR.getField (<- JR.callStatic "PATH_GLOBALS" "getInstance_0" #[]) "BACKUP_PATH")])
        let mut l_backupPath : JV := (<- JR.call l_stringBuffer "toString_0" #[])
        let mut l_path : JV := (<- JR.new "AbPath" #[l_backupPath, (<- JR.getField (<- JR.getField this "stringUtil") "EMPTY_STRING")])
        let mut l_fileBasicArrayList : JV := (<- JR.new "BasicArrayListD" #[])
        let mut l_storeFrontsEntity : JV := (<- JR.call (<- JR.callStatic "StoreFrontsEntityFactory" "getInstance_0" #[]) "getStoreFrontsEntityInstance_0" #[])
        let mut l_storeFrontNamesBasicArrayList : JV := (<- JR.call l_storeFrontsEntity "getStoreFrontNames_0" #[])
        let mut l_size : JV := (JR.asI (<- JR.call l_storeFrontNamesBasicArrayList "size_0" #[]))
        let mut l_nextStore : JV := JV.null
        if true then
            let mut l_index : JV := (JR.asI (JV.int 0))
            repeat
                if !(JR.truth (<- JR.lt l_index l_size)) then break
                l_nextStore := (<- JR.call l_storeFrontNamesBasicArrayList "get_1" #[l_index])
                let _ := (<- JR.callStatic "PreLogUtil" "put_3" #[(<- JR.concat (JV.str "Backup Store Jsps: ") l_nextStore), this, (JV.str "backupJsps()")])
                let _ := (<- JR.call l_stringBuffer "delete_2" #[(JV.int 0), (<- JR.call l_stringBuffer "length_0" #[])])
                let _ := (<- JR.call l_stringBuffer "append_1" #[(<- JR.callStatic "URLGLOBALS" "getWebappPath_0" #[])])
                let _ := (<- JR.call l_stringBuffer "append_1" #[l_nextStore])
                let _ := (<- JR.call l_fileBasicArrayList "addAllList_1" #[(<- JR.call this "getFileBasicArrayList_1" #[(<- JR.call l_stringBuffer "toString_0" #[])])])
                l_index := (JR.inc l_index)
                pure ()
            pure ()
        let _ := (<- JR.call this "backup_2" #[l_fileBasicArrayList, (<- JR.concat (<- JR.call l_path "toFileSystemString_0" #[]) (JV.str "backupJsps.zip"))])
        pure ()
    catch jex3 =>
        if (<- JR.isInstanceOfAny jex3 #["Exception"]) then
            let mut l_e : JV := jex3
            let _ := (<- JR.call (<- JR.getField this "logUtil") "put_4" #[(<- JR.getField (<- JR.getField this "commonStrings") "EXCEPTION"), this, (JV.str "backupJsps()"), l_e])
            pure ()
        else
            throw jex3
    pure JV.null


def m_backup_2 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_fileBasicArrayList : JV := (JR.arg jargs 0)
    let mut l_zipFile : JV := (JR.arg jargs 1)
    try
        let mut l_stringBuffer : JV := (<- JR.new "StringMaker" #[])
        let _ := (<- JR.call l_stringBuffer "delete_2" #[(JV.int 0), (<- JR.call l_stringBuffer "length_0" #[])])
        let _ := (<- JR.call l_stringBuffer "append_1" #[(JV.str "ZipFile: ")])
        let _ := (<- JR.call l_stringBuffer "append_1" #[l_zipFile])
        let _ := (<- JR.call l_stringBuffer "append_1" #[(JV.str " BasicArrayList: ")])
        let _ := (<- JR.call l_stringBuffer "appendint_1" #[(<- JR.call l_fileBasicArrayList "size_0" #[])])
        let _ := (<- JR.callStatic "PreLogUtil" "put_3" #[(<- JR.concat (JV.str "Creating Backup Zip File: ") (<- JR.call l_stringBuffer "toString_0" #[])), this, (JV.str "backup()")])
        let _ := (<- JR.call (<- JR.callStatic "ZipFileUtil" "getInstance_0" #[]) "create_2" #[l_zipFile, l_fileBasicArrayList])
        let _ := (<- JR.call (<- JR.getField this "logUtil") "putF_3" #[(JV.str "Created Backup Zip File"), this, (JV.str "backup()")])
        pure ()
    catch jex4 =>
        if (<- JR.isInstanceOfAny jex4 #["Exception"]) then
            let mut l_e : JV := jex4
            let _ := (<- JR.call (<- JR.getField this "logUtil") "put_4" #[(<- JR.getField (<- JR.getField this "commonStrings") "EXCEPTION"), this, (JV.str "backup()"), l_e])
            pure ()
        else
            throw jex4
    pure JV.null


def jinit_0 (this : JV) (jargs : Array JV) : JM JV := do
    let _ <- JR.superInit "Object" this #[]
    let _ <- jfields this
    pure this

initialize JR.registerClass {
    name := "BlisketBackupFactory",
    javaName := "org.allbinary.business.backup.BlisketBackupFactory",
    super := "Object",
    interfaces := #[],
    isInterface := false,
    fields := #[("logUtil", JV.null), ("stringUtil", JV.null), ("commonStrings", JV.null), ("directory", JV.null)],
    statics := #[("instance", JV.null)],
    methods := #[
        ("getInstance_0", #[], true, m_getInstance_0), 
        ("getFileBasicArrayList_1", #["String"], false, m_getFileBasicArrayList_1), 
        ("backup_0", #[], false, m_backup_0), 
        ("backupViews_0", #[], false, m_backupViews_0), 
        ("backupResources_0", #[], false, m_backupResources_0), 
        ("backupJsps_0", #[], false, m_backupJsps_0), 
        ("backup_2", #["BasicArrayList", "String"], false, m_backup_2), 
        ("jinit_0", #[], false, jinit_0)],
    fieldInit := jfields,
    clinit := jclinit }

end jclass_BlisketBackupFactory


