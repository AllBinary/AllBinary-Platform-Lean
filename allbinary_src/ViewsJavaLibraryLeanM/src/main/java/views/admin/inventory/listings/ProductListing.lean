-- Generated Code Do Not Modify
-- package views.admin.inventory.listings
import AllBinaryJava
set_option linter.unusedVariables false
set_option maxHeartbeats 0
set_option maxRecDepth 20000


namespace jclass_ProductListing

def jfields (this : JV) : JM JV := do
    JR.setField this "logUtil" (<- JR.callStatic "LogUtil" "getInstance_0" #[])
    JR.setField this "directory" (<- JR.callStatic "Directory" "getInstance_0" #[])
    JR.setField this "basicItemData" (<- JR.callStatic "BasicItemData" "getInstance_0" #[])
    JR.setField this "INVENTORY" (JV.str ".InventoryView")
    pure JV.null

def jclinit : JM JV := do
    pure JV.null


def m_getHashSet_1 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_storeFront : JV := (JR.arg jargs 0)
    let mut l_inventoryColumnUtil : JV := (<- JR.callStatic "InventoryColumnUtil" "getInstance_0" #[])
    let mut l_keywords : JV := (<- JR.call l_inventoryColumnUtil "getColumnWhereLike_3" #[(<- JR.getField this "inventory"), (<- JR.call l_storeFront "getCategoryPath_0" #[]), (<- JR.getField (<- JR.getField this "basicItemData") "KEYWORDS")])
    let mut l_subStoreVector : JV := (<- JR.call l_storeFront "getSubStores_0" #[])
    let mut l_size : JV := (JR.asI (<- JR.call l_subStoreVector "size_0" #[]))
    if true then
        let mut l_index : JV := (JR.asI (JV.int 0))
        repeat
            if !(JR.truth (<- JR.lt l_index l_size)) then break
            let mut l_subStore : JV := (<- JR.call l_subStoreVector "get_1" #[l_index])
            let mut l_substoreKeywords : JV := (<- JR.call l_inventoryColumnUtil "getColumnWhereLike_3" #[(<- JR.getField this "inventory"), (<- JR.concat (<- JR.getField (<- JR.callStatic "AbPathData" "getInstance_0" #[]) "SEPARATOR") l_subStore), (<- JR.getField (<- JR.getField this "basicItemData") "CATEGORY")])
            let _ := (<- JR.call l_keywords "addAllList_1" #[l_substoreKeywords])
            l_index := (JR.inc l_index)
            pure ()
        pure ()
    let mut l_uniqueTokens : JV := (<- JR.new "UniqueTokens" #[])
    let mut l_keywordHashSet : JV := (<- JR.call l_uniqueTokens "getWhithoutDashesAndSkipNumberOnlyTokens_1" #[l_keywords])
    return l_keywordHashSet


def m_savePage_2 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_file : JV := (JR.arg jargs 0)
    let mut l_data : JV := (JR.arg jargs 1)
    if JR.truth (<- JR.call (<- JR.getStatic "LogConfigTypes" "LOGGING") "contains_1" #[(<- JR.getField (<- JR.callStatic "LogConfigTypeFactory" "getInstance_0" #[]) "STATICPAGEGENERATIONLOGGING")]) then
        let _ := (<- JR.call (<- JR.getField this "logUtil") "putF_3" #[(<- JR.concat (JV.str "Creating File: ") l_file), this, (JV.str "generateAll()")])
        pure ()
    let mut l_newFile : JV := (<- JR.callStatic "AbFile" "createAbFile_1" #[l_file])
    if JR.truth (<- JR.call l_newFile "exists_0" #[]) then
        let _ := (<- JR.call l_newFile "delete_0" #[])
        pure ()
    let _ := (<- JR.call l_newFile "createNewFile_0" #[])
    if JR.truth (<- JR.call l_newFile "exists_0" #[]) then
        let mut l_idOutData : JV := (<- JR.call (<- JR.callStatic "DataOutputStreamFactory" "getInstance_0" #[]) "getInstanceForAbFile_1" #[l_newFile])
        let _ := (<- JR.call l_idOutData "writeBytes_1" #[l_data])
        let _ := (<- JR.call l_idOutData "flush_0" #[])
        let _ := (<- JR.call (<- JR.callStatic "StreamUtil" "getInstance_0" #[]) "close_1" #[l_idOutData])
        if JR.truth (<- JR.call (<- JR.getStatic "LogConfigTypes" "LOGGING") "contains_1" #[(<- JR.getField (<- JR.callStatic "LogConfigTypeFactory" "getInstance_0" #[]) "STATICPAGEGENERATIONLOGGING")]) then
            let _ := (<- JR.call (<- JR.getField this "logUtil") "putF_3" #[(<- JR.concat (JV.str "Wrote Total Bytes: ") (<- JR.call l_newFile "length_0" #[])), this, (JV.str "generateAll()")])
            pure ()
        pure ()
    else
        throw (<- JR.new "Exception" #[(<- JR.concat (JV.str "Could Not Create: ") l_file)])
    pure JV.null


def m_create_4 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_keywordData : JV := (JR.arg jargs 0)
    let mut l_keywordFilenameHashMap : JV := (JR.arg jargs 1)
    let mut l_vector : JV := (JR.arg jargs 2)
    let mut l_staticPath : JV := (JR.arg jargs 3)
    let mut l_stringBuffer : JV := (<- JR.new "StringMaker" #[])
    let mut l_hashMap : JV := (<- JR.callStatic "SpecialCharacterUtil" "getHashMap_0" #[])
    let _ := (<- JR.call l_hashMap "put_2" #[(<- JR.getField (<- JR.callStatic "CommonSeps" "getInstance_0" #[]) "SPACE"), (<- JR.getField (<- JR.callStatic "StringUtil" "getInstance_0" #[]) "EMPTY_STRING")])
    let mut l_pageName : JV := (<- JR.call (<- JR.new "Replace" #[l_hashMap]) "all_1" #[l_keywordData])
    let mut l_searchParams : JV := (<- JR.call (<- JR.getField this "searchRequest") "getParams_0" #[])
    let _ := (<- JR.call l_searchParams "add_2" #[(<- JR.getField (<- JR.getField this "basicItemData") "KEYWORDS"), l_keywordData])
    let _ := (<- JR.call l_searchParams "setStartPage_1" #[(<- JR.getField (<- JR.callStatic "CommonPhoneStrings" "getInstance_0" #[]) "ZERO")])
    let _ := (<- JR.call (<- JR.getField this "searchRequest") "setParams_1" #[l_searchParams])
    let _ := (<- JR.call (<- JR.getField this "searchRequest") "setFileBaseName_1" #[l_pageName])
    let mut l_abeClientInformation : JV := (<- JR.callStatic "ServiceClientInformationInterfaceFactory" "getInstance_0" #[])
    let mut l_inventorySearchUtil : JV := (<- JR.callStatic "InventorySearchUtil" "getInstance_0" #[])
    let mut l_productListingPages : JV := (<- JR.call l_inventorySearchUtil "search_3" #[l_abeClientInformation, (<- JR.getField this "searchRequest"), l_vector])
    if true then
        let mut l_index : JV := (JR.asI (JV.int 0))
        repeat
            if !(JR.truth (<- JR.lt l_index (<- JR.alen l_productListingPages))) then break
            if JR.truth (<- JR.eq (<- JR.aget l_productListingPages l_index) JV.null) then
                break
            if JR.truth (<- JR.call (<- JR.getStatic "LogConfigTypes" "LOGGING") "contains_1" #[(<- JR.getField (<- JR.callStatic "LogConfigTypeFactory" "getInstance_0" #[]) "STATICPAGEGENERATIONLOGGING")]) then
                let _ := (<- JR.call (<- JR.getField this "logUtil") "putF_3" #[(<- JR.concat (JV.str "Saving Listing: ") l_index), this, (JV.str "generateAll()")])
                pure ()
            let mut l_indexStr : JV := (<- JR.getField (<- JR.callStatic "StringUtil" "getInstance_0" #[]) "EMPTY_STRING")
            if JR.truth (<- JR.gt l_index (JV.int 0)) then
                l_indexStr := (<- JR.call (<- JR.new "Integer" #[l_index]) "toString_0" #[])
                pure ()
            let _ := (<- JR.call l_keywordFilenameHashMap "put_2" #[l_keywordData, (<- JR.concat l_pageName l_indexStr)])
            let _ := (<- JR.call l_stringBuffer "delete_2" #[(JV.int 0), (<- JR.call l_stringBuffer "length_0" #[])])
            let _ := (<- JR.call l_stringBuffer "append_1" #[(<- JR.call l_staticPath "toString_0" #[])])
            let _ := (<- JR.call l_stringBuffer "append_1" #[l_pageName])
            let _ := (<- JR.call l_stringBuffer "append_1" #[l_indexStr])
            let _ := (<- JR.call l_stringBuffer "append_1" #[(<- JR.getField (<- JR.callStatic "AbPathData" "getInstance_0" #[]) "EXTENSION_SEP")])
            let _ := (<- JR.call l_stringBuffer "append_1" #[(<- JR.getField (<- JR.callStatic "InputOutputTypeData" "getInstance_0" #[]) "DEFAULT")])
            let mut l_file : JV := (<- JR.call l_stringBuffer "toString_0" #[])
            if JR.truth (JR.not (<- JR.call (<- JR.getField this "directory") "create_1" #[l_staticPath])) then
                throw (<- JR.new "Exception" #[(<- JR.concat (JV.str "Could Not Create Directory: ") l_staticPath)])
            let _ := (<- JR.call this "savePage_2" #[l_file, (<- JR.aget l_productListingPages l_index)])
            l_index := (JR.inc l_index)
            pure ()
        pure ()
    pure JV.null


def m_addStaticPageInfoToDatabase_2 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_storeFront : JV := (JR.arg jargs 0)
    let mut l_keywordFilenameHashMap : JV := (JR.arg jargs 1)
    let mut l_keywordHashSet : JV := (<- JR.call l_keywordFilenameHashMap "keySet_0" #[])
    let mut l_keywordArray : JV := (<- JR.call l_keywordHashSet "toArray_0" #[])
    let mut l_size : JV := (JR.asI (<- JR.alen l_keywordArray))
    if true then
        let mut l_index : JV := (JR.asI (JV.int 0))
        repeat
            if !(JR.truth (<- JR.lt l_index l_size)) then break
            let mut l_insertVector : JV := (<- JR.new "BasicArrayListD" #[])
            let mut l_keywordData : JV := (<- JR.aget l_keywordArray l_index)
            let mut l_fileName : JV := (<- JR.call l_keywordFilenameHashMap "get_1" #[l_keywordData])
            let _ := (<- JR.call l_insertVector "add_1" #[(<- JR.call l_storeFront "getName_0" #[])])
            let _ := (<- JR.call l_insertVector "add_1" #[l_keywordData])
            let _ := (<- JR.call l_insertVector "add_1" #[l_fileName])
            let _ := (<- JR.call (<- JR.getField this "staticPages") "insert_1" #[l_insertVector])
            l_index := (JR.inc l_index)
            pure ()
        pure ()
    pure JV.null


def m_generateAll_0 (this : JV) (jargs : Array JV) : JM JV := do
    try
        let mut l_storeFront : JV := (<- JR.call (<- JR.getField this "searchRequest") "getStoreFront_0" #[])
        let mut l_stringBuffer : JV := (<- JR.new "StringMaker" #[])
        let _ := (<- JR.call l_stringBuffer "append_1" #[(<- JR.callStatic "URLGLOBALS" "getWebappPath_0" #[])])
        let _ := (<- JR.call l_stringBuffer "append_1" #[(<- JR.call l_storeFront "getName_0" #[])])
        let _ := (<- JR.call l_stringBuffer "append_1" #[(<- JR.getField (<- JR.callStatic "AbPathData" "getInstance_0" #[]) "SEPARATOR")])
        let _ := (<- JR.call l_stringBuffer "append_1" #[(<- JR.call l_storeFront "getStaticPath_0" #[])])
        let mut l_staticPath : JV := (<- JR.new "AbPath" #[(<- JR.call l_stringBuffer "toString_0" #[]), (<- JR.getField (<- JR.callStatic "StringUtil" "getInstance_0" #[]) "EMPTY_STRING")])
        if JR.truth (<- JR.call (<- JR.getStatic "LogConfigTypes" "LOGGING") "contains_1" #[(<- JR.getField (<- JR.callStatic "LogConfigTypeFactory" "getInstance_0" #[]) "STATICPAGEGENERATIONLOGGING")]) then
            let _ := (<- JR.call (<- JR.getField this "logUtil") "putF_3" #[(<- JR.concat (JV.str "Store Static Pages Path: ") l_staticPath), this, (JV.str "generateAll()")])
            pure ()
        let mut l_keywordHashSet : JV := (<- JR.call this "getHashSet_1" #[l_storeFront])
        let mut l_keywordArray : JV := (<- JR.call l_keywordHashSet "toArray_0" #[])
        let mut l_size : JV := (JR.asI (<- JR.alen l_keywordArray))
        let mut l_keywordFilenameHashMap : JV := (<- JR.call (<- JR.callStatic "StdUtil" "getInstance_0" #[]) "createHashMap_0" #[])
        if JR.truth (<- JR.eq l_size (JV.int 0)) then
            let _ := (<- JR.call l_stringBuffer "delete_2" #[(JV.int 0), (<- JR.call l_stringBuffer "length_0" #[])])
            let _ := (<- JR.call l_stringBuffer "append_1" #[(JV.str "Products For ")])
            let _ := (<- JR.call l_stringBuffer "append_1" #[(<- JR.call l_storeFront "getName_0" #[])])
            let _ := (<- JR.call l_stringBuffer "append_1" #[(JV.str " Store Not Found")])
            return (<- JR.call l_stringBuffer "toString_0" #[])
        let mut l_inventorySearchUtil : JV := (<- JR.callStatic "InventorySearchUtil" "getInstance_0" #[])
        let mut l_vector : JV := (<- JR.call l_inventorySearchUtil "getBasicItemIdColumn_1" #[(<- JR.getField this "searchRequest")])
        if true then
            let mut l_index : JV := (JR.asI (JV.int 0))
            repeat
                if !(JR.truth (<- JR.lt l_index l_size)) then break
                let mut l_keywordData : JV := (<- JR.aget l_keywordArray l_index)
                if JR.truth (<- JR.gt (<- JR.call l_keywordData "length_0" #[]) (JV.int 1)) then
                    let _ := (<- JR.call this "create_4" #[l_keywordData, l_keywordFilenameHashMap, l_vector, l_staticPath])
                    pure ()
                l_index := (JR.inc l_index)
                pure ()
            pure ()
        let _ := (<- JR.call this "addStaticPageInfoToDatabase_2" #[l_storeFront, l_keywordFilenameHashMap])
        let _ := (<- JR.call l_stringBuffer "delete_2" #[(JV.int 0), (<- JR.call l_stringBuffer "length_0" #[])])
        let _ := (<- JR.call l_stringBuffer "append_1" #[(JV.str "Static Files Generated Successfully For ")])
        let _ := (<- JR.call l_stringBuffer "append_1" #[(<- JR.call l_storeFront "getName_0" #[])])
        let _ := (<- JR.call l_stringBuffer "append_1" #[(JV.str " it used packages ")])
        let _ := (<- JR.call l_stringBuffer "append_1" #[(<- JR.call l_storeFront "getPackageLocation_0" #[])])
        let _ := (<- JR.call l_stringBuffer "append_1" #[(<- JR.getField this "INVENTORY")])
        return (<- JR.call l_stringBuffer "toString_0" #[])
    catch jex0 =>
        if (<- JR.isInstanceOfAny jex0 #["Exception"]) then
            let mut l_e : JV := jex0
            throw l_e
        else
            throw jex0
    pure JV.null


def m_generateAll_1 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_storeName : JV := (JR.arg jargs 0)
    try
        let mut l_stringBuffer : JV := (<- JR.new "StringMaker" #[])
        if JR.truth (<- JR.ne l_storeName JV.null) then
            if JR.truth (<- JR.ne (<- JR.call l_storeName "compareTo_1" #[(<- JR.getStatic "GLOBALS2" "GENERATEALLSTORES")]) (JV.int 0)) then
                let _ := (<- JR.call (<- JR.getField this "searchRequest") "setStoreFront_1" #[(<- JR.call (<- JR.getField this "storeFronts") "getStoreFrontInterface_1" #[l_storeName])])
                let _ := (<- JR.call l_stringBuffer "append_1" #[(<- JR.call this "generateAll_0" #[])])
                let _ := (<- JR.call l_stringBuffer "append_1" #[(JV.str "<br />")])
                pure ()
            else
                let mut l_storeFrontVector : JV := (<- JR.call (<- JR.getField this "storeFronts") "getStoreFrontNames_0" #[])
                let mut l_size : JV := (JR.asI (<- JR.call l_storeFrontVector "size_0" #[]))
                if true then
                    let mut l_index : JV := (JR.asI (JV.int 0))
                    repeat
                        if !(JR.truth (<- JR.lt l_index l_size)) then break
                        l_storeName := (<- JR.call l_storeFrontVector "get_1" #[l_index])
                        let _ := (<- JR.call (<- JR.getField this "searchRequest") "setStoreFront_1" #[(<- JR.call (<- JR.getField this "storeFronts") "getStoreFrontInterface_1" #[l_storeName])])
                        let _ := (<- JR.call l_stringBuffer "append_1" #[(<- JR.call this "generateAll_0" #[])])
                        let _ := (<- JR.call l_stringBuffer "append_1" #[(JV.str "<br />")])
                        l_index := (JR.inc l_index)
                        pure ()
                    pure ()
                pure ()
            pure ()
        else
            return (JV.str "Generation Failed No Store Specified<br/>")
        let _ := (<- JR.call l_stringBuffer "append_1" #[(JV.str "All Static Pages Generated<br/>")])
        return (<- JR.call l_stringBuffer "toString_0" #[])
    catch jex1 =>
        if (<- JR.isInstanceOfAny jex1 #["Exception"]) then
            let mut l_e : JV := jex1
            throw l_e
        else
            throw jex1
    pure JV.null


def jinit_1 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_searchRequest : JV := (JR.arg jargs 0)
    let _ <- JR.superInit "Object" this #[]
    let _ <- jfields this
    JR.setField this "searchRequest" l_searchRequest
    JR.setField this "storeFronts" (<- JR.new "StoreFrontsEntity" #[])
    JR.setField this "staticPages" (<- JR.new "StaticPagesEntity" #[])
    JR.setField this "inventory" (<- JR.new "InventoryEntity" #[])
    pure this

initialize JR.registerClass {
    name := "ProductListing",
    javaName := "views.admin.inventory.listings.ProductListing",
    super := "Object",
    interfaces := #["ProductListingInterface"],
    isInterface := false,
    fields := #[("logUtil", JV.null), ("directory", JV.null), ("basicItemData", JV.null), ("storeFronts", JV.null), ("staticPages", JV.null), ("inventory", JV.null), ("searchRequest", JV.null), ("INVENTORY", JV.null)],
    statics := #[],
    methods := #[
        ("getHashSet_1", #["StoreFrontInterface"], false, m_getHashSet_1), 
        ("savePage_2", #["String", "String"], false, m_savePage_2), 
        ("create_4", #["String", "HashMap", "BasicArrayList", "AbPath"], false, m_create_4), 
        ("addStaticPageInfoToDatabase_2", #["StoreFrontInterface", "HashMap"], false, m_addStaticPageInfoToDatabase_2), 
        ("generateAll_0", #[], false, m_generateAll_0), 
        ("generateAll_1", #["String"], false, m_generateAll_1), 
        ("jinit_1", #["SearchRequest"], false, jinit_1)],
    fieldInit := jfields,
    clinit := jclinit }

end jclass_ProductListing


