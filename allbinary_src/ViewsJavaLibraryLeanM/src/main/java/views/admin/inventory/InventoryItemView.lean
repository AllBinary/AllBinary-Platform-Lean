-- Generated Code Do Not Modify
-- package views.admin.inventory
import AllBinaryJava
set_option linter.unusedVariables false
set_option maxHeartbeats 0
set_option maxRecDepth 20000


namespace jclass_InventoryItemView

def jfields (this : JV) : JM JV := do
    JR.setField this "logUtil_InventoryItemView" (<- JR.callStatic "LogUtil" "getInstance_0" #[])
    JR.setField this "basicItemData" (<- JR.callStatic "BasicItemData" "getInstance_0" #[])
    pure JV.null

def jclinit : JM JV := do
    pure JV.null


def m_getTypeId_0 (this : JV) (jargs : Array JV) : JM JV := do
    return (JR.asI (<- JR.getStatic "InventoryItemView" "TYPE_ID"))


def m_getFormData_0 (this : JV) (jargs : Array JV) : JM JV := do
    let _ := (<- JR.call this "setRequestHashMap_1" #[(<- JR.call (<- JR.new "MultipartRequestParams" #[(<- JR.getField this "request")]) "toHashMap_0" #[])])
    let mut l_imageFileItemObject : JV := (<- JR.call (<- JR.call this "getRequestHashMap_0" #[]) "get_1" #[(<- JR.getField (<- JR.getField this "basicItemData") "IMAGE")])
    if JR.truth (<- JR.call (<- JR.callStatic "HttpFileUploadUtil" "getInstance_0" #[]) "isValid_1" #[l_imageFileItemObject]) then
        let mut l_fileItem : JV := l_imageFileItemObject
        if JR.truth (<- JR.cand (<- JR.ne l_fileItem JV.null) (do pure (<- JR.gt (<- JR.call l_fileItem "getSize_0" #[]) (JV.int 1)))) then
            JR.setField this "imageFileName" (<- JR.call (<- JR.callStatic "HttpRequestUtil" "getInstance_0" #[]) "generateFileName_1" #[(<- JR.call l_fileItem "getName_0" #[])])
            let mut l_pathData : JV := (<- JR.callStatic "AbPathData" "getInstance_0" #[])
            let mut l_pathUtil : JV := (<- JR.callStatic "PathUtil" "getInstance_0" #[])
            JR.setField this "mediaData" (<- JR.callStatic "MediaData" "get_1" #[(<- JR.call l_pathData "getExtension_1" #[(<- JR.getField this "imageFileName")])])
            JR.setField this "imageFileName" (<- JR.call l_pathUtil "getWithoutExtension_1" #[(<- JR.getField this "imageFileName")])
            if JR.truth (<- JR.call (<- JR.getStatic "LogConfigTypes" "LOGGING") "contains_1" #[(<- JR.getField (<- JR.callStatic "LogConfigTypeFactory" "getInstance_0" #[]) "VIEWERROR")]) then
                let mut l_stringBuffer : JV := (<- JR.new "StringMaker" #[])
                let _ := (<- JR.call l_stringBuffer "append_1" #[(JV.str "Uploaded File Data: ")])
                let _ := (<- JR.call l_stringBuffer "append_1" #[(<- JR.getField this "imageFileName")])
                let _ := (<- JR.call l_stringBuffer "append_1" #[(JV.str " Extension: ")])
                let _ := (<- JR.call l_stringBuffer "append_1" #[(<- JR.call (<- JR.getField this "mediaData") "getName_0" #[])])
                let _ := (<- JR.call (<- JR.getField this "logUtil_InventoryItemView") "putF_3" #[(<- JR.call l_stringBuffer "toString_0" #[]), this, (JV.str "getFormData()")])
                pure ()
            pure ()
        pure ()
    JR.setField this "itemInterface" (<- JR.new "BasicItem" #[(<- JR.call this "getRequestHashMap_0" #[])])
    pure JV.null


def m_addDomNodeInterfaces_0 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_vector : JV := (<- JR.new "BasicArrayListD" #[])
    let mut l_downloadableItem : JV := JV.null
    let mut l_size : JV := (JR.asI (<- JR.call (<- JR.getField this "downloadableItemVector") "size_0" #[]))
    if true then
        let mut l_index : JV := (JR.asI (JV.int 0))
        repeat
            if !(JR.truth (<- JR.lt l_index l_size)) then break
            l_downloadableItem := (<- JR.call (<- JR.getField this "downloadableItemVector") "get_1" #[l_index])
            let _ := (<- JR.call l_vector "add_1" #[(<- JR.new "DownloadableItemView" #[l_downloadableItem])])
            l_index := (JR.inc l_index)
            pure ()
        pure ()
    let _ := (<- JR.callInherited this "InventoryItemView" "addDomNodeInterface_1" #[(<- JR.new "BasicItemView" #[(<- JR.getField this "itemInterface"), l_vector])])
    pure JV.null


def m_getItemInterface_0 (this : JV) (jargs : Array JV) : JM JV := do
    return (<- JR.getField this "itemInterface")


def m_view_0 (this : JV) (jargs : Array JV) : JM JV := do
    try
        let _ := (<- JR.call this "addDomNodeInterfaces_0" #[])
        return (<- JR.callSuper "HttpStoreComponentView" this "view_0" #[])
    catch jex0 =>
        if (<- JR.isInstanceOfAny jex0 #["Exception"]) then
            let mut l_e : JV := jex0
            if JR.truth (<- JR.call (<- JR.getStatic "LogConfigTypes" "LOGGING") "contains_1" #[(<- JR.getField (<- JR.callStatic "LogConfigTypeFactory" "getInstance_0" #[]) "VIEWERROR")]) then
                let _ := (<- JR.call (<- JR.getField this "logUtil_InventoryItemView") "put_4" #[(<- JR.getField (<- JR.getInherited this "InventoryItemView" "commonStrings") "EXCEPTION"), this, (JV.str "view()"), l_e])
                pure ()
            throw l_e
        else
            throw jex0
    pure JV.null


def m_processImageFiles_0 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_set : JV := (<- JR.call (<- JR.call this "getRequestHashMap_0" #[]) "keySet_0" #[])
    let mut l_fieldNameArray : JV := (<- JR.call l_set "toArray_0" #[])
    let mut l_size : JV := (JR.asI (<- JR.alen l_fieldNameArray))
    if true then
        let mut l_index : JV := (JR.asI (JV.int 0))
        repeat
            if !(JR.truth (<- JR.lt l_index l_size)) then break
            let mut l_fieldName : JV := (<- JR.aget l_fieldNameArray l_index)
            if JR.truth (<- JR.eq (<- JR.call l_fieldName "compareTo_1" #[(<- JR.getField (<- JR.getField this "basicItemData") "IMAGE")]) (JV.int 0)) then
                let mut l_storeFrontInterface : JV := (<- JR.callStatic "StoreFrontFactory" "getInstance_1" #[(<- JR.call (<- JR.callInherited this "InventoryItemView" "getWeblisketSession_0" #[]) "getStoreName_0" #[])])
                let mut l_inventoryUploadMediaUtil : JV := (<- JR.new "InventoryUploadMediaUtil" #[l_storeFrontInterface, (<- JR.getField this "itemInterface")])
                let mut l_fileItem : JV := (<- JR.call (<- JR.call this "getRequestHashMap_0" #[]) "get_1" #[(<- JR.getField (<- JR.getField this "basicItemData") "IMAGE")])
                JR.setField this "itemInterface" (<- JR.call l_inventoryUploadMediaUtil "saveFiles_3" #[(<- JR.call l_fileItem "get_0" #[]), (<- JR.getField this "imageFileName"), (<- JR.getField this "mediaData")])
                pure ()
            l_index := (JR.inc l_index)
            pure ()
        pure ()
    pure JV.null


def m_setRequestHashMap_1 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_requestHashMap : JV := (JR.arg jargs 0)
    JR.setField this "requestHashMap" l_requestHashMap
    pure JV.null


def m_getRequestHashMap_0 (this : JV) (jargs : Array JV) : JM JV := do
    return (<- JR.getField this "requestHashMap")


def jinit_1 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_transformInfoInterface : JV := (JR.arg jargs 0)
    let _ <- JR.superInit "HttpStoreComponentView" this #[l_transformInfoInterface]
    let _ <- jfields this
    JR.setField this "request" (<- JR.call (<- JR.callInherited this "InventoryItemView" "getPageContext_0" #[]) "getRequest_0" #[])
    let _ := (<- JR.call this "getFormData_0" #[])
    pure this


def jinit_2 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_transformInfoInterface : JV := (JR.arg jargs 0)
    let mut l_empty : JV := (JR.arg jargs 1)
    let _ <- JR.superInit "HttpStoreComponentView" this #[l_transformInfoInterface]
    let _ <- jfields this
    JR.setField this "request" (<- JR.call (<- JR.callInherited this "InventoryItemView" "getPageContext_0" #[]) "getRequest_0" #[])
    pure this

initialize JR.registerClass {
    name := "InventoryItemView",
    javaName := "views.admin.inventory.InventoryItemView",
    super := "HttpStoreComponentView",
    interfaces := #["RequestMapInterface"],
    isInterface := false,
    fields := #[("logUtil_InventoryItemView", JV.null), ("basicItemData", JV.null), ("request", JV.null), ("imageFileName", JV.null), ("mediaData", JV.null), ("itemInterface", JV.null), ("downloadableItemVector", JV.null), ("requestHashMap", JV.null)],
    statics := #[("TYPE_ID", (JR.asI (JV.int 10)))],
    methods := #[
        ("getTypeId_0", #[], false, m_getTypeId_0), 
        ("getFormData_0", #[], false, m_getFormData_0), 
        ("addDomNodeInterfaces_0", #[], false, m_addDomNodeInterfaces_0), 
        ("getItemInterface_0", #[], false, m_getItemInterface_0), 
        ("view_0", #[], false, m_view_0), 
        ("processImageFiles_0", #[], false, m_processImageFiles_0), 
        ("setRequestHashMap_1", #["HashMap"], false, m_setRequestHashMap_1), 
        ("getRequestHashMap_0", #[], false, m_getRequestHashMap_0), 
        ("jinit_1", #["TransformInfoInterface"], false, jinit_1), 
        ("jinit_2", #["TransformInfoInterface", "String"], false, jinit_2)],
    fieldInit := jfields,
    clinit := jclinit }

end jclass_InventoryItemView


