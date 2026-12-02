-- Generated Code Do Not Modify
-- package views.admin.inventory.download
import AllBinaryJava
set_option linter.unusedVariables false
set_option maxHeartbeats 0
set_option maxRecDepth 20000


namespace jclass_AddFileValidationView

def jfields (this : JV) : JM JV := do
    JR.setField this "logUtil_AddFileValidationView" (<- JR.callStatic "LogUtil" "getInstance_0" #[])
    JR.setField this "basicItemData_AddFileValidationView" (<- JR.callStatic "BasicItemData" "getInstance_0" #[])
    pure JV.null

def jclinit : JM JV := do
    pure JV.null


def m_isValid_0 (this : JV) (jargs : Array JV) : JM JV := do
    try
        let mut l_command : JV := (<- JR.call (<- JR.callInherited this "AddFileValidationView" "getRequestHashMap_0" #[]) "get_1" #[(<- JR.getStatic "GLOBALS2" "ADMINCOMMAND")])
        if JR.truth (<- JR.cor (<- JR.call (<- JR.callStatic "StringValidationUtil" "getInstance_0" #[]) "isEmpty_1" #[l_command]) (do pure ((<- JR.cand (<- JR.ne (<- JR.call l_command "compareTo_1" #[(<- JR.getStatic "AddFileValidationView" "ADDPRODUCT")]) (JV.int 0)) (do pure (<- JR.ne (<- JR.call l_command "compareTo_1" #[(<- JR.getStatic "AddFileValidationView" "ADDANOTHERDOWNLOADABLE")]) (JV.int 0))))))) then
            if JR.truth (<- JR.call (<- JR.getStatic "LogConfigTypes" "LOGGING") "contains_1" #[(<- JR.getField (<- JR.callStatic "LogConfigTypeFactory" "getInstance_0" #[]) "VIEW")]) then
                let _ := (<- JR.call (<- JR.getField this "logUtil_AddFileValidationView") "putF_3" #[(<- JR.concat (JV.str "Invalid AdminCommand=") l_command), this, (<- JR.getField (<- JR.getInherited this "AddFileValidationView" "commonStrings") "IS_VALID")])
                pure ()
            return (JV.bool false)
        try
            let mut l_inventoryEntity : JV := (<- JR.call (<- JR.callStatic "InventoryEntityFactory" "getInstance_0" #[]) "getInventoryEntityInstance_0" #[])
            JR.setInherited this "AddFileValidationView" "itemInterface" (<- JR.call l_inventoryEntity "getItem_1" #[(<- JR.getInherited this "AddFileValidationView" "id")])
            pure ()
        catch jex1 =>
            if (<- JR.isInstanceOfAny jex1 #["MoneyException"]) then
                let mut l_e : JV := jex1
                if JR.truth (<- JR.call (<- JR.getStatic "LogConfigTypes" "LOGGING") "contains_1" #[(<- JR.getField (<- JR.callStatic "LogConfigTypeFactory" "getInstance_0" #[]) "VIEW")]) then
                    let _ := (<- JR.call (<- JR.getField this "logUtil_AddFileValidationView") "put_4" #[(JV.str "Existing Item With MoneyException"), this, (<- JR.getField (<- JR.getInherited this "AddFileValidationView" "commonStrings") "IS_VALID"), l_e])
                    pure ()
                pure ()
            else
                throw jex1
        if JR.truth (<- JR.eq (<- JR.getInherited this "AddFileValidationView" "itemInterface") JV.null) then
            if JR.truth (<- JR.call (<- JR.getStatic "LogConfigTypes" "LOGGING") "contains_1" #[(<- JR.getField (<- JR.callStatic "LogConfigTypeFactory" "getInstance_0" #[]) "VIEW")]) then
                let _ := (<- JR.call (<- JR.getField this "logUtil_AddFileValidationView") "putF_3" #[(JV.str "Item Does Not Exist"), this, (<- JR.getField (<- JR.getInherited this "AddFileValidationView" "commonStrings") "IS_VALID")])
                pure ()
            return (JV.bool false)
        if JR.truth (<- JR.eq (<- JR.call (<- JR.new "BasicItemValidation" #[(<- JR.getInherited this "AddFileValidationView" "itemInterface")]) "isValid_0" #[]) (JV.bool false)) then
            if JR.truth (<- JR.call (<- JR.getStatic "LogConfigTypes" "LOGGING") "contains_1" #[(<- JR.getField (<- JR.callStatic "LogConfigTypeFactory" "getInstance_0" #[]) "VIEW")]) then
                let _ := (<- JR.call (<- JR.getField this "logUtil_AddFileValidationView") "putF_3" #[(JV.str "BasicItem is not valid"), this, (<- JR.getField (<- JR.getInherited this "AddFileValidationView" "commonStrings") "IS_VALID")])
                pure ()
            return (JV.bool false)
        let mut l_storeFrontInterface : JV := (<- JR.callStatic "StoreFrontFactory" "getInstance_1" #[(<- JR.call (<- JR.callInherited this "AddFileValidationView" "getWeblisketSession_0" #[]) "getStoreName_0" #[])])
        let mut l_fullCategory : JV := (<- JR.call (<- JR.call (<- JR.call (<- JR.call (<- JR.new "StringMaker" #[]) "append_1" #[(<- JR.callStatic "URLGLOBALS" "getWebappPath_0" #[])]) "append_1" #[(<- JR.call l_storeFrontInterface "getCurrentHostNamePath_0" #[])]) "append_1" #[(<- JR.call (<- JR.getInherited this "AddFileValidationView" "itemInterface") "getCategory_0" #[])]) "toString_0" #[])
        let mut l_categoryFile : JV := (<- JR.callStatic "AbFile" "createAbFile_1" #[l_fullCategory])
        if JR.truth (JR.not (<- JR.call l_categoryFile "isDirectory_0" #[])) then
            if JR.truth (<- JR.call (<- JR.getStatic "LogConfigTypes" "LOGGING") "contains_1" #[(<- JR.getField (<- JR.callStatic "LogConfigTypeFactory" "getInstance_0" #[]) "VIEW")]) then
                let _ := (<- JR.call (<- JR.getField this "logUtil_AddFileValidationView") "putF_3" #[(<- JR.concat (JV.str "Category Does Not Exist: ") l_fullCategory), this, (<- JR.getField (<- JR.getInherited this "AddFileValidationView" "commonStrings") "IS_VALID")])
                pure ()
            return (JV.bool false)
        let mut l_downloadableFileObject : JV := (<- JR.call (<- JR.callInherited this "AddFileValidationView" "getRequestHashMap_0" #[]) "get_1" #[(<- JR.getStatic "DownloadItemData" "FILE")])
        if JR.truth (<- JR.call (<- JR.callStatic "HttpFileUploadUtil" "getInstance_0" #[]) "isValid_1" #[l_downloadableFileObject]) then
            let mut l_fileItem : JV := l_downloadableFileObject
            let mut l_fileName : JV := (<- JR.call l_fileItem "getName_0" #[])
            let mut l_size : JV := (JR.asJ (<- JR.call l_fileItem "getSize_0" #[]))
            let _ := (<- JR.callStatic "HttpFileUploadUtil" "log_1" #[l_fileItem])
            if JR.truth (<- JR.eq (<- JR.call this "isValid_2" #[l_fileName, l_size]) (JV.bool false)) then
                return (JV.bool false)
            else
                let _ := (<- JR.callInherited this "AddFileValidationView" "processFile_1" #[l_fileItem])
                let _ := (<- JR.call (<- JR.callInherited this "AddFileValidationView" "getRequestHashMap_0" #[]) "put_2" #[(<- JR.getStatic "DownloadItemData" "SIZE"), (<- JR.callStatic "Long" "toString_1" #[l_size])])
                pure ()
            pure ()
        else
            let _ := (<- JR.call (<- JR.callInherited this "AddFileValidationView" "getRequestHashMap_0" #[]) "remove_1" #[(<- JR.getStatic "DownloadItemData" "FILE")])
            pure ()
        let mut l_licenseFileObject : JV := (<- JR.call (<- JR.callInherited this "AddFileValidationView" "getRequestHashMap_0" #[]) "get_1" #[(<- JR.getStatic "DownloadItemData" "LICENSE_FILE")])
        if JR.truth (<- JR.call (<- JR.callStatic "HttpFileUploadUtil" "getInstance_0" #[]) "isValid_1" #[l_licenseFileObject]) then
            let mut l_fileItem : JV := l_licenseFileObject
            let mut l_fileName : JV := (<- JR.call l_fileItem "getName_0" #[])
            let mut l_size : JV := (JR.asJ (<- JR.call l_fileItem "getSize_0" #[]))
            let _ := (<- JR.callStatic "HttpFileUploadUtil" "log_1" #[l_fileItem])
            if JR.truth (<- JR.eq (<- JR.call this "isValid_2" #[l_fileName, l_size]) (JV.bool false)) then
                pure ()
            else
                let _ := (<- JR.callInherited this "AddFileValidationView" "processFile_1" #[l_fileItem])
                pure ()
            pure ()
        else
            let _ := (<- JR.call (<- JR.callInherited this "AddFileValidationView" "getRequestHashMap_0" #[]) "remove_1" #[(<- JR.getStatic "DownloadItemData" "LICENSE_FILE")])
            pure ()
        let mut l_extraFilesObject : JV := (<- JR.call (<- JR.callInherited this "AddFileValidationView" "getRequestHashMap_0" #[]) "get_1" #[(<- JR.getStatic "DownloadItemData" "EXTRA_FILES")])
        if JR.truth (<- JR.call (<- JR.callStatic "HttpFileUploadUtil" "getInstance_0" #[]) "isValid_1" #[l_extraFilesObject]) then
            let mut l_fileItem : JV := l_extraFilesObject
            let mut l_fileName : JV := (<- JR.call l_fileItem "getName_0" #[])
            let mut l_size : JV := (JR.asJ (<- JR.call l_fileItem "getSize_0" #[]))
            let _ := (<- JR.callStatic "HttpFileUploadUtil" "log_1" #[l_fileItem])
            if JR.truth (<- JR.eq (<- JR.call this "isValid_2" #[l_fileName, l_size]) (JV.bool false)) then
                pure ()
            else
                let _ := (<- JR.callInherited this "AddFileValidationView" "processFile_1" #[l_fileItem])
                let _ := (<- JR.callInherited this "AddFileValidationView" "unzip_1" #[l_fileItem])
                pure ()
            pure ()
        else
            let _ := (<- JR.call (<- JR.callInherited this "AddFileValidationView" "getRequestHashMap_0" #[]) "remove_1" #[(<- JR.getStatic "DownloadItemData" "EXTRA_FILES")])
            pure ()
        let mut l_hashMap : JV := (<- JR.callInherited this "AddFileValidationView" "getRequestHashMap_0" #[])
        let _ := (<- JR.call l_hashMap "put_2" #[(<- JR.getField (<- JR.getField this "basicItemData_AddFileValidationView") "ID"), (<- JR.call (<- JR.getInherited this "AddFileValidationView" "itemInterface") "getId_0" #[])])
        let mut l_licenseObject : JV := (<- JR.call l_hashMap "get_1" #[(<- JR.getStatic "DownloadItemData" "LICENSE_FILE")])
        if JR.truth (<- JR.ne l_licenseObject JV.null) then
            let _ := (<- JR.call l_hashMap "put_2" #[(<- JR.getStatic "DownloadItemData" "LICENSE_FILE"), (<- JR.call (l_licenseObject) "getName_0" #[])])
            pure ()
        else
            let _ := (<- JR.call l_hashMap "put_2" #[(<- JR.getStatic "DownloadItemData" "LICENSE_FILE"), (<- JR.getField (<- JR.callStatic "StringUtil" "getInstance_0" #[]) "EMPTY_STRING")])
            pure ()
        let mut l_fileObject : JV := (<- JR.call l_hashMap "get_1" #[(<- JR.getStatic "DownloadItemData" "FILE")])
        if JR.truth (<- JR.ne l_fileObject JV.null) then
            let _ := (<- JR.call l_hashMap "put_2" #[(<- JR.getStatic "DownloadItemData" "FILE"), (<- JR.call (l_fileObject) "getName_0" #[])])
            pure ()
        else
            let _ := (<- JR.call l_hashMap "put_2" #[(<- JR.getStatic "DownloadItemData" "FILE"), (<- JR.getField (<- JR.callStatic "StringUtil" "getInstance_0" #[]) "EMPTY_STRING")])
            pure ()
        JR.setInherited this "AddFileValidationView" "downloadableItem" (<- JR.new "DownloadableItem" #[l_hashMap])
        let mut l_downloadableItemValidation : JV := (<- JR.new "DownloadableItemValidation" #[(<- JR.getInherited this "AddFileValidationView" "downloadableItem")])
        if JR.truth (<- JR.eq (<- JR.call l_downloadableItemValidation "isValid_0" #[]) (JV.bool false)) then
            if JR.truth (<- JR.call (<- JR.getStatic "LogConfigTypes" "LOGGING") "contains_1" #[(<- JR.getField (<- JR.callStatic "LogConfigTypeFactory" "getInstance_0" #[]) "VIEW")]) then
                let _ := (<- JR.call (<- JR.getField this "logUtil_AddFileValidationView") "putF_3" #[(JV.str "DownloadableItem is not valid"), this, (<- JR.getField (<- JR.getInherited this "AddFileValidationView" "commonStrings") "IS_VALID")])
                pure ()
            return (JV.bool false)
        return (JV.bool true)
    catch jex0 =>
        if (<- JR.isInstanceOfAny jex0 #["Exception"]) then
            let mut l_e : JV := jex0
            if JR.truth (<- JR.call (<- JR.getStatic "LogConfigTypes" "LOGGING") "contains_1" #[(<- JR.getField (<- JR.callStatic "LogConfigTypeFactory" "getInstance_0" #[]) "VIEWERROR")]) then
                let _ := (<- JR.call (<- JR.getField this "logUtil_AddFileValidationView") "put_4" #[(JV.str "Exception in validation"), this, (<- JR.getField (<- JR.getInherited this "AddFileValidationView" "commonStrings") "IS_VALID"), l_e])
                pure ()
            return (JV.bool false)
        else
            throw jex0
    pure JV.null


def m_toValidationInfoDoc_0 (this : JV) (jargs : Array JV) : JM JV := do
    return JV.null


def m_toValidationInfoNode_1 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_document : JV := (JR.arg jargs 0)
    return JV.null


def m_validationInfo_0 (this : JV) (jargs : Array JV) : JM JV := do
    try
        let mut l_stringBuffer : JV := (<- JR.new "StringMaker" #[])
        let mut l_command : JV := (<- JR.call (<- JR.callInherited this "AddFileValidationView" "getRequestHashMap_0" #[]) "get_1" #[(<- JR.getStatic "GLOBALS2" "ADMINCOMMAND")])
        if JR.truth (<- JR.cor (<- JR.call (<- JR.callStatic "StringValidationUtil" "getInstance_0" #[]) "isEmpty_1" #[l_command]) (do pure ((<- JR.cand (<- JR.ne (<- JR.call l_command "compareTo_1" #[(<- JR.getStatic "AddFileValidationView" "ADDPRODUCT")]) (JV.int 0)) (do pure (<- JR.ne (<- JR.call l_command "compareTo_1" #[(<- JR.getStatic "AddFileValidationView" "ADDANOTHERDOWNLOADABLE")]) (JV.int 0))))))) then
            return (<- JR.getField (<- JR.callStatic "StringUtil" "getInstance_0" #[]) "EMPTY_STRING")
        if JR.truth (<- JR.eq (<- JR.getInherited this "AddFileValidationView" "itemInterface") JV.null) then
            let mut l_ITEM_NOT_FOUND : JV := (JV.str "Item Does Not Exist")
            if JR.truth (<- JR.call (<- JR.getStatic "LogConfigTypes" "LOGGING") "contains_1" #[(<- JR.getField (<- JR.callStatic "LogConfigTypeFactory" "getInstance_0" #[]) "VIEW")]) then
                let _ := (<- JR.call (<- JR.getField this "logUtil_AddFileValidationView") "putF_3" #[l_ITEM_NOT_FOUND, this, (JV.str "validationInfo()")])
                pure ()
            return l_ITEM_NOT_FOUND
        let mut l_basicItemValidation : JV := (<- JR.new "BasicItemValidation" #[(<- JR.getInherited this "AddFileValidationView" "itemInterface")])
        if JR.truth (<- JR.eq (<- JR.call l_basicItemValidation "isValid_0" #[]) (JV.bool false)) then
            let _ := (<- JR.call l_stringBuffer "append_1" #[(<- JR.call l_basicItemValidation "validationInfo_0" #[])])
            let _ := (<- JR.call l_stringBuffer "append_1" #[(JV.str "<br/>")])
            pure ()
        let mut l_storeFrontInterface : JV := (<- JR.callStatic "StoreFrontFactory" "getInstance_1" #[(<- JR.call (<- JR.callInherited this "AddFileValidationView" "getWeblisketSession_0" #[]) "getStoreName_0" #[])])
        let mut l_fullCategory : JV := (<- JR.call (<- JR.call (<- JR.call (<- JR.call (<- JR.new "StringMaker" #[]) "append_1" #[(<- JR.callStatic "URLGLOBALS" "getWebappPath_0" #[])]) "append_1" #[(<- JR.call l_storeFrontInterface "getCurrentHostNamePath_0" #[])]) "append_1" #[(<- JR.call (<- JR.getInherited this "AddFileValidationView" "itemInterface") "getCategory_0" #[])]) "toString_0" #[])
        if JR.truth (<- JR.call (<- JR.getStatic "LogConfigTypes" "LOGGING") "contains_1" #[(<- JR.getField (<- JR.callStatic "LogConfigTypeFactory" "getInstance_0" #[]) "VIEW")]) then
            let _ := (<- JR.call (<- JR.getField this "logUtil_AddFileValidationView") "putF_3" #[(<- JR.concat (JV.str "Category: ") l_fullCategory), this, (JV.str "validationInfo()")])
            pure ()
        let mut l_categoryFile : JV := (<- JR.callStatic "AbFile" "createAbFile_1" #[l_fullCategory])
        if JR.truth (JR.not (<- JR.call l_categoryFile "isDirectory_0" #[])) then
            let _ := (<- JR.call l_stringBuffer "append_1" #[(JV.str "Category ")])
            let _ := (<- JR.call l_stringBuffer "append_1" #[(<- JR.call (<- JR.getInherited this "AddFileValidationView" "itemInterface") "getCategory_0" #[])])
            let _ := (<- JR.call l_stringBuffer "append_1" #[(JV.str " does not exist.")])
            let _ := (<- JR.call l_stringBuffer "append_1" #[(JV.str "<br />")])
            pure ()
        let mut l_downloadableFileObject : JV := (<- JR.call (<- JR.callInherited this "AddFileValidationView" "getRequestHashMap_0" #[]) "get_1" #[(<- JR.getStatic "DownloadItemData" "FILE")])
        if JR.truth (<- JR.call (<- JR.callStatic "HttpFileUploadUtil" "getInstance_0" #[]) "isValid_1" #[l_downloadableFileObject]) then
            let mut l_fileItem : JV := l_downloadableFileObject
            let mut l_fileName : JV := (<- JR.call l_fileItem "getName_0" #[])
            let mut l_size : JV := (JR.asJ (<- JR.call l_fileItem "getSize_0" #[]))
            let _ := (<- JR.call this "validationInfo_3" #[l_stringBuffer, l_fileName, l_size])
            pure ()
        else
            let _ := (<- JR.call l_stringBuffer "append_1" #[(JV.str "Download File Missing")])
            let _ := (<- JR.call l_stringBuffer "append_1" #[(JV.str "<br/>")])
            pure ()
        let mut l_licenseFileObject : JV := (<- JR.call (<- JR.callInherited this "AddFileValidationView" "getRequestHashMap_0" #[]) "get_1" #[(<- JR.getStatic "DownloadItemData" "LICENSE_FILE")])
        if JR.truth (<- JR.call (<- JR.callStatic "HttpFileUploadUtil" "getInstance_0" #[]) "isValid_1" #[l_licenseFileObject]) then
            let mut l_fileItem : JV := l_licenseFileObject
            let mut l_fileName : JV := (<- JR.call l_fileItem "getName_0" #[])
            let mut l_size : JV := (JR.asJ (<- JR.call l_fileItem "getSize_0" #[]))
            let _ := (<- JR.call this "validationInfo_3" #[l_stringBuffer, l_fileName, l_size])
            pure ()
        else
            pure ()
        let mut l_extraFilesObject : JV := (<- JR.call (<- JR.callInherited this "AddFileValidationView" "getRequestHashMap_0" #[]) "get_1" #[(<- JR.getStatic "DownloadItemData" "EXTRA_FILES")])
        if JR.truth (<- JR.call (<- JR.callStatic "HttpFileUploadUtil" "getInstance_0" #[]) "isValid_1" #[l_extraFilesObject]) then
            let mut l_fileItem : JV := l_extraFilesObject
            let mut l_fileName : JV := (<- JR.call l_fileItem "getName_0" #[])
            let mut l_size : JV := (JR.asJ (<- JR.call l_fileItem "getSize_0" #[]))
            let _ := (<- JR.call this "validationInfo_3" #[l_stringBuffer, l_fileName, l_size])
            pure ()
        else
            pure ()
        if JR.truth (<- JR.ne (<- JR.getInherited this "AddFileValidationView" "downloadableItem") JV.null) then
            let mut l_downloadableItemValidation : JV := (<- JR.new "DownloadableItemValidation" #[(<- JR.getInherited this "AddFileValidationView" "downloadableItem")])
            if JR.truth (<- JR.eq (<- JR.call l_downloadableItemValidation "isValid_0" #[]) (JV.bool false)) then
                let mut l_log : JV := (<- JR.call l_downloadableItemValidation "validationInfo_0" #[])
                if JR.truth (<- JR.call (<- JR.getStatic "LogConfigTypes" "LOGGING") "contains_1" #[(<- JR.getField (<- JR.callStatic "LogConfigTypeFactory" "getInstance_0" #[]) "VIEW")]) then
                    let _ := (<- JR.call (<- JR.getField this "logUtil_AddFileValidationView") "putF_3" #[l_log, this, (<- JR.getField (<- JR.getInherited this "AddFileValidationView" "commonStrings") "IS_VALID")])
                    pure ()
                let _ := (<- JR.call l_stringBuffer "append_1" #[l_log])
                let _ := (<- JR.call l_stringBuffer "append_1" #[(JV.str "<br/>")])
                pure ()
            pure ()
        return (<- JR.call l_stringBuffer "toString_0" #[])
    catch jex2 =>
        if (<- JR.isInstanceOfAny jex2 #["Exception"]) then
            let mut l_e : JV := jex2
            if JR.truth (<- JR.call (<- JR.getStatic "LogConfigTypes" "LOGGING") "contains_1" #[(<- JR.getField (<- JR.callStatic "LogConfigTypeFactory" "getInstance_0" #[]) "VIEWERROR")]) then
                let _ := (<- JR.call (<- JR.getField this "logUtil_AddFileValidationView") "put_4" #[(JV.str "Failed to generate validation error info"), this, (JV.str "validationInfo()"), l_e])
                pure ()
            return (JV.str "Error Getting Validation Info")
        else
            throw jex2
    pure JV.null


def m_isValid_2 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_fileName : JV := (JR.arg jargs 0)
    let mut l_size : JV := (JR.asJ (JR.arg jargs 1))
    let mut l_fileData : JV := (<- JR.callStatic "FileData" "getInstance_0" #[])
    if JR.truth (<- JR.gt l_size (JR.toJ (<- JR.getField l_fileData "MINDOWNLOADABLEFILESIZE"))) then
        if JR.truth (<- JR.lt l_size (JR.toJ (<- JR.getField l_fileData "MAXDOWNLOADABLEFILESIZE"))) then
            if JR.truth (JR.not (<- JR.call (<- JR.callStatic "StringValidationUtil" "getInstance_0" #[]) "isValidRequired_3" #[l_fileName, (<- JR.getField l_fileData "MINLEN"), (<- JR.getField l_fileData "MAXLEN")])) then
                if JR.truth (<- JR.call (<- JR.getStatic "LogConfigTypes" "LOGGING") "contains_1" #[(<- JR.getField (<- JR.callStatic "LogConfigTypeFactory" "getInstance_0" #[]) "VIEW")]) then
                    let mut l_stringBuffer : JV := (<- JR.new "StringMaker" #[])
                    let _ := (<- JR.call l_stringBuffer "append_1" #[(JV.str "File name is not valid: ")])
                    let _ := (<- JR.call l_stringBuffer "append_1" #[l_fileName])
                    let _ := (<- JR.call (<- JR.getField this "logUtil_AddFileValidationView") "putF_3" #[(<- JR.call l_stringBuffer "toString_0" #[]), this, (<- JR.getField (<- JR.getInherited this "AddFileValidationView" "commonStrings") "IS_VALID")])
                    pure ()
                return (JV.bool false)
            else
                pure ()
            pure ()
        else
            if JR.truth (<- JR.call (<- JR.getStatic "LogConfigTypes" "LOGGING") "contains_1" #[(<- JR.getField (<- JR.callStatic "LogConfigTypeFactory" "getInstance_0" #[]) "VIEW")]) then
                let mut l_stringBuffer : JV := (<- JR.new "StringMaker" #[])
                let _ := (<- JR.call l_stringBuffer "append_1" #[(JV.str "File Size To Large: ")])
                let _ := (<- JR.call l_stringBuffer "appendlong_1" #[l_size])
                let _ := (<- JR.call l_stringBuffer "append_1" #[(JV.str ">")])
                let _ := (<- JR.call l_stringBuffer "appendint_1" #[(<- JR.getField l_fileData "MAXDOWNLOADABLEFILESIZE")])
                let _ := (<- JR.call (<- JR.getField this "logUtil_AddFileValidationView") "putF_3" #[(<- JR.call l_stringBuffer "toString_0" #[]), this, (<- JR.getField (<- JR.getInherited this "AddFileValidationView" "commonStrings") "IS_VALID")])
                pure ()
            return (JV.bool false)
        pure ()
    else
        if JR.truth (<- JR.call (<- JR.getStatic "LogConfigTypes" "LOGGING") "contains_1" #[(<- JR.getField (<- JR.callStatic "LogConfigTypeFactory" "getInstance_0" #[]) "VIEW")]) then
            let mut l_stringBuffer : JV := (<- JR.new "StringMaker" #[])
            let _ := (<- JR.call l_stringBuffer "append_1" #[(JV.str "File Size To Small: ")])
            let _ := (<- JR.call l_stringBuffer "appendlong_1" #[l_size])
            let _ := (<- JR.call l_stringBuffer "append_1" #[(JV.str ">")])
            let _ := (<- JR.call l_stringBuffer "appendint_1" #[(<- JR.getField l_fileData "MINDOWNLOADABLEFILESIZE")])
            let _ := (<- JR.call (<- JR.getField this "logUtil_AddFileValidationView") "putF_3" #[(<- JR.call l_stringBuffer "toString_0" #[]), this, (<- JR.getField (<- JR.getInherited this "AddFileValidationView" "commonStrings") "IS_VALID")])
            pure ()
        return (JV.bool false)
    return (JV.bool true)


def m_validationInfo_3 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_stringBuffer : JV := (JR.arg jargs 0)
    let mut l_fileName : JV := (JR.arg jargs 1)
    let mut l_size : JV := (JR.asJ (JR.arg jargs 2))
    let mut l_fileData : JV := (<- JR.callStatic "FileData" "getInstance_0" #[])
    if JR.truth (<- JR.gt l_size (JR.toJ (<- JR.getField l_fileData "MINDOWNLOADABLEFILESIZE"))) then
        if JR.truth (<- JR.lt l_size (JR.toJ (<- JR.getField l_fileData "MAXDOWNLOADABLEFILESIZE"))) then
            if JR.truth (JR.not (<- JR.call (<- JR.callStatic "StringValidationUtil" "getInstance_0" #[]) "isValidRequired_3" #[l_fileName, (<- JR.getField l_fileData "MINLEN"), (<- JR.getField l_fileData "MAXLEN")])) then
                let _ := (<- JR.call l_stringBuffer "append_1" #[(JV.str "File Name must be more than ")])
                let _ := (<- JR.call l_stringBuffer "appendint_1" #[(<- JR.getField l_fileData "MINLEN")])
                let _ := (<- JR.call l_stringBuffer "append_1" #[(JV.str " and less than ")])
                let _ := (<- JR.call l_stringBuffer "appendint_1" #[(<- JR.getField l_fileData "MAXLEN")])
                let _ := (<- JR.call l_stringBuffer "append_1" #[(JV.str " characters in length: ")])
                let _ := (<- JR.call l_stringBuffer "append_1" #[l_fileName])
                let _ := (<- JR.call l_stringBuffer "append_1" #[(JV.str "<br/>")])
                pure ()
            else
                pure ()
            pure ()
        else
            let _ := (<- JR.call l_stringBuffer "append_1" #[(JV.str "File Is Not The Right Size. ")])
            let _ := (<- JR.call l_stringBuffer "appendint_1" #[(<- JR.getField l_fileData "MINDOWNLOADABLEFILESIZE")])
            let _ := (<- JR.call l_stringBuffer "append_1" #[(JV.str "< >")])
            let _ := (<- JR.call l_stringBuffer "appendint_1" #[(<- JR.getField l_fileData "MAXDOWNLOADABLEFILESIZE")])
            let _ := (<- JR.call l_stringBuffer "append_1" #[(JV.str "<br/>")])
            pure ()
        pure ()
    pure JV.null


def m_getTransformInfoInterface_0 (this : JV) (jargs : Array JV) : JM JV := do
    return (<- JR.callSuper "DownloadableInventoryItemView" this "getTransformInfoInterface_0" #[])


def jinit_1 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_transformInfoInterface : JV := (JR.arg jargs 0)
    let _ <- JR.superInit "DownloadableInventoryItemView" this #[l_transformInfoInterface]
    let _ <- jfields this
    pure this

initialize JR.registerClass {
    name := "AddFileValidationView",
    javaName := "views.admin.inventory.download.AddFileValidationView",
    super := "DownloadableInventoryItemView",
    interfaces := #["ValidationComponentInterface"],
    isInterface := false,
    fields := #[("logUtil_AddFileValidationView", JV.null), ("basicItemData_AddFileValidationView", JV.null)],
    statics := #[("ADDPRODUCT", (JV.str "Finish")), ("ADDANOTHERDOWNLOADABLE", (JV.str "Add Another"))],
    methods := #[
        ("isValid_0", #[], false, m_isValid_0), 
        ("toValidationInfoDoc_0", #[], false, m_toValidationInfoDoc_0), 
        ("toValidationInfoNode_1", #["Document"], false, m_toValidationInfoNode_1), 
        ("validationInfo_0", #[], false, m_validationInfo_0), 
        ("isValid_2", #["String", "long"], false, m_isValid_2), 
        ("validationInfo_3", #["StringMaker", "String", "long"], false, m_validationInfo_3), 
        ("getTransformInfoInterface_0", #[], false, m_getTransformInfoInterface_0), 
        ("jinit_1", #["TransformInfoInterface"], false, jinit_1)],
    fieldInit := jfields,
    clinit := jclinit }

end jclass_AddFileValidationView


