-- Generated Code Do Not Modify
-- package views.admin.inventory.download
import AllBinaryJava
set_option linter.unusedVariables false
set_option maxHeartbeats 0
set_option maxRecDepth 20000


namespace jclass_DownloadableInventoryItemView

def jfields (this : JV) : JM JV := do
    JR.setField this "logUtil_DownloadableInventoryItemView" (<- JR.callStatic "LogUtil" "getInstance_0" #[])
    JR.setField this "basicItemData" (<- JR.callStatic "BasicItemData" "getInstance_0" #[])
    pure JV.null

def jclinit : JM JV := do
    pure JV.null


def m_getTypeId_0 (this : JV) (jargs : Array JV) : JM JV := do
    return (JR.asI (<- JR.getStatic "DownloadableInventoryItemView" "TYPE_ID"))


def m_getFormData_0 (this : JV) (jargs : Array JV) : JM JV := do
    let _ := (<- JR.call this "setRequestHashMap_1" #[(<- JR.call (<- JR.new "MultipartRequestParams" #[(<- JR.getField this "request")]) "toHashMap_0" #[])])
    JR.setField this "id" (<- JR.call (<- JR.call this "getRequestHashMap_0" #[]) "get_1" #[(<- JR.getField (<- JR.getField this "basicItemData") "ID")])
    pure JV.null


def m_addDomNodeInterfaces_0 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_vector : JV := (<- JR.new "BasicArrayListD" #[])
    if JR.truth (<- JR.ne (<- JR.getField this "downloadableItem") JV.null) then
        let _ := (<- JR.call l_vector "add_1" #[(<- JR.new "DownloadableItemView" #[(<- JR.getField this "downloadableItem")])])
        pure ()
    let _ := (<- JR.callInherited this "DownloadableInventoryItemView" "addDomNodeInterface_1" #[(<- JR.new "BasicItemView" #[(<- JR.getField this "itemInterface"), l_vector])])
    pure JV.null


def m_view_0 (this : JV) (jargs : Array JV) : JM JV := do
    try
        let _ := (<- JR.call this "addDomNodeInterfaces_0" #[])
        return (<- JR.callSuper "HttpStoreComponentView" this "view_0" #[])
    catch jex0 =>
        if (<- JR.isInstanceOfAny jex0 #["Exception"]) then
            let mut l_e : JV := jex0
            if JR.truth (<- JR.call (<- JR.getStatic "LogConfigTypes" "LOGGING") "contains_1" #[(<- JR.getField (<- JR.callStatic "LogConfigTypeFactory" "getInstance_0" #[]) "VIEWERROR")]) then
                let _ := (<- JR.call (<- JR.getField this "logUtil_DownloadableInventoryItemView") "put_4" #[(<- JR.getField (<- JR.getInherited this "DownloadableInventoryItemView" "commonStrings") "EXCEPTION"), this, (JV.str "view()"), l_e])
                pure ()
            throw l_e
        else
            throw jex0
    pure JV.null


def m_processFile_1 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_fileItem : JV := (JR.arg jargs 0)
    let mut l_fileName : JV := (<- JR.call l_fileItem "getName_0" #[])
    let mut l_fullPath : JV := (<- JR.call this "getItemFilePath_0" #[])
    let mut l_itemResourceFile : JV := (<- JR.callStatic "AbFile" "createAbFile_1" #[l_fullPath])
    let _ := (<- JR.call l_itemResourceFile "mkdir_0" #[])
    let mut l_stringBuffer : JV := (<- JR.new "StringMaker" #[])
    let _ := (<- JR.call l_stringBuffer "append_1" #[l_fullPath])
    let _ := (<- JR.call l_stringBuffer "append_1" #[l_fileName])
    let _ := (<- JR.call (<- JR.getField this "logUtil_DownloadableInventoryItemView") "putF_3" #[(<- JR.concat (JV.str "FileName: ") l_fileName), this, (JV.str "processFile()")])
    let mut l_file : JV := (<- JR.callStatic "AbFile" "createAbFile_1" #[(<- JR.call l_stringBuffer "toString_0" #[])])
    let _ := (<- JR.call (<- JR.getField this "logUtil_DownloadableInventoryItemView") "putF_3" #[(<- JR.call l_file "getPath_0" #[]), this, (JV.str "processFiles()")])
    let _ := (<- JR.call l_file "createNewFile_0" #[])
    let mut l_byteArray : JV := (<- JR.call l_fileItem "get_0" #[])
    let _ := (<- JR.call (<- JR.callStatic "FileUtil" "getInstance_0" #[]) "write_2" #[(<- JR.new "ByteArrayInputStream" #[l_byteArray]), l_file])
    pure JV.null


def m_unzip_1 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_fileItem : JV := (JR.arg jargs 0)
    let mut l_fileName : JV := (<- JR.call l_fileItem "getName_0" #[])
    let mut l_fullPath : JV := (<- JR.call this "getItemFilePath_0" #[])
    let mut l_stringBuffer : JV := (<- JR.new "StringMaker" #[])
    let _ := (<- JR.call l_stringBuffer "append_1" #[l_fullPath])
    let _ := (<- JR.call l_stringBuffer "append_1" #[l_fileName])
    let _ := (<- JR.call (<- JR.getField this "logUtil_DownloadableInventoryItemView") "putF_3" #[(<- JR.concat (JV.str "FileName: ") l_fileName), this, (JV.str "unzip()")])
    let mut l_file : JV := (<- JR.callStatic "AbFile" "createAbFile_1" #[(<- JR.call l_stringBuffer "toString_0" #[])])
    let _ := (<- JR.call (<- JR.getField this "logUtil_DownloadableInventoryItemView") "putF_3" #[(<- JR.call l_file "getPath_0" #[]), this, (JV.str "unzip()")])
    let _ := (<- JR.call (<- JR.callStatic "ZipFileUtil" "getInstance_0" #[]) "unzip_3" #[l_fullPath, l_file, l_fileName])
    pure JV.null


def m_getItemFilePath_0 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_storeFrontInterface : JV := (<- JR.callStatic "StoreFrontFactory" "getInstance_1" #[(<- JR.call (<- JR.callInherited this "DownloadableInventoryItemView" "getWeblisketSession_0" #[]) "getStoreName_0" #[])])
    let mut l_filePathData : JV := (<- JR.callStatic "FilePathData" "getInstance_0" #[])
    let mut l_stringBuffer : JV := (<- JR.new "StringMaker" #[])
    let _ := (<- JR.call l_stringBuffer "append_1" #[(<- JR.callStatic "URLGLOBALS" "getWebappPath_0" #[])])
    let _ := (<- JR.call l_stringBuffer "append_1" #[(<- JR.call l_storeFrontInterface "getCurrentHostNamePath_0" #[])])
    let _ := (<- JR.call l_stringBuffer "append_1" #[(<- JR.call (<- JR.getField this "itemInterface") "getCategory_0" #[])])
    let _ := (<- JR.call l_stringBuffer "appendchar_1" #[(<- JR.getField l_filePathData "SEPARATORCHAR")])
    let _ := (<- JR.call l_stringBuffer "append_1" #[(<- JR.call (<- JR.getField this "itemInterface") "getId_0" #[])])
    let _ := (<- JR.call l_stringBuffer "appendchar_1" #[(<- JR.getField l_filePathData "SEPARATORCHAR")])
    let _ := (<- JR.call l_stringBuffer "append_1" #[(<- JR.call (<- JR.getField this "downloadableItem") "getId_0" #[])])
    let _ := (<- JR.call l_stringBuffer "appendchar_1" #[(<- JR.getField l_filePathData "SEPARATORCHAR")])
    return (<- JR.call l_stringBuffer "toString_0" #[])


def m_setRequestHashMap_1 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_requestHashMap : JV := (JR.arg jargs 0)
    JR.setField this "requestHashMap" l_requestHashMap
    pure JV.null


def m_getRequestHashMap_0 (this : JV) (jargs : Array JV) : JM JV := do
    return (<- JR.getField this "requestHashMap")


def m_getDownloadableItem_0 (this : JV) (jargs : Array JV) : JM JV := do
    return (<- JR.getField this "downloadableItem")


def jinit_1 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_transformInfoInterface : JV := (JR.arg jargs 0)
    let _ <- JR.superInit "HttpStoreComponentView" this #[l_transformInfoInterface]
    let _ <- jfields this
    JR.setField this "request" (<- JR.call (<- JR.callInherited this "DownloadableInventoryItemView" "getPageContext_0" #[]) "getRequest_0" #[])
    let _ := (<- JR.call this "getFormData_0" #[])
    pure this


def jinit_2 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_transformInfoInterface : JV := (JR.arg jargs 0)
    let mut l_empty : JV := (JR.arg jargs 1)
    let _ <- JR.superInit "HttpStoreComponentView" this #[l_transformInfoInterface]
    let _ <- jfields this
    JR.setField this "request" (<- JR.call (<- JR.callInherited this "DownloadableInventoryItemView" "getPageContext_0" #[]) "getRequest_0" #[])
    pure this

initialize JR.registerClass {
    name := "DownloadableInventoryItemView",
    javaName := "views.admin.inventory.download.DownloadableInventoryItemView",
    super := "HttpStoreComponentView",
    interfaces := #["RequestMapInterface"],
    isInterface := false,
    fields := #[("logUtil_DownloadableInventoryItemView", JV.null), ("basicItemData", JV.null), ("request", JV.null), ("id", JV.null), ("itemInterface", JV.null), ("downloadableItem", JV.null), ("requestHashMap", JV.null)],
    statics := #[("TYPE_ID", (JR.asI (JV.int 11)))],
    methods := #[
        ("getTypeId_0", #[], false, m_getTypeId_0), 
        ("getFormData_0", #[], false, m_getFormData_0), 
        ("addDomNodeInterfaces_0", #[], false, m_addDomNodeInterfaces_0), 
        ("view_0", #[], false, m_view_0), 
        ("processFile_1", #["FileItem"], false, m_processFile_1), 
        ("unzip_1", #["FileItem"], false, m_unzip_1), 
        ("getItemFilePath_0", #[], false, m_getItemFilePath_0), 
        ("setRequestHashMap_1", #["HashMap"], false, m_setRequestHashMap_1), 
        ("getRequestHashMap_0", #[], false, m_getRequestHashMap_0), 
        ("getDownloadableItem_0", #[], false, m_getDownloadableItem_0), 
        ("jinit_1", #["TransformInfoInterface"], false, jinit_1), 
        ("jinit_2", #["TransformInfoInterface", "String"], false, jinit_2)],
    fieldInit := jfields,
    clinit := jclinit }

end jclass_DownloadableInventoryItemView


