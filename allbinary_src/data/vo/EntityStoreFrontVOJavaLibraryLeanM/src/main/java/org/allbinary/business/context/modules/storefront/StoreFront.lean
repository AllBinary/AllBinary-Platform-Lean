-- Generated Code Do Not Modify
-- package org.allbinary.business.context.modules.storefront
import AllBinaryJava
set_option linter.unusedVariables false
set_option maxHeartbeats 0
set_option maxRecDepth 20000


namespace jclass_StoreFront

def jfields (this : JV) : JM JV := do
    JR.setField this "logUtil" (<- JR.callStatic "LogUtil" "getInstance_0" #[])
    JR.setField this "commonStrings" (<- JR.callStatic "CommonStrings" "getInstance_0" #[])
    JR.setField this "directory" (<- JR.callStatic "Directory" "getInstance_0" #[])
    JR.setField this "stringUtil" (<- JR.callStatic "StringUtil" "getInstance_0" #[])
    JR.setField this "abPathUtil" (<- JR.callStatic "AbPathUtil" "getInstance_0" #[])
    JR.setField this "name" (<- JR.getField (<- JR.getField this "stringUtil") "EMPTY_STRING")
    JR.setField this "basketName" (<- JR.getField (<- JR.getField this "stringUtil") "EMPTY_STRING")
    JR.setField this "homeHostName" (<- JR.getField (<- JR.getField this "stringUtil") "EMPTY_STRING")
    JR.setField this "homeHostNamePath" (<- JR.getField (<- JR.getField this "abPathUtil") "NO_ABPATH")
    JR.setField this "hostName" (<- JR.getField (<- JR.getField this "stringUtil") "EMPTY_STRING")
    JR.setField this "hostNamePath" (<- JR.getField (<- JR.getField this "abPathUtil") "NO_ABPATH")
    JR.setField this "testHomeHostName" (<- JR.getField (<- JR.getField this "stringUtil") "EMPTY_STRING")
    JR.setField this "testHomeHostNamePath" (<- JR.getField (<- JR.getField this "abPathUtil") "NO_ABPATH")
    JR.setField this "testHostName" (<- JR.getField (<- JR.getField this "stringUtil") "EMPTY_STRING")
    JR.setField this "testHostNamePath" (<- JR.getField (<- JR.getField this "abPathUtil") "NO_ABPATH")
    JR.setField this "imagePath" (<- JR.getField (<- JR.getField this "abPathUtil") "NO_ABPATH")
    JR.setField this "staticPath" (<- JR.getField (<- JR.getField this "abPathUtil") "NO_ABPATH")
    JR.setField this "categoryPath" (<- JR.getField (<- JR.getField this "abPathUtil") "NO_ABPATH")
    JR.setField this "inventoryControl" (<- JR.getField (<- JR.getField this "stringUtil") "EMPTY_STRING")
    JR.setField this "subStores" (<- JR.getField (<- JR.getField this "stringUtil") "EMPTY_STRING")
    JR.setField this "tagLocation" (<- JR.getField (<- JR.getField this "stringUtil") "EMPTY_STRING")
    JR.setField this "packageLocation" (<- JR.getField (<- JR.getField this "stringUtil") "EMPTY_STRING")
    JR.setField this "ftp" (<- JR.getField (<- JR.getField this "stringUtil") "EMPTY_STRING")
    JR.setField this "ftpPath" (<- JR.getField (<- JR.getField this "abPathUtil") "NO_ABPATH")
    JR.setField this "ftpUserName" (<- JR.getField (<- JR.getField this "stringUtil") "EMPTY_STRING")
    JR.setField this "ftpPassword" (<- JR.getField (<- JR.getField this "stringUtil") "EMPTY_STRING")
    JR.setField this "testFtp" (<- JR.getField (<- JR.getField this "stringUtil") "EMPTY_STRING")
    JR.setField this "testFtpPath" (<- JR.getField (<- JR.getField this "abPathUtil") "NO_ABPATH")
    JR.setField this "testFtpUserName" (<- JR.getField (<- JR.getField this "stringUtil") "EMPTY_STRING")
    JR.setField this "testFtpPassword" (<- JR.getField (<- JR.getField this "stringUtil") "EMPTY_STRING")
    JR.setField this "timeCreated" (<- JR.getField (<- JR.getField this "stringUtil") "EMPTY_STRING")
    JR.setField this "lastModified" (<- JR.getField (<- JR.getField this "stringUtil") "EMPTY_STRING")
    JR.setField this "MINCHAR" (JR.asI (JV.int 0))
    JR.setField this "MINSTORENAMELENGTH" (JR.asI (JV.int 1))
    JR.setField this "MAXCHAR" (JR.asI (JV.int 255))
    JR.setField this "EMPTY_STRING" (<- JR.getField (<- JR.callStatic "StringUtil" "getInstance_0" #[]) "EMPTY_STRING")
    JR.setField this "ONE_EMPTY_STRING_ARRAY" (<- JR.getField (<- JR.callStatic "StringUtil" "getInstance_0" #[]) "ONE_EMPTY_STRING_ARRAY")
    pure JV.null

def jclinit : JM JV := do
    JR.setStatic "StoreFront" "RESOURCES" (<- JR.concat (JV.str " Resources") (<- JR.getField (<- JR.callStatic "AbPathData" "getInstance_0" #[]) "SEPARATOR"))
    pure JV.null


def m_isColumn_1 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_columnName : JV := (JR.arg jargs 0)
    if JR.truth (<- JR.cor (<- JR.eq (<- JR.call l_columnName "compareTo_1" #[(<- JR.getField (<- JR.callStatic "StoreFrontData" "getInstance_0" #[]) "NAME")]) (JV.int 0)) (do pure (<- JR.eq (<- JR.call l_columnName "compareTo_1" #[(<- JR.getStatic "UserData" "MAINEMAIL")]) (JV.int 0)))) then
        return (JV.bool true)
    else
        return (JV.bool false)
    pure JV.null


def m_createPath_2 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_key : JV := (JR.arg jargs 0)
    let mut l_hashMap : JV := (JR.arg jargs 1)
    return (<- JR.new "AbPath" #[(<- JR.call this "create_3" #[(<- JR.getField this "EMPTY_STRING"), l_key, l_hashMap]), (<- JR.getField (<- JR.callStatic "StringUtil" "getInstance_0" #[]) "EMPTY_STRING")])


def m_createPath_3 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_append : JV := (JR.arg jargs 0)
    let mut l_key : JV := (JR.arg jargs 1)
    let mut l_hashMap : JV := (JR.arg jargs 2)
    return (<- JR.new "AbPath" #[(<- JR.call this "create_3" #[l_append, l_key, l_hashMap]), (<- JR.getField (<- JR.callStatic "StringUtil" "getInstance_0" #[]) "EMPTY_STRING")])


def m_get_2 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_key : JV := (JR.arg jargs 0)
    let mut l_hashMap : JV := (JR.arg jargs 1)
    return (<- JR.call this "create_3" #[(<- JR.getField this "EMPTY_STRING"), l_key, l_hashMap])


def m_create_3 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_append : JV := (JR.arg jargs 0)
    let mut l_key : JV := (JR.arg jargs 1)
    let mut l_hashMap : JV := (JR.arg jargs 2)
    let mut l_path : JV := (<- JR.call l_hashMap "get_1" #[l_key])
    if JR.truth (<- JR.call (<- JR.callStatic "StringValidationUtil" "getInstance_0" #[]) "isEmpty_1" #[l_path]) then
        return (<- JR.getField this "EMPTY_STRING")
    else
        if JR.truth (<- JR.call this "isColumn_1" #[l_path]) then
            return (<- JR.concat (<- JR.call l_hashMap "get_1" #[l_path]) l_append)
        else
            return l_path
        pure ()
    pure JV.null


def m_getFormData_1 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_storeHashMap : JV := (JR.arg jargs 0)
    let mut l_storeFrontData : JV := (<- JR.callStatic "StoreFrontData" "getInstance_0" #[])
    JR.setField this "name" (<- JR.call l_storeHashMap "get_1" #[(<- JR.getField l_storeFrontData "NAME")])
    JR.setField this "basketName" (<- JR.call l_storeHashMap "get_1" #[(<- JR.getField l_storeFrontData "NAME")])
    JR.setField this "homeHostName" (<- JR.call l_storeHashMap "get_1" #[(<- JR.getField l_storeFrontData "HOMEHOSTNAME")])
    JR.setField this "homeHostNamePath" (<- JR.call this "createPath_2" #[(<- JR.getField l_storeFrontData "HOMEHOSTNAMEPATH"), l_storeHashMap])
    JR.setField this "hostName" (<- JR.call l_storeHashMap "get_1" #[(<- JR.getField l_storeFrontData "HOSTNAME")])
    JR.setField this "hostNamePath" (<- JR.call this "createPath_2" #[(<- JR.getField l_storeFrontData "HOSTNAMEPATH"), l_storeHashMap])
    JR.setField this "testHomeHostName" (<- JR.call l_storeHashMap "get_1" #[(<- JR.getField l_storeFrontData "TESTHOMEHOSTNAME")])
    JR.setField this "testHomeHostNamePath" (<- JR.call this "createPath_2" #[(<- JR.getField l_storeFrontData "TESTHOMEHOSTNAMEPATH"), l_storeHashMap])
    JR.setField this "testHostName" (<- JR.call l_storeHashMap "get_1" #[(<- JR.getField l_storeFrontData "TESTHOSTNAME")])
    JR.setField this "testHostNamePath" (<- JR.call this "createPath_2" #[(<- JR.getField l_storeFrontData "TESTHOSTNAMEPATH"), l_storeHashMap])
    JR.setField this "imagePath" (<- JR.call this "createPath_3" #[(<- JR.getStatic "StoreFront" "RESOURCES"), (<- JR.getField l_storeFrontData "IMAGEPATH"), l_storeHashMap])
    JR.setField this "staticPath" (<- JR.call this "createPath_3" #[(<- JR.concat (JV.str " Products") (<- JR.getField (<- JR.callStatic "AbPathData" "getInstance_0" #[]) "SEPARATOR")), (<- JR.getField l_storeFrontData "STATICPATH"), l_storeHashMap])
    JR.setField this "categoryPath" (<- JR.call this "createPath_3" #[(<- JR.getStatic "StoreFront" "RESOURCES"), (<- JR.getField l_storeFrontData "CATEGORYPATH"), l_storeHashMap])
    JR.setField this "inventoryControl" (<- JR.call l_storeHashMap "get_1" #[(<- JR.getField l_storeFrontData "INVENTORYCONTROL")])
    JR.setField this "subStores" (<- JR.call l_storeHashMap "get_1" #[(<- JR.getField l_storeFrontData "SUBSTORES")])
    JR.setField this "tagLocation" (<- JR.call l_storeHashMap "get_1" #[(<- JR.getField l_storeFrontData "TAGLOCATION")])
    JR.setField this "packageLocation" (<- JR.call l_storeHashMap "get_1" #[(<- JR.getField l_storeFrontData "PACKAGELOCATION")])
    JR.setField this "ftp" (<- JR.call l_storeHashMap "get_1" #[(<- JR.getField l_storeFrontData "FTP")])
    JR.setField this "ftpPath" (<- JR.call this "createPath_2" #[(<- JR.getField l_storeFrontData "FTPPATH"), l_storeHashMap])
    JR.setField this "ftpUserName" (<- JR.call l_storeHashMap "get_1" #[(<- JR.getField l_storeFrontData "FTPUSERNAME")])
    JR.setField this "ftpPassword" (<- JR.call l_storeHashMap "get_1" #[(<- JR.getField l_storeFrontData "FTPPASSWORD")])
    JR.setField this "testFtp" (<- JR.call l_storeHashMap "get_1" #[(<- JR.getField l_storeFrontData "TESTFTP")])
    JR.setField this "testFtpPath" (<- JR.call this "createPath_2" #[(<- JR.getField l_storeFrontData "TESTFTPPATH"), l_storeHashMap])
    JR.setField this "testFtpUserName" (<- JR.call l_storeHashMap "get_1" #[(<- JR.getField l_storeFrontData "TESTFTPUSERNAME")])
    JR.setField this "testFtpPassword" (<- JR.call l_storeHashMap "get_1" #[(<- JR.getField l_storeFrontData "TESTFTPPASSWORD")])
    JR.setField this "timeCreated" (<- JR.call l_storeHashMap "get_1" #[(<- JR.getField (<- JR.callStatic "EntryData" "getInstance_0" #[]) "TIMECREATED")])
    JR.setField this "lastModified" (<- JR.call l_storeHashMap "get_1" #[(<- JR.getField (<- JR.callStatic "EntryData" "getInstance_0" #[]) "LASTMODIFIED")])
    pure JV.null


def m_isNameValid_0 (this : JV) (jargs : Array JV) : JM JV := do
    if JR.truth (JR.not (<- JR.call (<- JR.callStatic "StringValidationUtil" "getInstance_0" #[]) "isValidRequired_3" #[(<- JR.getField this "name"), (<- JR.getField this "MINSTORENAMELENGTH"), (<- JR.getField this "MAXCHAR")])) then
        return (JV.bool false)
    else
        let mut l_isEscapedCharactersContained : JV := (JV.bool false)
        let mut l_storeNameEscaped : JV := (<- JR.callStatic "StringEscapeUtils" "escapeHtml3_1" #[(<- JR.getField this "name")])
        if JR.truth (<- JR.ne (<- JR.call (<- JR.getField this "name") "compareTo_1" #[l_storeNameEscaped]) (JV.int 0)) then
            l_isEscapedCharactersContained := (JV.bool true)
            pure ()
        let mut l_stringValidationUtil : JV := (<- JR.callStatic "StringValidationUtil" "getInstance_0" #[])
        let mut l_isSpacesContained : JV := (JV.bool false)
        if JR.truth (<- JR.call l_stringValidationUtil "containsSpaces_1" #[(<- JR.getField this "name")]) then
            l_isSpacesContained := (JV.bool true)
            pure ()
        if JR.truth (<- JR.cor l_isSpacesContained (do pure l_isEscapedCharactersContained)) then
            let mut l_hashMap : JV := (<- JR.callStatic "SpecialCharacterUtil" "getHashMap_0" #[])
            let _ := (<- JR.call l_hashMap "put_2" #[(<- JR.arrayOf "L" #[(<- JR.getField (<- JR.callStatic "CommonSeps" "getInstance_0" #[]) "SPACE")]), (<- JR.getField this "ONE_EMPTY_STRING_ARRAY")])
            JR.setField this "name" (<- JR.call (<- JR.new "Replace" #[l_hashMap]) "all_1" #[(<- JR.getField this "name")])
            pure ()
        pure ()
    return (JV.bool true)


def m_isValid_0 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_valid : JV := (JV.bool true)
    l_valid := (<- JR.call this "isNameValid_0" #[])
    let mut l_stringValidationUtil : JV := (<- JR.callStatic "StringValidationUtil" "getInstance_0" #[])
    if JR.truth (JR.not (<- JR.call l_stringValidationUtil "isValidRequired_3" #[(<- JR.getField this "basketName"), (<- JR.getField this "MINCHAR"), (<- JR.getField this "MAXCHAR")])) then
        l_valid := (JV.bool false)
        pure ()
    if JR.truth (JR.not (<- JR.call l_stringValidationUtil "isValidRequired_3" #[(<- JR.getField this "homeHostName"), (<- JR.getField this "MINCHAR"), (<- JR.getField this "MAXCHAR")])) then
        l_valid := (JV.bool false)
        pure ()
    if JR.truth (JR.not (<- JR.call l_stringValidationUtil "isValidNotRequired_3" #[(<- JR.call (<- JR.getField this "homeHostNamePath") "toString_0" #[]), (<- JR.getField this "MINCHAR"), (<- JR.getField this "MAXCHAR")])) then
        l_valid := (JV.bool false)
        pure ()
    if JR.truth (JR.not (<- JR.call l_stringValidationUtil "isValidRequired_3" #[(<- JR.getField this "hostName"), (<- JR.getField this "MINCHAR"), (<- JR.getField this "MAXCHAR")])) then
        l_valid := (JV.bool false)
        pure ()
    if JR.truth (JR.not (<- JR.call l_stringValidationUtil "isValidRequired_3" #[(<- JR.call (<- JR.getField this "hostNamePath") "toString_0" #[]), (<- JR.getField this "MINCHAR"), (<- JR.getField this "MAXCHAR")])) then
        l_valid := (JV.bool false)
        pure ()
    if JR.truth (JR.not (<- JR.call l_stringValidationUtil "isValidNotRequired_3" #[(<- JR.getField this "testHomeHostName"), (<- JR.getField this "MINCHAR"), (<- JR.getField this "MAXCHAR")])) then
        l_valid := (JV.bool false)
        pure ()
    if JR.truth (JR.not (<- JR.call l_stringValidationUtil "isValidNotRequired_3" #[(<- JR.call (<- JR.getField this "testHomeHostNamePath") "toString_0" #[]), (<- JR.getField this "MINCHAR"), (<- JR.getField this "MAXCHAR")])) then
        l_valid := (JV.bool false)
        pure ()
    if JR.truth (JR.not (<- JR.call l_stringValidationUtil "isValidNotRequired_3" #[(<- JR.getField this "testHostName"), (<- JR.getField this "MINCHAR"), (<- JR.getField this "MAXCHAR")])) then
        l_valid := (JV.bool false)
        pure ()
    if JR.truth (JR.not (<- JR.call l_stringValidationUtil "isValidNotRequired_3" #[(<- JR.call (<- JR.getField this "testHostNamePath") "toString_0" #[]), (<- JR.getField this "MINCHAR"), (<- JR.getField this "MAXCHAR")])) then
        l_valid := (JV.bool false)
        pure ()
    if JR.truth (JR.not (<- JR.call l_stringValidationUtil "isValidRequired_3" #[(<- JR.call (<- JR.getField this "imagePath") "toString_0" #[]), (<- JR.getField this "MINCHAR"), (<- JR.getField this "MAXCHAR")])) then
        l_valid := (JV.bool false)
        pure ()
    if JR.truth (JR.not (<- JR.call l_stringValidationUtil "isValidRequired_3" #[(<- JR.call (<- JR.getField this "staticPath") "toString_0" #[]), (<- JR.getField this "MINCHAR"), (<- JR.getField this "MAXCHAR")])) then
        l_valid := (JV.bool false)
        pure ()
    if JR.truth (JR.not (<- JR.call l_stringValidationUtil "isValidRequired_3" #[(<- JR.call (<- JR.getField this "categoryPath") "toString_0" #[]), (<- JR.getField this "MINCHAR"), (<- JR.getField this "MAXCHAR")])) then
        l_valid := (JV.bool false)
        pure ()
    if JR.truth (JR.not (<- JR.call l_stringValidationUtil "isValidRequired_3" #[(<- JR.getField this "inventoryControl"), (<- JR.getField this "MINCHAR"), (<- JR.getField this "MAXCHAR")])) then
        l_valid := (JV.bool false)
        pure ()
    if JR.truth (JR.not (<- JR.call l_stringValidationUtil "isValidNotRequired_3" #[(<- JR.getField this "subStores"), (<- JR.getField this "MINCHAR"), (<- JR.getField this "MAXCHAR")])) then
        l_valid := (JV.bool false)
        pure ()
    if JR.truth (JR.not (<- JR.call l_stringValidationUtil "isValidNotRequired_3" #[(<- JR.getField this "tagLocation"), (<- JR.getField this "MINCHAR"), (<- JR.getField this "MAXCHAR")])) then
        l_valid := (JV.bool false)
        pure ()
    if JR.truth (JR.not (<- JR.call l_stringValidationUtil "isValidRequired_3" #[(<- JR.getField this "packageLocation"), (<- JR.getField this "MINCHAR"), (<- JR.getField this "MAXCHAR")])) then
        l_valid := (JV.bool false)
        pure ()
    if JR.truth (JR.not (<- JR.call l_stringValidationUtil "isValidNotRequired_3" #[(<- JR.getField this "ftp"), (<- JR.getField this "MINCHAR"), (<- JR.getField this "MAXCHAR")])) then
        l_valid := (JV.bool false)
        pure ()
    if JR.truth (JR.not (<- JR.call l_stringValidationUtil "isValidNotRequired_3" #[(<- JR.call (<- JR.getField this "ftpPath") "toString_0" #[]), (<- JR.getField this "MINCHAR"), (<- JR.getField this "MAXCHAR")])) then
        l_valid := (JV.bool false)
        pure ()
    if JR.truth (JR.not (<- JR.call l_stringValidationUtil "isValidNotRequired_3" #[(<- JR.getField this "ftpUserName"), (<- JR.getField this "MINCHAR"), (<- JR.getField this "MAXCHAR")])) then
        l_valid := (JV.bool false)
        pure ()
    if JR.truth (JR.not (<- JR.call l_stringValidationUtil "isValidNotRequired_3" #[(<- JR.getField this "ftpPassword"), (<- JR.getField this "MINCHAR"), (<- JR.getField this "MAXCHAR")])) then
        l_valid := (JV.bool false)
        pure ()
    if JR.truth (JR.not (<- JR.call l_stringValidationUtil "isValidNotRequired_3" #[(<- JR.getField this "testFtp"), (<- JR.getField this "MINCHAR"), (<- JR.getField this "MAXCHAR")])) then
        l_valid := (JV.bool false)
        pure ()
    if JR.truth (JR.not (<- JR.call l_stringValidationUtil "isValidNotRequired_3" #[(<- JR.call (<- JR.getField this "testFtpPath") "toString_0" #[]), (<- JR.getField this "MINCHAR"), (<- JR.getField this "MAXCHAR")])) then
        l_valid := (JV.bool false)
        pure ()
    if JR.truth (JR.not (<- JR.call l_stringValidationUtil "isValidNotRequired_3" #[(<- JR.getField this "testFtpUserName"), (<- JR.getField this "MINCHAR"), (<- JR.getField this "MAXCHAR")])) then
        l_valid := (JV.bool false)
        pure ()
    if JR.truth (JR.not (<- JR.call l_stringValidationUtil "isValidNotRequired_3" #[(<- JR.getField this "testFtpPassword"), (<- JR.getField this "MINCHAR"), (<- JR.getField this "MAXCHAR")])) then
        l_valid := (JV.bool false)
        pure ()
    if JR.truth (<- JR.eq (<- JR.call l_valid "booleanValue_0" #[]) (JV.bool true)) then
        return (JV.bool true)
    else
        return (JV.bool false)
    pure JV.null


def m_nameValidationInfo_0 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_stringValidationUtil : JV := (<- JR.callStatic "StringValidationUtil" "getInstance_0" #[])
    if JR.truth (JR.not (<- JR.call l_stringValidationUtil "isValidRequired_3" #[(<- JR.getField this "name"), (<- JR.getField this "MINCHAR"), (<- JR.getField this "MAXCHAR")])) then
        let mut l_stringBuffer : JV := (<- JR.new "StringMaker" #[])
        let _ := (<- JR.call l_stringBuffer "append_1" #[(JV.str "Name is invalid. Must be < ")])
        let _ := (<- JR.call l_stringBuffer "appendint_1" #[(<- JR.getField this "MAXCHAR")])
        let _ := (<- JR.call l_stringBuffer "append_1" #[(JV.str " and > 0 characters.<br>")])
        return (<- JR.call l_stringBuffer "toString_0" #[])
    return (<- JR.getField this "EMPTY_STRING")


def m_validationInfo_0 (this : JV) (jargs : Array JV) : JM JV := do
    try
        let mut l_stringValidationUtil : JV := (<- JR.callStatic "StringValidationUtil" "getInstance_0" #[])
        let mut l_stringBuffer : JV := (<- JR.new "StringMaker" #[])
        let _ := (<- JR.call l_stringBuffer "append_1" #[(<- JR.call this "nameValidationInfo_0" #[])])
        if JR.truth (JR.not (<- JR.call l_stringValidationUtil "isValidRequired_3" #[(<- JR.getField this "basketName"), (<- JR.getField this "MINCHAR"), (<- JR.getField this "MAXCHAR")])) then
            let _ := (<- JR.call l_stringBuffer "append_1" #[(JV.str "Basket name is invalid. Must be < ")])
            let _ := (<- JR.call l_stringBuffer "appendint_1" #[(<- JR.getField this "MAXCHAR")])
            let _ := (<- JR.call l_stringBuffer "append_1" #[(JV.str " and > 0 characters.<br>")])
            pure ()
        if JR.truth (JR.not (<- JR.call l_stringValidationUtil "isValidRequired_3" #[(<- JR.getField this "homeHostName"), (<- JR.getField this "MINCHAR"), (<- JR.getField this "MAXCHAR")])) then
            let _ := (<- JR.call l_stringBuffer "append_1" #[(JV.str "Home host name is invalid. Must be < ")])
            let _ := (<- JR.call l_stringBuffer "appendint_1" #[(<- JR.getField this "MAXCHAR")])
            let _ := (<- JR.call l_stringBuffer "append_1" #[(JV.str " and > 0 characters.<br>")])
            pure ()
        if JR.truth (JR.not (<- JR.call l_stringValidationUtil "isValidNotRequired_3" #[(<- JR.call (<- JR.getField this "homeHostNamePath") "toString_0" #[]), (<- JR.getField this "MINCHAR"), (<- JR.getField this "MAXCHAR")])) then
            let _ := (<- JR.call l_stringBuffer "append_1" #[(JV.str "Home host name path is invalid. Must be < ")])
            let _ := (<- JR.call l_stringBuffer "appendint_1" #[(<- JR.getField this "MAXCHAR")])
            let _ := (<- JR.call l_stringBuffer "append_1" #[(JV.str " and > 0 characters.<br>")])
            pure ()
        if JR.truth (JR.not (<- JR.call l_stringValidationUtil "isValidRequired_3" #[(<- JR.getField this "hostName"), (<- JR.getField this "MINCHAR"), (<- JR.getField this "MAXCHAR")])) then
            let _ := (<- JR.call l_stringBuffer "append_1" #[(JV.str "Host name is invalid. Must be < ")])
            let _ := (<- JR.call l_stringBuffer "appendint_1" #[(<- JR.getField this "MAXCHAR")])
            let _ := (<- JR.call l_stringBuffer "append_1" #[(JV.str " and > 0 characters.<br>")])
            pure ()
        if JR.truth (JR.not (<- JR.call l_stringValidationUtil "isValidRequired_3" #[(<- JR.call (<- JR.getField this "hostNamePath") "toString_0" #[]), (<- JR.getField this "MINCHAR"), (<- JR.getField this "MAXCHAR")])) then
            let _ := (<- JR.call l_stringBuffer "append_1" #[(JV.str "Host name path is invalid. Must be < ")])
            let _ := (<- JR.call l_stringBuffer "appendint_1" #[(<- JR.getField this "MAXCHAR")])
            let _ := (<- JR.call l_stringBuffer "append_1" #[(JV.str " and > 0 characters.<br>")])
            pure ()
        if JR.truth (JR.not (<- JR.call l_stringValidationUtil "isValidNotRequired_3" #[(<- JR.getField this "testHomeHostName"), (<- JR.getField this "MINCHAR"), (<- JR.getField this "MAXCHAR")])) then
            let _ := (<- JR.call l_stringBuffer "append_1" #[(<- JR.concat (<- JR.concat (JV.str "Test home host name is invalid. Must be < ") (<- JR.getField this "MAXCHAR")) (JV.str " and > 0 characters.<br>"))])
            pure ()
        if JR.truth (JR.not (<- JR.call l_stringValidationUtil "isValidNotRequired_3" #[(<- JR.call (<- JR.getField this "testHomeHostNamePath") "toString_0" #[]), (<- JR.getField this "MINCHAR"), (<- JR.getField this "MAXCHAR")])) then
            let _ := (<- JR.call l_stringBuffer "append_1" #[(<- JR.concat (<- JR.concat (JV.str "Test home host name path is invalid. Must be < ") (<- JR.getField this "MAXCHAR")) (JV.str " and > 0 characters.<br>"))])
            pure ()
        if JR.truth (JR.not (<- JR.call l_stringValidationUtil "isValidNotRequired_3" #[(<- JR.getField this "testHostName"), (<- JR.getField this "MINCHAR"), (<- JR.getField this "MAXCHAR")])) then
            let _ := (<- JR.call l_stringBuffer "append_1" #[(<- JR.concat (<- JR.concat (JV.str "Test host name is invalid. Must be < ") (<- JR.getField this "MAXCHAR")) (JV.str " and > 0 characters.<br>"))])
            pure ()
        if JR.truth (JR.not (<- JR.call l_stringValidationUtil "isValidNotRequired_3" #[(<- JR.call (<- JR.getField this "testHostNamePath") "toString_0" #[]), (<- JR.getField this "MINCHAR"), (<- JR.getField this "MAXCHAR")])) then
            let _ := (<- JR.call l_stringBuffer "append_1" #[(<- JR.concat (<- JR.concat (JV.str "Test host name path is invalid. Must be < ") (<- JR.getField this "MAXCHAR")) (JV.str " and > 0 characters.<br>"))])
            pure ()
        if JR.truth (JR.not (<- JR.call l_stringValidationUtil "isValidRequired_3" #[(<- JR.call (<- JR.getField this "imagePath") "toString_0" #[]), (<- JR.getField this "MINCHAR"), (<- JR.getField this "MAXCHAR")])) then
            let _ := (<- JR.call l_stringBuffer "append_1" #[(<- JR.concat (<- JR.concat (JV.str "Image path is invalid. Must be < ") (<- JR.getField this "MAXCHAR")) (JV.str " and > 0 characters.<br>"))])
            pure ()
        if JR.truth (JR.not (<- JR.call l_stringValidationUtil "isValidRequired_3" #[(<- JR.call (<- JR.getField this "staticPath") "toString_0" #[]), (<- JR.getField this "MINCHAR"), (<- JR.getField this "MAXCHAR")])) then
            let _ := (<- JR.call l_stringBuffer "append_1" #[(<- JR.concat (<- JR.concat (JV.str "Static path is invalid. Must be < ") (<- JR.getField this "MAXCHAR")) (JV.str " and > 0 characters.<br>"))])
            pure ()
        if JR.truth (JR.not (<- JR.call l_stringValidationUtil "isValidRequired_3" #[(<- JR.call (<- JR.getField this "categoryPath") "toString_0" #[]), (<- JR.getField this "MINCHAR"), (<- JR.getField this "MAXCHAR")])) then
            let _ := (<- JR.call l_stringBuffer "append_1" #[(<- JR.concat (<- JR.concat (JV.str "Category path is invalid. Must be < ") (<- JR.getField this "MAXCHAR")) (JV.str " and > 0 characters.<br>"))])
            pure ()
        if JR.truth (JR.not (<- JR.call l_stringValidationUtil "isValidRequired_3" #[(<- JR.getField this "inventoryControl"), (<- JR.getField this "MINCHAR"), (<- JR.getField this "MAXCHAR")])) then
            let _ := (<- JR.call l_stringBuffer "append_1" #[(<- JR.concat (<- JR.concat (JV.str "Inventory control is invalid. Must be < ") (<- JR.getField this "MAXCHAR")) (JV.str " and > 0 characters.<br>"))])
            pure ()
        if JR.truth (JR.not (<- JR.call l_stringValidationUtil "isValidNotRequired_3" #[(<- JR.getField this "subStores"), (<- JR.getField this "MINCHAR"), (<- JR.getField this "MAXCHAR")])) then
            let _ := (<- JR.call l_stringBuffer "append_1" #[(<- JR.concat (<- JR.concat (JV.str "Sub stores is invalid. Must be < ") (<- JR.getField this "MAXCHAR")) (JV.str " and > 0 characters.<br>"))])
            pure ()
        if JR.truth (JR.not (<- JR.call l_stringValidationUtil "isValidNotRequired_3" #[(<- JR.getField this "tagLocation"), (<- JR.getField this "MINCHAR"), (<- JR.getField this "MAXCHAR")])) then
            let _ := (<- JR.call l_stringBuffer "append_1" #[(<- JR.concat (<- JR.concat (JV.str "Tag location is invalid. Must be < ") (<- JR.getField this "MAXCHAR")) (JV.str " and > 0 characters.<br>"))])
            pure ()
        if JR.truth (JR.not (<- JR.call l_stringValidationUtil "isValidRequired_3" #[(<- JR.getField this "packageLocation"), (<- JR.getField this "MINCHAR"), (<- JR.getField this "MAXCHAR")])) then
            let _ := (<- JR.call l_stringBuffer "append_1" #[(<- JR.concat (<- JR.concat (JV.str "Package location is invalid. Must be < ") (<- JR.getField this "MAXCHAR")) (JV.str " and > 0 characters.<br>"))])
            pure ()
        if JR.truth (JR.not (<- JR.call l_stringValidationUtil "isValidNotRequired_3" #[(<- JR.getField this "ftp"), (<- JR.getField this "MINCHAR"), (<- JR.getField this "MAXCHAR")])) then
            let _ := (<- JR.call l_stringBuffer "append_1" #[(<- JR.concat (<- JR.concat (JV.str "Ftp is invalid. Must be < ") (<- JR.getField this "MAXCHAR")) (JV.str " and > 0 characters.<br>"))])
            pure ()
        if JR.truth (JR.not (<- JR.call l_stringValidationUtil "isValidNotRequired_3" #[(<- JR.call (<- JR.getField this "ftpPath") "toString_0" #[]), (<- JR.getField this "MINCHAR"), (<- JR.getField this "MAXCHAR")])) then
            let _ := (<- JR.call l_stringBuffer "append_1" #[(<- JR.concat (<- JR.concat (JV.str "Ftp path is invalid. Must be < ") (<- JR.getField this "MAXCHAR")) (JV.str " and > 0 characters.<br>"))])
            pure ()
        if JR.truth (JR.not (<- JR.call l_stringValidationUtil "isValidNotRequired_3" #[(<- JR.getField this "ftpUserName"), (<- JR.getField this "MINCHAR"), (<- JR.getField this "MAXCHAR")])) then
            let _ := (<- JR.call l_stringBuffer "append_1" #[(<- JR.concat (<- JR.concat (JV.str "Ftp username is invalid. Must be < ") (<- JR.getField this "MAXCHAR")) (JV.str " and > 0 characters.<br>"))])
            pure ()
        if JR.truth (JR.not (<- JR.call l_stringValidationUtil "isValidNotRequired_3" #[(<- JR.getField this "ftpPassword"), (<- JR.getField this "MINCHAR"), (<- JR.getField this "MAXCHAR")])) then
            let _ := (<- JR.call l_stringBuffer "append_1" #[(<- JR.concat (<- JR.concat (JV.str "Ftp password is invalid. Must be < ") (<- JR.getField this "MAXCHAR")) (JV.str " and > 0 characters.<br>"))])
            pure ()
        if JR.truth (JR.not (<- JR.call l_stringValidationUtil "isValidNotRequired_3" #[(<- JR.getField this "testFtp"), (<- JR.getField this "MINCHAR"), (<- JR.getField this "MAXCHAR")])) then
            let _ := (<- JR.call l_stringBuffer "append_1" #[(<- JR.concat (<- JR.concat (JV.str "Test ftp is invalid. Must be < ") (<- JR.getField this "MAXCHAR")) (JV.str " and > 0 characters.<br>"))])
            pure ()
        if JR.truth (JR.not (<- JR.call l_stringValidationUtil "isValidNotRequired_3" #[(<- JR.call (<- JR.getField this "testFtpPath") "toString_0" #[]), (<- JR.getField this "MINCHAR"), (<- JR.getField this "MAXCHAR")])) then
            let _ := (<- JR.call l_stringBuffer "append_1" #[(<- JR.concat (<- JR.concat (JV.str "Test ftp Path is invalid. Must be < ") (<- JR.getField this "MAXCHAR")) (JV.str " and > 0 characters.<br>"))])
            pure ()
        if JR.truth (JR.not (<- JR.call l_stringValidationUtil "isValidNotRequired_3" #[(<- JR.getField this "testFtpUserName"), (<- JR.getField this "MINCHAR"), (<- JR.getField this "MAXCHAR")])) then
            let _ := (<- JR.call l_stringBuffer "append_1" #[(<- JR.concat (<- JR.concat (JV.str "Test ftp username is invalid. Must be < ") (<- JR.getField this "MAXCHAR")) (JV.str " and > 0 characters.<br>"))])
            pure ()
        if JR.truth (JR.not (<- JR.call l_stringValidationUtil "isValidNotRequired_3" #[(<- JR.getField this "testFtpPassword"), (<- JR.getField this "MINCHAR"), (<- JR.getField this "MAXCHAR")])) then
            let _ := (<- JR.call l_stringBuffer "append_1" #[(<- JR.concat (<- JR.concat (JV.str "Test ftp password is invalid. Must be < ") (<- JR.getField this "MAXCHAR")) (JV.str " and > 0 characters.<br>"))])
            pure ()
        return (<- JR.call l_stringBuffer "toString_0" #[])
    catch jex0 =>
        if (<- JR.isInstanceOfAny jex0 #["Exception"]) then
            let mut l_e : JV := jex0
            if JR.truth (<- JR.call (<- JR.getStatic "LogConfigTypes" "LOGGING") "contains_1" #[(<- JR.getField (<- JR.callStatic "LogConfigTypeFactory" "getInstance_0" #[]) "SQLTAGSERROR")]) then
                let _ := (<- JR.call (<- JR.getField this "logUtil") "put_4" #[(JV.str "Failed to generate validation error info"), this, (JV.str "validationInfo()"), l_e])
                pure ()
            return (JV.str "Error Validating Form")
        else
            throw jex0
    pure JV.null


def m_getTestHtmlPath_0 (this : JV) (jargs : Array JV) : JM JV := do
    return (<- JR.add (<- JR.callStatic "URLGLOBALS" "getTestHtmlPath_0" #[]) (<- JR.call this "getCurrentHostNamePath_0" #[]))


def m_getCurrentHostName_0 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_location : JV := (<- JR.getField this "EMPTY_STRING")
    if JR.truth (<- JR.callStatic "URLGLOBALS" "isTestingMode_0" #[]) then
        l_location := (<- JR.call this "getTestHostName_0" #[])
        pure ()
    else
        l_location := (<- JR.call this "getHostName_0" #[])
        pure ()
    return l_location


def m_getCurrentHostNamePath_0 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_location : JV := (<- JR.getField this "EMPTY_STRING")
    if JR.truth (<- JR.callStatic "URLGLOBALS" "isTestingMode_0" #[]) then
        l_location := (<- JR.call this "getTestHostNamePath_0" #[])
        pure ()
    else
        l_location := (<- JR.call this "getHostNamePath_0" #[])
        pure ()
    return l_location


def m_getCurrentHomeHostName_0 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_location : JV := (<- JR.getField this "EMPTY_STRING")
    if JR.truth (<- JR.callStatic "URLGLOBALS" "isTestingMode_0" #[]) then
        l_location := (<- JR.call this "getTestHomeHostName_0" #[])
        pure ()
    else
        l_location := (<- JR.call this "getHomeHostName_0" #[])
        pure ()
    return l_location


def m_getCurrentHomeHostNamePath_0 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_location : JV := (<- JR.getField this "EMPTY_STRING")
    if JR.truth (<- JR.callStatic "URLGLOBALS" "isTestingMode_0" #[]) then
        l_location := (<- JR.call this "getTestHomeHostNamePath_0" #[])
        pure ()
    else
        l_location := (<- JR.call this "getHomeHostNamePath_0" #[])
        pure ()
    return l_location


def m_getName_0 (this : JV) (jargs : Array JV) : JM JV := do
    return (<- JR.getField this "name")


def m_getBasketName_0 (this : JV) (jargs : Array JV) : JM JV := do
    return (<- JR.getField this "basketName")


def m_getHomeHostName_0 (this : JV) (jargs : Array JV) : JM JV := do
    return (<- JR.getField this "homeHostName")


def m_getHomeHostNamePath_0 (this : JV) (jargs : Array JV) : JM JV := do
    return (<- JR.call (<- JR.getField this "homeHostNamePath") "toString_0" #[])


def m_getHostName_0 (this : JV) (jargs : Array JV) : JM JV := do
    return (<- JR.getField this "hostName")


def m_getHostNamePath_0 (this : JV) (jargs : Array JV) : JM JV := do
    return (<- JR.call (<- JR.getField this "hostNamePath") "toString_0" #[])


def m_getTestHomeHostName_0 (this : JV) (jargs : Array JV) : JM JV := do
    return (<- JR.getField this "testHomeHostName")


def m_getTestHomeHostNamePath_0 (this : JV) (jargs : Array JV) : JM JV := do
    return (<- JR.call (<- JR.getField this "testHomeHostNamePath") "toString_0" #[])


def m_getTestHostName_0 (this : JV) (jargs : Array JV) : JM JV := do
    return (<- JR.getField this "testHostName")


def m_getTestHostNamePath_0 (this : JV) (jargs : Array JV) : JM JV := do
    return (<- JR.call (<- JR.getField this "testHostNamePath") "toString_0" #[])


def m_getStaticPath_0 (this : JV) (jargs : Array JV) : JM JV := do
    return (<- JR.call (<- JR.getField this "staticPath") "toString_0" #[])


def m_getCategoryPath_0 (this : JV) (jargs : Array JV) : JM JV := do
    return (<- JR.call (<- JR.getField this "categoryPath") "toString_0" #[])


def m_getInventoryControl_0 (this : JV) (jargs : Array JV) : JM JV := do
    return (<- JR.getField this "inventoryControl")


def m_getSubStores_0 (this : JV) (jargs : Array JV) : JM JV := do
    try
        let mut l_tokenizer : JV := (<- JR.new "Tokenizer" #[(<- JR.getField (<- JR.callStatic "CommonSeps" "getInstance_0" #[]) "SEMICOLON")])
        let mut l_subStoreVector : JV := (<- JR.call l_tokenizer "getTokensFromString_2" #[(<- JR.getField this "subStores"), (<- JR.new "BasicArrayListD" #[])])
        return l_subStoreVector
    catch jex1 =>
        if (<- JR.isInstanceOfAny jex1 #["Exception"]) then
            let mut l_e : JV := jex1
            throw l_e
        else
            throw jex1
    pure JV.null


def m_getTagLocation_0 (this : JV) (jargs : Array JV) : JM JV := do
    return (<- JR.getField this "tagLocation")


def m_getPackageLocation_0 (this : JV) (jargs : Array JV) : JM JV := do
    return (<- JR.getField this "packageLocation")


def m_getFtp_0 (this : JV) (jargs : Array JV) : JM JV := do
    return (<- JR.getField this "ftp")


def m_getFtpUserName_0 (this : JV) (jargs : Array JV) : JM JV := do
    return (<- JR.getField this "ftpUserName")


def m_getFtpPassword_0 (this : JV) (jargs : Array JV) : JM JV := do
    return (<- JR.getField this "ftpPassword")


def m_getTestFtp_0 (this : JV) (jargs : Array JV) : JM JV := do
    return (<- JR.getField this "testFtp")


def m_getTestFtpUserName_0 (this : JV) (jargs : Array JV) : JM JV := do
    return (<- JR.getField this "testFtpUserName")


def m_getTestFtpPassword_0 (this : JV) (jargs : Array JV) : JM JV := do
    return (<- JR.getField this "testFtpPassword")


def m_getFtpPath_0 (this : JV) (jargs : Array JV) : JM JV := do
    return (<- JR.call (<- JR.getField this "ftpPath") "toString_0" #[])


def m_getTestFtpPath_0 (this : JV) (jargs : Array JV) : JM JV := do
    return (<- JR.call (<- JR.getField this "testFtpPath") "toString_0" #[])


def m_getTimeCreated_0 (this : JV) (jargs : Array JV) : JM JV := do
    return (<- JR.getField this "timeCreated")


def m_getLastModified_0 (this : JV) (jargs : Array JV) : JM JV := do
    return (<- JR.getField this "lastModified")


def m_setName_1 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_value : JV := (JR.arg jargs 0)
    JR.setField this "name" l_value
    pure JV.null


def m_setBasketName_1 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_value : JV := (JR.arg jargs 0)
    JR.setField this "basketName" l_value
    pure JV.null


def m_setHomeHostName_1 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_value : JV := (JR.arg jargs 0)
    JR.setField this "homeHostName" l_value
    pure JV.null


def m_setHomeHostNamePath_1 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_value : JV := (JR.arg jargs 0)
    JR.setField this "homeHostNamePath" (<- JR.new "AbPath" #[l_value, (<- JR.getField (<- JR.callStatic "StringUtil" "getInstance_0" #[]) "EMPTY_STRING")])
    pure JV.null


def m_setHostName_1 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_value : JV := (JR.arg jargs 0)
    JR.setField this "hostName" l_value
    pure JV.null


def m_setHostNamePath_1 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_value : JV := (JR.arg jargs 0)
    JR.setField this "hostNamePath" (<- JR.new "AbPath" #[l_value, (<- JR.getField (<- JR.callStatic "StringUtil" "getInstance_0" #[]) "EMPTY_STRING")])
    pure JV.null


def m_setTestHomeHostName_1 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_value : JV := (JR.arg jargs 0)
    JR.setField this "testHomeHostName" l_value
    pure JV.null


def m_setTestHomeHostNamePath_1 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_value : JV := (JR.arg jargs 0)
    JR.setField this "testHomeHostNamePath" (<- JR.new "AbPath" #[l_value, (<- JR.getField (<- JR.callStatic "StringUtil" "getInstance_0" #[]) "EMPTY_STRING")])
    pure JV.null


def m_setTestHostName_1 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_value : JV := (JR.arg jargs 0)
    JR.setField this "testHostName" l_value
    pure JV.null


def m_setTestHostNamePath_1 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_value : JV := (JR.arg jargs 0)
    JR.setField this "testHostNamePath" (<- JR.new "AbPath" #[l_value, (<- JR.getField (<- JR.callStatic "StringUtil" "getInstance_0" #[]) "EMPTY_STRING")])
    pure JV.null


def m_setImagePath_1 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_value : JV := (JR.arg jargs 0)
    JR.setField this "imagePath" (<- JR.new "AbPath" #[l_value, (<- JR.getField (<- JR.callStatic "StringUtil" "getInstance_0" #[]) "EMPTY_STRING")])
    pure JV.null


def m_setStaticPath_1 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_value : JV := (JR.arg jargs 0)
    JR.setField this "staticPath" (<- JR.new "AbPath" #[l_value, (<- JR.getField (<- JR.callStatic "StringUtil" "getInstance_0" #[]) "EMPTY_STRING")])
    pure JV.null


def m_setCategoryPath_1 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_value : JV := (JR.arg jargs 0)
    JR.setField this "categoryPath" (<- JR.new "AbPath" #[l_value, (<- JR.getField (<- JR.callStatic "StringUtil" "getInstance_0" #[]) "EMPTY_STRING")])
    pure JV.null


def m_setSubStores_1 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_value : JV := (JR.arg jargs 0)
    JR.setField this "subStores" l_value
    pure JV.null


def m_setTagLocation_1 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_value : JV := (JR.arg jargs 0)
    JR.setField this "tagLocation" l_value
    pure JV.null


def m_setPackageLocation_1 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_value : JV := (JR.arg jargs 0)
    JR.setField this "packageLocation" l_value
    pure JV.null


def m_setInventoryControl_1 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_value : JV := (JR.arg jargs 0)
    JR.setField this "inventoryControl" l_value
    pure JV.null


def m_getPackageLocation_1 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_value : JV := (JR.arg jargs 0)
    JR.setField this "packageLocation" l_value
    pure JV.null


def m_setFtp_1 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_value : JV := (JR.arg jargs 0)
    JR.setField this "ftp" l_value
    pure JV.null


def m_setFtpUserName_1 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_value : JV := (JR.arg jargs 0)
    JR.setField this "ftpUserName" l_value
    pure JV.null


def m_setFtpPassword_1 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_value : JV := (JR.arg jargs 0)
    JR.setField this "ftpPassword" l_value
    pure JV.null


def m_setTestFtp_1 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_value : JV := (JR.arg jargs 0)
    JR.setField this "testFtp" l_value
    pure JV.null


def m_setTestFtpUserName_1 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_value : JV := (JR.arg jargs 0)
    JR.setField this "testFtpUserName" l_value
    pure JV.null


def m_setTestFtpPassword_1 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_value : JV := (JR.arg jargs 0)
    JR.setField this "testFtpPassword" l_value
    pure JV.null


def m_setTimeCreated_1 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_value : JV := (JR.arg jargs 0)
    JR.setField this "timeCreated" l_value
    pure JV.null


def m_setLastModified_1 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_value : JV := (JR.arg jargs 0)
    JR.setField this "lastModified" l_value
    pure JV.null


def m_setFtpPath_1 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_value : JV := (JR.arg jargs 0)
    JR.setField this "ftpPath" (<- JR.new "AbPath" #[l_value, (<- JR.getField (<- JR.callStatic "StringUtil" "getInstance_0" #[]) "EMPTY_STRING")])
    pure JV.null


def m_setTestFtpPath_1 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_value : JV := (JR.arg jargs 0)
    JR.setField this "testFtpPath" (<- JR.new "AbPath" #[l_value, (<- JR.getField (<- JR.callStatic "StringUtil" "getInstance_0" #[]) "EMPTY_STRING")])
    pure JV.null


def m_createDirectories_0 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_storeAbPath : JV := (<- JR.new "AbPath" #[(<- JR.concat (<- JR.callStatic "URLGLOBALS" "getWebappPath_0" #[]) (<- JR.call this "getCurrentHomeHostNamePath_0" #[])), (<- JR.getField (<- JR.callStatic "StringUtil" "getInstance_0" #[]) "EMPTY_STRING")])
    if JR.truth (JR.not (<- JR.call (<- JR.getField this "directory") "create_1" #[l_storeAbPath])) then
        return (JV.bool false)
    if JR.truth (JR.not (<- JR.call (<- JR.getField this "directory") "create_1" #[(<- JR.new "AbPath" #[(<- JR.add l_storeAbPath (<- JR.call this "getCategoryPath_0" #[])), (<- JR.getField (<- JR.callStatic "StringUtil" "getInstance_0" #[]) "EMPTY_STRING")])])) then
        return (JV.bool false)
    if JR.truth (JR.not (<- JR.call (<- JR.getField this "directory") "create_1" #[(<- JR.new "AbPath" #[(<- JR.add l_storeAbPath (<- JR.call this "getStaticPath_0" #[])), (<- JR.getField (<- JR.callStatic "StringUtil" "getInstance_0" #[]) "EMPTY_STRING")])])) then
        return (JV.bool false)
    return (JV.bool true)


def m_install_2 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_current : JV := (JR.asI (JR.arg jargs 0))
    let mut l_total : JV := (JR.asI (JR.arg jargs 1))
    try
        if JR.truth (JR.not (<- JR.call this "createDirectories_0" #[])) then
            throw (<- JR.new "Exception" #[(JV.str "Unable to create store directories")])
        let mut l_stringBuffer : JV := (<- JR.new "StringMaker" #[])
        let _ := (<- JR.call l_stringBuffer "delete_2" #[(JV.int 0), (<- JR.call l_stringBuffer "length_0" #[])])
        let _ := (<- JR.call l_stringBuffer "append_1" #[(<- JR.callStatic "URLGLOBALS" "getMainPath_0" #[])])
        let _ := (<- JR.call l_stringBuffer "append_1" #[(<- JR.getField (<- JR.callStatic "FREEBLISKET_PATH_GLOBALS" "getInstance_0" #[]) "XSLPATH")])
        let mut l_viewPath : JV := (<- JR.call l_stringBuffer "toString_0" #[])
        let _ := (<- JR.call l_stringBuffer "delete_2" #[(JV.int 0), (<- JR.call l_stringBuffer "length_0" #[])])
        let _ := (<- JR.call l_stringBuffer "append_1" #[l_viewPath])
        let _ := (<- JR.call l_stringBuffer "append_1" #[(<- JR.getField (<- JR.callStatic "FREEBLISKET_PATH_GLOBALS" "getInstance_0" #[]) "INSTALLPATH")])
        let mut l_fromDirectoryAbPath : JV := (<- JR.new "AbPath" #[(<- JR.call l_stringBuffer "toString_0" #[]), (<- JR.getField (<- JR.callStatic "StringUtil" "getInstance_0" #[]) "EMPTY_STRING")])
        let _ := (<- JR.call l_stringBuffer "delete_2" #[(JV.int 0), (<- JR.call l_stringBuffer "length_0" #[])])
        let _ := (<- JR.call l_stringBuffer "append_1" #[l_viewPath])
        let _ := (<- JR.call l_stringBuffer "append_1" #[(JV.str "special")])
        let _ := (<- JR.call l_stringBuffer "append_1" #[(<- JR.getField (<- JR.callStatic "AbPathData" "getInstance_0" #[]) "SEPARATOR")])
        let mut l_fromSpecialDirectoryAbPath : JV := (<- JR.new "AbPath" #[(<- JR.call l_stringBuffer "toString_0" #[]), (<- JR.getField (<- JR.callStatic "StringUtil" "getInstance_0" #[]) "EMPTY_STRING")])
        let _ := (<- JR.call l_stringBuffer "delete_2" #[(JV.int 0), (<- JR.call l_stringBuffer "length_0" #[])])
        let _ := (<- JR.call l_stringBuffer "append_1" #[l_viewPath])
        let _ := (<- JR.call l_stringBuffer "append_1" #[(<- JR.call this "getName_0" #[])])
        let _ := (<- JR.call l_stringBuffer "append_1" #[(<- JR.getField (<- JR.callStatic "AbPathData" "getInstance_0" #[]) "SEPARATOR")])
        let mut l_toDirectoryAbPath : JV := (<- JR.new "AbPath" #[(<- JR.call l_stringBuffer "toString_0" #[]), (<- JR.getField (<- JR.callStatic "StringUtil" "getInstance_0" #[]) "EMPTY_STRING")])
        if JR.truth (<- JR.eq l_current (JV.int 0)) then
            if JR.truth (JR.not (<- JR.call (<- JR.getField this "directory") "create_1" #[l_toDirectoryAbPath])) then
                throw (<- JR.new "Exception" #[(<- JR.concat (JV.str "Unable to create store view directory: ") (<- JR.call l_toDirectoryAbPath "toString_0" #[]))])
            pure ()
        let mut l_viewTotal : JV := (JR.asI (<- JR.div ((<- JR.mul l_total (JV.int 85))) (JV.int 100)))
        let mut l_installTotal : JV := (JR.asI (<- JR.div ((<- JR.mul l_total (JV.int 93))) (JV.int 100)))
        if JR.truth (<- JR.lt l_current l_viewTotal) then
            let mut l_file : JV := (<- JR.callStatic "AbFile" "createAbFileFromAbPath_1" #[l_fromSpecialDirectoryAbPath])
            if JR.truth (<- JR.call l_file "isDirectory_0" #[]) then
                let mut l_halfViewTotal : JV := (JR.asI (<- JR.div l_viewTotal (JV.int 2)))
                if JR.truth (<- JR.lt l_current l_halfViewTotal) then
                    let _ := (<- JR.call this "installViews_4" #[l_fromSpecialDirectoryAbPath, l_toDirectoryAbPath, l_current, l_halfViewTotal])
                    pure ()
                else
                    if JR.truth (<- JR.lt l_current l_viewTotal) then
                        let _ := (<- JR.call this "installViews_4" #[l_fromDirectoryAbPath, l_toDirectoryAbPath, (<- JR.sub l_current l_halfViewTotal), (<- JR.sub l_viewTotal l_halfViewTotal)])
                        pure ()
                pure ()
            else
                let _ := (<- JR.call this "installViews_4" #[l_fromDirectoryAbPath, l_toDirectoryAbPath, l_current, l_viewTotal])
                pure ()
            pure ()
        else
            if JR.truth (<- JR.lt l_current l_installTotal) then
                let _ := (<- JR.call this "installResources_3" #[l_fromDirectoryAbPath, (<- JR.sub l_current l_viewTotal), (<- JR.sub l_installTotal l_viewTotal)])
                pure ()
            else
                let _ := (<- JR.call this "installMedia_3" #[l_fromDirectoryAbPath, (<- JR.sub l_current l_installTotal), (<- JR.sub l_total l_installTotal)])
                pure ()
        pure ()
    catch jex2 =>
        if (<- JR.isInstanceOfAny jex2 #["Exception"]) then
            let mut l_e : JV := jex2
            if JR.truth (<- JR.call (<- JR.getStatic "LogConfigTypes" "LOGGING") "contains_1" #[(<- JR.getField (<- JR.callStatic "LogConfigTypeFactory" "getInstance_0" #[]) "SQLTAGSERROR")]) then
                let _ := (<- JR.call (<- JR.getField this "logUtil") "put_4" #[(<- JR.getField (<- JR.getField this "commonStrings") "EXCEPTION"), this, (JV.str "install()"), l_e])
                pure ()
            throw l_e
        else
            throw jex2
    pure JV.null


def m_installViews_4 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_fromDirectoryAbPath : JV := (JR.arg jargs 0)
    let mut l_toDirectoryAbPath : JV := (JR.arg jargs 1)
    let mut l_current : JV := (JR.asI (JR.arg jargs 2))
    let mut l_total : JV := (JR.asI (JR.arg jargs 3))
    let _ := (<- JR.call (<- JR.callStatic "FileUtil" "getInstance_0" #[]) "copyDirectoryPortion_6" #[l_fromDirectoryAbPath, l_toDirectoryAbPath, (JV.bool true), (JV.bool false), l_current, l_total])
    pure JV.null


def m_installResources_3 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_fromDirectoryAbPath : JV := (JR.arg jargs 0)
    let mut l_current : JV := (JR.asI (JR.arg jargs 1))
    let mut l_total : JV := (JR.asI (JR.arg jargs 2))
    let mut l_stringBuffer : JV := (<- JR.new "StringMaker" #[])
    let _ := (<- JR.call l_stringBuffer "append_1" #[(<- JR.call l_fromDirectoryAbPath "toString_0" #[])])
    let _ := (<- JR.call l_stringBuffer "append_1" #[(<- JR.getField (<- JR.callStatic "AbPathData" "getInstance_0" #[]) "SEPARATOR")])
    let _ := (<- JR.call l_stringBuffer "append_1" #[(JV.str "Resources")])
    let _ := (<- JR.call l_stringBuffer "append_1" #[(<- JR.getField (<- JR.callStatic "AbPathData" "getInstance_0" #[]) "SEPARATOR")])
    let mut l_installCategoryAbPath : JV := (<- JR.new "AbPath" #[(<- JR.call l_stringBuffer "toString_0" #[]), (<- JR.getField (<- JR.callStatic "StringUtil" "getInstance_0" #[]) "EMPTY_STRING")])
    let _ := (<- JR.call l_stringBuffer "delete_2" #[(JV.int 0), (<- JR.call l_stringBuffer "length_0" #[])])
    let _ := (<- JR.call l_stringBuffer "append_1" #[(<- JR.callStatic "URLGLOBALS" "getMainPath_0" #[])])
    let _ := (<- JR.call l_stringBuffer "append_1" #[(<- JR.call this "getCurrentHomeHostNamePath_0" #[])])
    let _ := (<- JR.call l_stringBuffer "append_1" #[(<- JR.getField (<- JR.callStatic "AbPathData" "getInstance_0" #[]) "SEPARATOR")])
    let _ := (<- JR.call l_stringBuffer "append_1" #[(<- JR.call this "getCategoryPath_0" #[])])
    let mut l_categoryAbPath : JV := (<- JR.new "AbPath" #[(<- JR.call l_stringBuffer "toString_0" #[]), (<- JR.getField (<- JR.callStatic "StringUtil" "getInstance_0" #[]) "EMPTY_STRING")])
    let _ := (<- JR.call (<- JR.callStatic "FileUtil" "getInstance_0" #[]) "copyDirectoryPortion_6" #[l_installCategoryAbPath, l_categoryAbPath, (JV.bool true), (JV.bool false), l_current, l_total])
    pure JV.null


def m_installMedia_3 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_fromDirectoryAbPath : JV := (JR.arg jargs 0)
    let mut l_current : JV := (JR.asI (JR.arg jargs 1))
    let mut l_total : JV := (JR.asI (JR.arg jargs 2))
    let mut l_stringBuffer : JV := (<- JR.new "StringMaker" #[])
    let _ := (<- JR.call l_stringBuffer "append_1" #[(<- JR.call l_fromDirectoryAbPath "toString_0" #[])])
    let _ := (<- JR.call l_stringBuffer "append_1" #[(<- JR.getField (<- JR.callStatic "AbPathData" "getInstance_0" #[]) "SEPARATOR")])
    let _ := (<- JR.call l_stringBuffer "append_1" #[(<- JR.getField (<- JR.callStatic "FREEBLISKET_PATH_GLOBALS" "getInstance_0" #[]) "TEMPLATEPATH")])
    let _ := (<- JR.call l_stringBuffer "append_1" #[(JV.str "images")])
    let _ := (<- JR.call l_stringBuffer "append_1" #[(<- JR.getField (<- JR.callStatic "AbPathData" "getInstance_0" #[]) "SEPARATOR")])
    let mut l_viewStoreImagesDirectoryAbPath : JV := (<- JR.new "AbPath" #[(<- JR.call l_stringBuffer "toString_0" #[]), (<- JR.getField (<- JR.callStatic "StringUtil" "getInstance_0" #[]) "EMPTY_STRING")])
    let mut l_storeAbPath : JV := (<- JR.new "AbPath" #[(<- JR.concat (<- JR.callStatic "URLGLOBALS" "getWebappPath_0" #[]) (<- JR.call this "getCurrentHomeHostNamePath_0" #[])), (<- JR.getField (<- JR.callStatic "StringUtil" "getInstance_0" #[]) "EMPTY_STRING")])
    let _ := (<- JR.call (<- JR.callStatic "FileUtil" "getInstance_0" #[]) "copyDirectoryPortion_6" #[l_viewStoreImagesDirectoryAbPath, l_storeAbPath, (JV.bool true), (JV.bool false), l_current, l_total])
    pure JV.null


def m_toVector_0 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_dataVector : JV := (<- JR.new "BasicArrayListD" #[])
    let _ := (<- JR.call l_dataVector "add_1" #[(<- JR.getField this "name")])
    let _ := (<- JR.call l_dataVector "add_1" #[(<- JR.getField this "homeHostName")])
    let _ := (<- JR.call l_dataVector "add_1" #[(<- JR.call (<- JR.getField this "homeHostNamePath") "toString_0" #[])])
    let _ := (<- JR.call l_dataVector "add_1" #[(<- JR.getField this "hostName")])
    let _ := (<- JR.call l_dataVector "add_1" #[(<- JR.call (<- JR.getField this "hostNamePath") "toString_0" #[])])
    let _ := (<- JR.call l_dataVector "add_1" #[(<- JR.getField this "testHomeHostName")])
    let _ := (<- JR.call l_dataVector "add_1" #[(<- JR.call (<- JR.getField this "testHomeHostNamePath") "toString_0" #[])])
    let _ := (<- JR.call l_dataVector "add_1" #[(<- JR.getField this "testHostName")])
    let _ := (<- JR.call l_dataVector "add_1" #[(<- JR.call (<- JR.getField this "testHostNamePath") "toString_0" #[])])
    let _ := (<- JR.call l_dataVector "add_1" #[(<- JR.call (<- JR.getField this "imagePath") "toString_0" #[])])
    let _ := (<- JR.call l_dataVector "add_1" #[(<- JR.call (<- JR.getField this "staticPath") "toString_0" #[])])
    let _ := (<- JR.call l_dataVector "add_1" #[(<- JR.call (<- JR.getField this "categoryPath") "toString_0" #[])])
    let _ := (<- JR.call l_dataVector "add_1" #[(<- JR.getField this "inventoryControl")])
    let mut l_contextConfigurationDomDocumentMapping : JV := (<- JR.new "ContextConfigurationDomDocumentMapping" #[(<- JR.call this "getContextConfigurationInterface_0" #[])])
    let _ := (<- JR.call l_dataVector "add_1" #[(<- JR.call l_contextConfigurationDomDocumentMapping "toDomDocumentString_0" #[])])
    let _ := (<- JR.call l_dataVector "add_1" #[(<- JR.getField this "subStores")])
    let _ := (<- JR.call l_dataVector "add_1" #[(<- JR.getField this "tagLocation")])
    let _ := (<- JR.call l_dataVector "add_1" #[(<- JR.getField this "packageLocation")])
    let _ := (<- JR.call l_dataVector "add_1" #[(<- JR.getField this "ftp")])
    let _ := (<- JR.call l_dataVector "add_1" #[(<- JR.call (<- JR.getField this "ftpPath") "toString_0" #[])])
    let _ := (<- JR.call l_dataVector "add_1" #[(<- JR.getField this "ftpUserName")])
    let _ := (<- JR.call l_dataVector "add_1" #[(<- JR.getField this "ftpPassword")])
    let _ := (<- JR.call l_dataVector "add_1" #[(<- JR.getField this "testFtp")])
    let _ := (<- JR.call l_dataVector "add_1" #[(<- JR.call (<- JR.getField this "testFtpPath") "toString_0" #[])])
    let _ := (<- JR.call l_dataVector "add_1" #[(<- JR.getField this "testFtpUserName")])
    let _ := (<- JR.call l_dataVector "add_1" #[(<- JR.getField this "testFtpPassword")])
    let mut l_calendar : JV := (<- JR.callStatic "Calendar" "getInstance_0" #[])
    let mut l_time : JV := (<- JR.new "String" #[(<- JR.call (<- JR.new "Long" #[(<- JR.call l_calendar "getTimeInMillis_0" #[])]) "toString_0" #[])])
    let _ := (<- JR.call l_dataVector "add_1" #[l_time])
    let _ := (<- JR.call l_dataVector "add_1" #[l_time])
    return l_dataVector


def m_toHashMap_0 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_storeFrontData : JV := (<- JR.callStatic "StoreFrontData" "getInstance_0" #[])
    let mut l_dataHashMap : JV := (<- JR.call (<- JR.callStatic "StdUtil" "getInstance_0" #[]) "createHashMap_0" #[])
    let _ := (<- JR.call l_dataHashMap "put_2" #[(<- JR.getField l_storeFrontData "NAME"), (<- JR.getField this "name")])
    let _ := (<- JR.call l_dataHashMap "put_2" #[(<- JR.getField l_storeFrontData "HOMEHOSTNAME"), (<- JR.getField this "homeHostName")])
    let _ := (<- JR.call l_dataHashMap "put_2" #[(<- JR.getField l_storeFrontData "HOMEHOSTNAMEPATH"), (<- JR.call (<- JR.getField this "homeHostNamePath") "toString_0" #[])])
    let _ := (<- JR.call l_dataHashMap "put_2" #[(<- JR.getField l_storeFrontData "HOSTNAME"), (<- JR.getField this "hostName")])
    let _ := (<- JR.call l_dataHashMap "put_2" #[(<- JR.getField l_storeFrontData "HOSTNAMEPATH"), (<- JR.call (<- JR.getField this "hostNamePath") "toString_0" #[])])
    let _ := (<- JR.call l_dataHashMap "put_2" #[(<- JR.getField l_storeFrontData "TESTHOMEHOSTNAME"), (<- JR.getField this "testHomeHostName")])
    let _ := (<- JR.call l_dataHashMap "put_2" #[(<- JR.getField l_storeFrontData "TESTHOMEHOSTNAMEPATH"), (<- JR.call (<- JR.getField this "testHomeHostNamePath") "toString_0" #[])])
    let _ := (<- JR.call l_dataHashMap "put_2" #[(<- JR.getField l_storeFrontData "TESTHOSTNAME"), (<- JR.getField this "testHostName")])
    let _ := (<- JR.call l_dataHashMap "put_2" #[(<- JR.getField l_storeFrontData "TESTHOSTNAMEPATH"), (<- JR.call (<- JR.getField this "testHostNamePath") "toString_0" #[])])
    let _ := (<- JR.call l_dataHashMap "put_2" #[(<- JR.getField l_storeFrontData "IMAGEPATH"), (<- JR.call (<- JR.getField this "imagePath") "toString_0" #[])])
    let _ := (<- JR.call l_dataHashMap "put_2" #[(<- JR.getField l_storeFrontData "STATICPATH"), (<- JR.call (<- JR.getField this "staticPath") "toString_0" #[])])
    let _ := (<- JR.call l_dataHashMap "put_2" #[(<- JR.getField l_storeFrontData "CATEGORYPATH"), (<- JR.call (<- JR.getField this "categoryPath") "toString_0" #[])])
    let _ := (<- JR.call l_dataHashMap "put_2" #[(<- JR.getField l_storeFrontData "INVENTORYCONTROL"), (<- JR.getField this "inventoryControl")])
    let mut l_contextConfigurationDomDocumentMapping : JV := (<- JR.new "ContextConfigurationDomDocumentMapping" #[(<- JR.call this "getContextConfigurationInterface_0" #[])])
    let _ := (<- JR.call l_dataHashMap "put_2" #[(<- JR.getField l_storeFrontData "CONFIGURATION"), (<- JR.call l_contextConfigurationDomDocumentMapping "toDomDocumentString_0" #[])])
    let _ := (<- JR.call l_dataHashMap "put_2" #[(<- JR.getField l_storeFrontData "SUBSTORES"), (<- JR.getField this "subStores")])
    let _ := (<- JR.call l_dataHashMap "put_2" #[(<- JR.getField l_storeFrontData "TAGLOCATION"), (<- JR.getField this "tagLocation")])
    let _ := (<- JR.call l_dataHashMap "put_2" #[(<- JR.getField l_storeFrontData "PACKAGELOCATION"), (<- JR.getField this "packageLocation")])
    let _ := (<- JR.call l_dataHashMap "put_2" #[(<- JR.getField l_storeFrontData "FTP"), (<- JR.getField this "ftp")])
    let _ := (<- JR.call l_dataHashMap "put_2" #[(<- JR.getField l_storeFrontData "FTPPATH"), (<- JR.call (<- JR.getField this "ftpPath") "toString_0" #[])])
    let _ := (<- JR.call l_dataHashMap "put_2" #[(<- JR.getField l_storeFrontData "FTPUSERNAME"), (<- JR.getField this "ftpUserName")])
    let _ := (<- JR.call l_dataHashMap "put_2" #[(<- JR.getField l_storeFrontData "FTPPASSWORD"), (<- JR.getField this "ftpPassword")])
    let _ := (<- JR.call l_dataHashMap "put_2" #[(<- JR.getField l_storeFrontData "TESTFTP"), (<- JR.getField this "testFtp")])
    let _ := (<- JR.call l_dataHashMap "put_2" #[(<- JR.getField l_storeFrontData "TESTFTPPATH"), (<- JR.call (<- JR.getField this "testFtpPath") "toString_0" #[])])
    let _ := (<- JR.call l_dataHashMap "put_2" #[(<- JR.getField l_storeFrontData "TESTFTPUSERNAME"), (<- JR.getField this "testFtpUserName")])
    let _ := (<- JR.call l_dataHashMap "put_2" #[(<- JR.getField l_storeFrontData "TESTFTPPASSWORD"), (<- JR.getField this "testFtpPassword")])
    let mut l_calendar : JV := (<- JR.callStatic "Calendar" "getInstance_0" #[])
    let mut l_time : JV := (<- JR.new "String" #[(<- JR.call (<- JR.new "Long" #[(<- JR.call l_calendar "getTimeInMillis_0" #[])]) "toString_0" #[])])
    let _ := (<- JR.call l_dataHashMap "put_2" #[(<- JR.getField (<- JR.callStatic "EntryData" "getInstance_0" #[]) "LASTMODIFIED"), l_time])
    return l_dataHashMap


def m_getKey_0 (this : JV) (jargs : Array JV) : JM JV := do
    return (<- JR.call this "getName_0" #[])


def m_getContextConfigurationInterface_0 (this : JV) (jargs : Array JV) : JM JV := do
    return (<- JR.getField this "contextConfigurationInterface")


def m_setContextConfigurationInterface_1 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_contextConfigurationInterface : JV := (JR.arg jargs 0)
    JR.setField this "contextConfigurationInterface" l_contextConfigurationInterface
    pure JV.null


def jinit_0 (this : JV) (jargs : Array JV) : JM JV := do
    let _ <- JR.superInit "Object" this #[]
    let _ <- jfields this
    JR.setField this "contextConfigurationInterface" (<- JR.new "ContextConfiguration" #[])
    pure this


def jinit_1_HttpServletRequest (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_request : JV := (JR.arg jargs 0)
    let _ <- JR.superInit "Object" this #[]
    let _ <- jfields this
    let _ := (<- JR.call this "getFormData_1" #[(<- JR.call (<- JR.new "RequestParams" #[l_request]) "toHashMap_0" #[])])
    if JR.truth (<- JR.call (<- JR.getStatic "LogConfigTypes" "LOGGING") "contains_1" #[(<- JR.getField (<- JR.callStatic "LogConfigTypeFactory" "getInstance_0" #[]) "EMAILLOGGING")]) then
        let _ := (<- JR.call (<- JR.getField this "logUtil") "putF_3" #[(JV.str "TWB- needs update for adding and updating context configuration - currently defaults to admin context config"), this, (JV.str "StoreFront")])
        pure ()
    let _ := (<- JR.call this "setContextConfigurationInterface_1" #[(<- JR.call (<- JR.callStatic "ContextConfigurationInterfaceFactory" "getInstance_0" #[]) "getInstance_1" #[(JV.str "Admin")])])
    pure this


def jinit_1_HashMap (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_hashMap : JV := (JR.arg jargs 0)
    let _ <- JR.superInit "Object" this #[]
    let _ <- jfields this
    let _ := (<- JR.call this "getFormData_1" #[l_hashMap])
    let mut l_domDocumentString : JV := (<- JR.call l_hashMap "get_1" #[(<- JR.getField (<- JR.callStatic "StoreFrontData" "getInstance_0" #[]) "CONFIGURATION")])
    if JR.truth (<- JR.eq l_domDocumentString JV.null) then
        let mut l_document : JV := (<- JR.callStatic "DomDocumentHelper" "create_1" #[l_domDocumentString])
        let _ := (<- JR.call this "setContextConfigurationInterface_1" #[(<- JR.call (<- JR.callStatic "ContextConfigurationInterfaceFactory" "getInstance_0" #[]) "getInstance_1" #[l_document])])
        pure ()
    pure this

initialize JR.registerClass {
    name := "StoreFront",
    javaName := "org.allbinary.business.context.modules.storefront.StoreFront",
    super := "Object",
    interfaces := #["StoreFrontInterface"],
    isInterface := false,
    fields := #[("logUtil", JV.null), ("commonStrings", JV.null), ("directory", JV.null), ("stringUtil", JV.null), ("abPathUtil", JV.null), ("name", JV.null), ("basketName", JV.null), ("homeHostName", JV.null), ("homeHostNamePath", JV.null), ("hostName", JV.null), ("hostNamePath", JV.null), ("testHomeHostName", JV.null), ("testHomeHostNamePath", JV.null), ("testHostName", JV.null), ("testHostNamePath", JV.null), ("imagePath", JV.null), ("staticPath", JV.null), ("categoryPath", JV.null), ("inventoryControl", JV.null), ("contextConfigurationInterface", JV.null), ("subStores", JV.null), ("tagLocation", JV.null), ("packageLocation", JV.null), ("ftp", JV.null), ("ftpPath", JV.null), ("ftpUserName", JV.null), ("ftpPassword", JV.null), ("testFtp", JV.null), ("testFtpPath", JV.null), ("testFtpUserName", JV.null), ("testFtpPassword", JV.null), ("timeCreated", JV.null), ("lastModified", JV.null), ("MINCHAR", (JV.int 0)), ("MINSTORENAMELENGTH", (JV.int 0)), ("MAXCHAR", (JV.int 0)), ("EMPTY_STRING", JV.null), ("ONE_EMPTY_STRING_ARRAY", JV.null)],
    statics := #[("RESOURCES", JV.null)],
    methods := #[
        ("isColumn_1", #["String"], false, m_isColumn_1), 
        ("createPath_2", #["String", "HashMap"], false, m_createPath_2), 
        ("createPath_3", #["String", "String", "HashMap"], false, m_createPath_3), 
        ("get_2", #["String", "HashMap"], false, m_get_2), 
        ("create_3", #["String", "String", "HashMap"], false, m_create_3), 
        ("getFormData_1", #["HashMap"], false, m_getFormData_1), 
        ("isNameValid_0", #[], false, m_isNameValid_0), 
        ("isValid_0", #[], false, m_isValid_0), 
        ("nameValidationInfo_0", #[], false, m_nameValidationInfo_0), 
        ("validationInfo_0", #[], false, m_validationInfo_0), 
        ("getTestHtmlPath_0", #[], false, m_getTestHtmlPath_0), 
        ("getCurrentHostName_0", #[], false, m_getCurrentHostName_0), 
        ("getCurrentHostNamePath_0", #[], false, m_getCurrentHostNamePath_0), 
        ("getCurrentHomeHostName_0", #[], false, m_getCurrentHomeHostName_0), 
        ("getCurrentHomeHostNamePath_0", #[], false, m_getCurrentHomeHostNamePath_0), 
        ("getName_0", #[], false, m_getName_0), 
        ("getBasketName_0", #[], false, m_getBasketName_0), 
        ("getHomeHostName_0", #[], false, m_getHomeHostName_0), 
        ("getHomeHostNamePath_0", #[], false, m_getHomeHostNamePath_0), 
        ("getHostName_0", #[], false, m_getHostName_0), 
        ("getHostNamePath_0", #[], false, m_getHostNamePath_0), 
        ("getTestHomeHostName_0", #[], false, m_getTestHomeHostName_0), 
        ("getTestHomeHostNamePath_0", #[], false, m_getTestHomeHostNamePath_0), 
        ("getTestHostName_0", #[], false, m_getTestHostName_0), 
        ("getTestHostNamePath_0", #[], false, m_getTestHostNamePath_0), 
        ("getStaticPath_0", #[], false, m_getStaticPath_0), 
        ("getCategoryPath_0", #[], false, m_getCategoryPath_0), 
        ("getInventoryControl_0", #[], false, m_getInventoryControl_0), 
        ("getSubStores_0", #[], false, m_getSubStores_0), 
        ("getTagLocation_0", #[], false, m_getTagLocation_0), 
        ("getPackageLocation_0", #[], false, m_getPackageLocation_0), 
        ("getFtp_0", #[], false, m_getFtp_0), 
        ("getFtpUserName_0", #[], false, m_getFtpUserName_0), 
        ("getFtpPassword_0", #[], false, m_getFtpPassword_0), 
        ("getTestFtp_0", #[], false, m_getTestFtp_0), 
        ("getTestFtpUserName_0", #[], false, m_getTestFtpUserName_0), 
        ("getTestFtpPassword_0", #[], false, m_getTestFtpPassword_0), 
        ("getFtpPath_0", #[], false, m_getFtpPath_0), 
        ("getTestFtpPath_0", #[], false, m_getTestFtpPath_0), 
        ("getTimeCreated_0", #[], false, m_getTimeCreated_0), 
        ("getLastModified_0", #[], false, m_getLastModified_0), 
        ("setName_1", #["String"], false, m_setName_1), 
        ("setBasketName_1", #["String"], false, m_setBasketName_1), 
        ("setHomeHostName_1", #["String"], false, m_setHomeHostName_1), 
        ("setHomeHostNamePath_1", #["String"], false, m_setHomeHostNamePath_1), 
        ("setHostName_1", #["String"], false, m_setHostName_1), 
        ("setHostNamePath_1", #["String"], false, m_setHostNamePath_1), 
        ("setTestHomeHostName_1", #["String"], false, m_setTestHomeHostName_1), 
        ("setTestHomeHostNamePath_1", #["String"], false, m_setTestHomeHostNamePath_1), 
        ("setTestHostName_1", #["String"], false, m_setTestHostName_1), 
        ("setTestHostNamePath_1", #["String"], false, m_setTestHostNamePath_1), 
        ("setImagePath_1", #["String"], false, m_setImagePath_1), 
        ("setStaticPath_1", #["String"], false, m_setStaticPath_1), 
        ("setCategoryPath_1", #["String"], false, m_setCategoryPath_1), 
        ("setSubStores_1", #["String"], false, m_setSubStores_1), 
        ("setTagLocation_1", #["String"], false, m_setTagLocation_1), 
        ("setPackageLocation_1", #["String"], false, m_setPackageLocation_1), 
        ("setInventoryControl_1", #["String"], false, m_setInventoryControl_1), 
        ("getPackageLocation_1", #["String"], false, m_getPackageLocation_1), 
        ("setFtp_1", #["String"], false, m_setFtp_1), 
        ("setFtpUserName_1", #["String"], false, m_setFtpUserName_1), 
        ("setFtpPassword_1", #["String"], false, m_setFtpPassword_1), 
        ("setTestFtp_1", #["String"], false, m_setTestFtp_1), 
        ("setTestFtpUserName_1", #["String"], false, m_setTestFtpUserName_1), 
        ("setTestFtpPassword_1", #["String"], false, m_setTestFtpPassword_1), 
        ("setTimeCreated_1", #["String"], false, m_setTimeCreated_1), 
        ("setLastModified_1", #["String"], false, m_setLastModified_1), 
        ("setFtpPath_1", #["String"], false, m_setFtpPath_1), 
        ("setTestFtpPath_1", #["String"], false, m_setTestFtpPath_1), 
        ("createDirectories_0", #[], false, m_createDirectories_0), 
        ("install_2", #["int", "int"], false, m_install_2), 
        ("installViews_4", #["AbPath", "AbPath", "int", "int"], false, m_installViews_4), 
        ("installResources_3", #["AbPath", "int", "int"], false, m_installResources_3), 
        ("installMedia_3", #["AbPath", "int", "int"], false, m_installMedia_3), 
        ("toVector_0", #[], false, m_toVector_0), 
        ("toHashMap_0", #[], false, m_toHashMap_0), 
        ("getKey_0", #[], false, m_getKey_0), 
        ("getContextConfigurationInterface_0", #[], false, m_getContextConfigurationInterface_0), 
        ("setContextConfigurationInterface_1", #["ContextConfigurationInterface"], false, m_setContextConfigurationInterface_1), 
        ("jinit_0", #[], false, jinit_0), 
        ("jinit_1", #["HttpServletRequest"], false, jinit_1_HttpServletRequest), 
        ("jinit_1", #["HashMap"], false, jinit_1_HashMap)],
    fieldInit := jfields,
    clinit := jclinit }

end jclass_StoreFront


