-- Generated Code Do Not Modify
-- package views.admin.inventory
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
    JR.setStatic "AddFileValidationView" "NEXTSTEP" (<- JR.concat (<- JR.getField (<- JR.callStatic "CommonLabels" "getInstance_0" #[]) "NEXT") (JV.str " Step"))
    pure JV.null


def m_isValid_0 (this : JV) (jargs : Array JV) : JM JV := do
    try
        let mut l_command : JV := (<- JR.call (<- JR.callInherited this "AddFileValidationView" "getRequestHashMap_0" #[]) "get_1" #[(<- JR.getStatic "GLOBALS2" "ADMINCOMMAND")])
        if JR.truth (<- JR.cor (<- JR.call (<- JR.callStatic "StringValidationUtil" "getInstance_0" #[]) "isEmpty_1" #[l_command]) (do pure ((<- JR.cand (<- JR.ne (<- JR.call l_command "compareTo_1" #[(<- JR.getStatic "AddFileValidationView" "ADDPRODUCT")]) (JV.int 0)) (do pure (<- JR.ne (<- JR.call l_command "compareTo_1" #[(<- JR.getStatic "AddFileValidationView" "NEXTSTEP")]) (JV.int 0))))))) then
            if JR.truth (<- JR.call (<- JR.getStatic "LogConfigTypes" "LOGGING") "contains_1" #[(<- JR.getField (<- JR.callStatic "LogConfigTypeFactory" "getInstance_0" #[]) "VIEW")]) then
                let mut l_stringBuffer : JV := (<- JR.new "StringMaker" #[])
                let _ := (<- JR.call l_stringBuffer "append_1" #[(JV.str "Invalid AdminCommand: ")])
                let _ := (<- JR.call l_stringBuffer "append_1" #[l_command])
                let _ := (<- JR.call l_stringBuffer "append_1" #[(JV.str " must be: ")])
                let _ := (<- JR.call l_stringBuffer "append_1" #[(<- JR.getStatic "AddFileValidationView" "ADDPRODUCT")])
                let _ := (<- JR.call l_stringBuffer "append_1" #[(JV.str " or ")])
                let _ := (<- JR.call l_stringBuffer "append_1" #[(<- JR.getStatic "AddFileValidationView" "NEXTSTEP")])
                let _ := (<- JR.call (<- JR.getField this "logUtil_AddFileValidationView") "putF_3" #[(<- JR.call l_stringBuffer "toString_0" #[]), this, (<- JR.getField (<- JR.getInherited this "AddFileValidationView" "commonStrings") "IS_VALID")])
                pure ()
            return (JV.bool false)
        let mut l_basicItemValidation : JV := (<- JR.new "BasicItemValidation" #[(<- JR.getInherited this "AddFileValidationView" "itemInterface")])
        if JR.truth (<- JR.eq (<- JR.call l_basicItemValidation "isValid_0" #[]) (JV.bool false)) then
            if JR.truth (<- JR.call (<- JR.getStatic "LogConfigTypes" "LOGGING") "contains_1" #[(<- JR.getField (<- JR.callStatic "LogConfigTypeFactory" "getInstance_0" #[]) "VIEW")]) then
                let _ := (<- JR.call (<- JR.getField this "logUtil_AddFileValidationView") "putF_3" #[(<- JR.call l_basicItemValidation "validationInfo_0" #[]), this, (<- JR.getField (<- JR.getInherited this "AddFileValidationView" "commonStrings") "IS_VALID")])
                pure ()
            return (JV.bool false)
        let mut l_storeFrontInterface : JV := (<- JR.callStatic "StoreFrontFactory" "getInstance_1" #[(<- JR.call (<- JR.callInherited this "AddFileValidationView" "getWeblisketSession_0" #[]) "getStoreName_0" #[])])
        let _ := (<- JR.call (<- JR.getInherited this "AddFileValidationView" "itemInterface") "setCategory_1" #[(<- JR.concat (<- JR.call l_storeFrontInterface "getCategoryPath_0" #[]) (<- JR.call (<- JR.getInherited this "AddFileValidationView" "itemInterface") "getCategory_0" #[]))])
        let mut l_fullCategory : JV := (<- JR.call (<- JR.call (<- JR.call (<- JR.call (<- JR.new "StringMaker" #[]) "append_1" #[(<- JR.callStatic "URLGLOBALS" "getWebappPath_0" #[])]) "append_1" #[(<- JR.call l_storeFrontInterface "getCurrentHostNamePath_0" #[])]) "append_1" #[(<- JR.call (<- JR.getInherited this "AddFileValidationView" "itemInterface") "getCategory_0" #[])]) "toString_0" #[])
        let mut l_categoryFile : JV := (<- JR.callStatic "AbFile" "createAbFile_1" #[l_fullCategory])
        if JR.truth (JR.not (<- JR.call l_categoryFile "isDirectory_0" #[])) then
            if JR.truth (<- JR.call (<- JR.getStatic "LogConfigTypes" "LOGGING") "contains_1" #[(<- JR.getField (<- JR.callStatic "LogConfigTypeFactory" "getInstance_0" #[]) "VIEW")]) then
                let _ := (<- JR.call (<- JR.getField this "logUtil_AddFileValidationView") "putF_3" #[(<- JR.concat (JV.str "Category Does Not Exist: ") l_fullCategory), this, (<- JR.getField (<- JR.getInherited this "AddFileValidationView" "commonStrings") "IS_VALID")])
                pure ()
            return (JV.bool false)
        if JR.truth (<- JR.ne (<- JR.call (<- JR.call (<- JR.callStatic "InventoryEntityFactory" "getInstance_0" #[]) "getInventoryEntityInstance_0" #[]) "getItem_1" #[(<- JR.call (<- JR.getInherited this "AddFileValidationView" "itemInterface") "getId_0" #[])]) JV.null) then
            if JR.truth (<- JR.call (<- JR.getStatic "LogConfigTypes" "LOGGING") "contains_1" #[(<- JR.getField (<- JR.callStatic "LogConfigTypeFactory" "getInstance_0" #[]) "VIEW")]) then
                let _ := (<- JR.call (<- JR.getField this "logUtil_AddFileValidationView") "putF_3" #[(JV.str "Item Already Exists"), this, (<- JR.getField (<- JR.getInherited this "AddFileValidationView" "commonStrings") "IS_VALID")])
                pure ()
            return (JV.bool false)
        let mut l_imageFileItemObject : JV := (<- JR.call (<- JR.callInherited this "AddFileValidationView" "getRequestHashMap_0" #[]) "get_1" #[(<- JR.getField (<- JR.getField this "basicItemData_AddFileValidationView") "IMAGE")])
        if JR.truth (<- JR.call (<- JR.callStatic "HttpFileUploadUtil" "getInstance_0" #[]) "isValid_1" #[l_imageFileItemObject]) then
            let mut l_fileItem : JV := l_imageFileItemObject
            let mut l_fileName : JV := (<- JR.call l_fileItem "getName_0" #[])
            let mut l_size : JV := (JR.asJ (<- JR.call l_fileItem "getSize_0" #[]))
            let _ := (<- JR.callStatic "HttpFileUploadUtil" "log_1" #[l_fileItem])
            if JR.truth (<- JR.eq (<- JR.call this "isValid_2" #[l_fileName, l_size]) (JV.bool false)) then
                return (JV.bool false)
            pure ()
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
        if JR.truth (<- JR.cor (<- JR.call (<- JR.callStatic "StringValidationUtil" "getInstance_0" #[]) "isEmpty_1" #[l_command]) (do pure ((<- JR.cand (<- JR.ne (<- JR.call l_command "compareTo_1" #[(<- JR.getStatic "AddFileValidationView" "ADDPRODUCT")]) (JV.int 0)) (do pure (<- JR.ne (<- JR.call l_command "compareTo_1" #[(<- JR.getStatic "AddFileValidationView" "NEXTSTEP")]) (JV.int 0))))))) then
            return (<- JR.getField (<- JR.callStatic "StringUtil" "getInstance_0" #[]) "EMPTY_STRING")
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
            let _ := (<- JR.call l_stringBuffer "append_1" #[(JV.str " does not exist.<br />")])
            pure ()
        try
            if JR.truth (<- JR.ne (<- JR.call (<- JR.call (<- JR.callStatic "InventoryEntityFactory" "getInstance_0" #[]) "getInventoryEntityInstance_0" #[]) "getItem_1" #[(<- JR.call (<- JR.getInherited this "AddFileValidationView" "itemInterface") "getId_0" #[])]) JV.null) then
                let _ := (<- JR.call l_stringBuffer "append_1" #[(JV.str "Id is already in use. Refresh the page for a valid id.<br/>")])
                pure ()
            pure ()
        catch jex2 =>
            if (<- JR.isInstanceOfAny jex2 #["MoneyException"]) then
                let mut l_e : JV := jex2
                if JR.truth (<- JR.call (<- JR.getStatic "LogConfigTypes" "LOGGING") "contains_1" #[(<- JR.getField (<- JR.callStatic "LogConfigTypeFactory" "getInstance_0" #[]) "VIEW")]) then
                    let _ := (<- JR.call (<- JR.getField this "logUtil_AddFileValidationView") "putF_3" #[(JV.str "Existing Item With MoneyException"), this, (JV.str "validationInfo()")])
                    pure ()
                pure ()
            else
                throw jex2
        let mut l_anyType : JV := (<- JR.call (<- JR.callInherited this "AddFileValidationView" "getRequestHashMap_0" #[]) "get_1" #[(<- JR.getField (<- JR.getField this "basicItemData_AddFileValidationView") "IMAGE")])
        if JR.truth (<- JR.call (<- JR.callStatic "HttpFileUploadUtil" "getInstance_0" #[]) "isValid_1" #[l_anyType]) then
            let mut l_fileItem : JV := l_anyType
            let mut l_fileName : JV := (<- JR.call l_fileItem "getName_0" #[])
            let mut l_fileItemFieldName : JV := (<- JR.call l_fileItem "getFieldName_0" #[])
            let mut l_size : JV := (JR.asJ (<- JR.call l_fileItem "getSize_0" #[]))
            let _ := (<- JR.call this "validationInfo_4" #[l_stringBuffer, l_fileName, l_fileItemFieldName, l_size])
            pure ()
        return (<- JR.call l_stringBuffer "toString_0" #[])
    catch jex1 =>
        if (<- JR.isInstanceOfAny jex1 #["Exception"]) then
            let mut l_e : JV := jex1
            if JR.truth (<- JR.call (<- JR.getStatic "LogConfigTypes" "LOGGING") "contains_1" #[(<- JR.getField (<- JR.callStatic "LogConfigTypeFactory" "getInstance_0" #[]) "VIEWERROR")]) then
                let _ := (<- JR.call (<- JR.getField this "logUtil_AddFileValidationView") "put_4" #[(JV.str "Failed to generate validation error info"), this, (JV.str "validationInfo()"), l_e])
                pure ()
            return (JV.str "Error Getting Validation Info")
        else
            throw jex1
    pure JV.null


def m_isValid_2 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_fileName : JV := (JR.arg jargs 0)
    let mut l_size : JV := (JR.asJ (JR.arg jargs 1))
    let mut l_fileData : JV := (<- JR.callStatic "FileData" "getInstance_0" #[])
    if JR.truth (<- JR.gt l_size (JR.toJ (<- JR.getField l_fileData "MINIMAGEFILESIZE"))) then
        if JR.truth (<- JR.lt l_size (JR.toJ (<- JR.getField l_fileData "MAXIMAGEFILESIZE"))) then
            if JR.truth (JR.not (<- JR.call (<- JR.callStatic "StringValidationUtil" "getInstance_0" #[]) "isValidRequired_3" #[l_fileName, (<- JR.getField l_fileData "MINLEN"), (<- JR.getField l_fileData "MAXLEN")])) then
                return (JV.bool false)
            else
                let mut l_pathData : JV := (<- JR.callStatic "AbPathData" "getInstance_0" #[])
                let mut l_extension : JV := (<- JR.call l_pathData "getExtension_1" #[l_fileName])
                let mut l_uploadMedia : JV := (<- JR.callStatic "UploadMediaSingleton" "getInstance_0" #[])
                if JR.truth (<- JR.cand (JR.not (<- JR.call l_uploadMedia "isWriterSupported_1" #[l_extension])) (do pure (JR.not (<- JR.call l_uploadMedia "isReaderSupported_1" #[l_extension])))) then
                    return (JV.bool false)
                pure ()
            pure ()
        else
            if JR.truth (<- JR.call (<- JR.getStatic "LogConfigTypes" "LOGGING") "contains_1" #[(<- JR.getField (<- JR.callStatic "LogConfigTypeFactory" "getInstance_0" #[]) "VIEW")]) then
                let mut l_stringBuffer : JV := (<- JR.new "StringMaker" #[])
                let _ := (<- JR.call l_stringBuffer "append_1" #[(JV.str "File Size To Large: ")])
                let _ := (<- JR.call l_stringBuffer "appendlong_1" #[l_size])
                let _ := (<- JR.call l_stringBuffer "append_1" #[(JV.str ">")])
                let _ := (<- JR.call l_stringBuffer "appendint_1" #[(<- JR.getField l_fileData "MAXIMAGEFILESIZE")])
                let _ := (<- JR.call (<- JR.getField this "logUtil_AddFileValidationView") "putF_3" #[(<- JR.call l_stringBuffer "toString_0" #[]), this, (<- JR.getField (<- JR.getInherited this "AddFileValidationView" "commonStrings") "IS_VALID")])
                pure ()
            return (JV.bool false)
        let _ := (<- JR.callInherited this "AddFileValidationView" "processImageFiles_0" #[])
        pure ()
    else
        if JR.truth (<- JR.call (<- JR.getStatic "LogConfigTypes" "LOGGING") "contains_1" #[(<- JR.getField (<- JR.callStatic "LogConfigTypeFactory" "getInstance_0" #[]) "VIEW")]) then
            let mut l_stringBuffer : JV := (<- JR.new "StringMaker" #[])
            let _ := (<- JR.call l_stringBuffer "append_1" #[(JV.str "File Size To Small: ")])
            let _ := (<- JR.call l_stringBuffer "appendlong_1" #[l_size])
            let _ := (<- JR.call l_stringBuffer "append_1" #[(JV.str ">")])
            let _ := (<- JR.call l_stringBuffer "appendint_1" #[(<- JR.getField l_fileData "MINIMAGEFILESIZE")])
            let _ := (<- JR.call (<- JR.getField this "logUtil_AddFileValidationView") "putF_3" #[(<- JR.call l_stringBuffer "toString_0" #[]), this, (<- JR.getField (<- JR.getInherited this "AddFileValidationView" "commonStrings") "IS_VALID")])
            pure ()
        return (JV.bool false)
    return (JV.bool true)


def m_validationInfo_4 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_stringBuffer : JV := (JR.arg jargs 0)
    let mut l_fileName : JV := (JR.arg jargs 1)
    let mut l_fileItemFieldName : JV := (JR.arg jargs 2)
    let mut l_size : JV := (JR.asJ (JR.arg jargs 3))
    let mut l_fileData : JV := (<- JR.callStatic "FileData" "getInstance_0" #[])
    if JR.truth (<- JR.gt l_size (JR.toJ (<- JR.getField l_fileData "MINIMAGEFILESIZE"))) then
        if JR.truth (<- JR.eq (<- JR.call l_fileItemFieldName "compareTo_1" #[(<- JR.getField (<- JR.getField this "basicItemData_AddFileValidationView") "IMAGE")]) (JV.int 0)) then
            if JR.truth (<- JR.lt l_size (JR.toJ (<- JR.getField l_fileData "MAXIMAGEFILESIZE"))) then
                if JR.truth (JR.not (<- JR.call (<- JR.callStatic "StringValidationUtil" "getInstance_0" #[]) "isValidRequired_3" #[l_fileName, (<- JR.getField l_fileData "MINLEN"), (<- JR.getField l_fileData "MAXLEN")])) then
                    let _ := (<- JR.call l_stringBuffer "append_1" #[(JV.str "FileName must be >")])
                    let _ := (<- JR.call l_stringBuffer "appendint_1" #[(<- JR.getField l_fileData "MINLEN")])
                    let _ := (<- JR.call l_stringBuffer "append_1" #[(JV.str " and <")])
                    let _ := (<- JR.call l_stringBuffer "appendint_1" #[(<- JR.getField l_fileData "MAXLEN")])
                    let _ := (<- JR.call l_stringBuffer "append_1" #[(JV.str "<br/>")])
                    pure ()
                else
                    let mut l_pathData : JV := (<- JR.callStatic "AbPathData" "getInstance_0" #[])
                    let mut l_extension : JV := (<- JR.call l_pathData "getExtension_1" #[l_fileName])
                    let mut l_uploadMedia : JV := (<- JR.callStatic "UploadMediaSingleton" "getInstance_0" #[])
                    if JR.truth (<- JR.cand (JR.not (<- JR.call l_uploadMedia "isWriterSupported_1" #[l_extension])) (do pure (JR.not (<- JR.call l_uploadMedia "isReaderSupported_1" #[l_extension])))) then
                        let _ := (<- JR.call l_stringBuffer "append_1" #[(JV.str "Image type: ")])
                        let _ := (<- JR.call l_stringBuffer "append_1" #[l_extension])
                        let _ := (<- JR.call l_stringBuffer "append_1" #[(JV.str " not supported.<br />")])
                        pure ()
                    pure ()
                pure ()
            else
                let _ := (<- JR.call l_stringBuffer "append_1" #[(JV.str "Image File Is To Large. ")])
                let _ := (<- JR.call l_stringBuffer "appendint_1" #[(<- JR.getField l_fileData "MINIMAGEFILESIZE")])
                let _ := (<- JR.call l_stringBuffer "append_1" #[(JV.str " < > ")])
                let _ := (<- JR.call l_stringBuffer "appendint_1" #[(<- JR.getField l_fileData "MAXIMAGEFILESIZE")])
                let _ := (<- JR.call l_stringBuffer "append_1" #[(JV.str "<br/>")])
                pure ()
            pure ()
        pure ()
    else
        let _ := (<- JR.call l_stringBuffer "append_1" #[(JV.str "Image File Is To Small. ")])
        let _ := (<- JR.call l_stringBuffer "appendint_1" #[(<- JR.getField l_fileData "MINIMAGEFILESIZE")])
        let _ := (<- JR.call l_stringBuffer "append_1" #[(JV.str " < > ")])
        let _ := (<- JR.call l_stringBuffer "appendint_1" #[(<- JR.getField l_fileData "MAXIMAGEFILESIZE")])
        let _ := (<- JR.call l_stringBuffer "append_1" #[(JV.str "<br/>")])
        pure ()
    pure JV.null


def m_getTransformInfoInterface_0 (this : JV) (jargs : Array JV) : JM JV := do
    return (<- JR.callSuper "InventoryItemView" this "getTransformInfoInterface_0" #[])


def jinit_1 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_transformInfoInterface : JV := (JR.arg jargs 0)
    let _ <- JR.superInit "InventoryItemView" this #[l_transformInfoInterface]
    let _ <- jfields this
    pure this

initialize JR.registerClass {
    name := "AddFileValidationView",
    javaName := "views.admin.inventory.AddFileValidationView",
    super := "InventoryItemView",
    interfaces := #["ValidationComponentInterface"],
    isInterface := false,
    fields := #[("logUtil_AddFileValidationView", JV.null), ("basicItemData_AddFileValidationView", JV.null)],
    statics := #[("ADDPRODUCT", (JV.str "Add Product")), ("NEXTSTEP", JV.null)],
    methods := #[
        ("isValid_0", #[], false, m_isValid_0), 
        ("toValidationInfoDoc_0", #[], false, m_toValidationInfoDoc_0), 
        ("toValidationInfoNode_1", #["Document"], false, m_toValidationInfoNode_1), 
        ("validationInfo_0", #[], false, m_validationInfo_0), 
        ("isValid_2", #["String", "long"], false, m_isValid_2), 
        ("validationInfo_4", #["StringMaker", "String", "String", "long"], false, m_validationInfo_4), 
        ("getTransformInfoInterface_0", #[], false, m_getTransformInfoInterface_0), 
        ("jinit_1", #["TransformInfoInterface"], false, jinit_1)],
    fieldInit := jfields,
    clinit := jclinit }

end jclass_AddFileValidationView


