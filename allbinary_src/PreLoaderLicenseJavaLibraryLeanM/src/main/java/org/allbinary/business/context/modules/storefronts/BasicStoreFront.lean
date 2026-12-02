-- Generated Code Do Not Modify
-- package org.allbinary.business.context.modules.storefronts
import AllBinaryJava
set_option linter.unusedVariables false
set_option maxHeartbeats 0
set_option maxRecDepth 20000


namespace jclass_BasicStoreFront

def jfields (this : JV) : JM JV := do
    pure JV.null

def jclinit : JM JV := do
    pure JV.null


def m_getTestHtmlPath_0 (this : JV) (jargs : Array JV) : JM JV := do
    return (<- JR.add (<- JR.callStatic "URLGLOBALS" "getTestHtmlPath_0" #[]) (<- JR.call this "getCurrentHostNamePath_0" #[]))


def m_getCurrentHostName_0 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_location : JV := JV.null
    if JR.truth (<- JR.callStatic "URLGLOBALS" "isTestingMode_0" #[]) then
        l_location := (<- JR.call this "getTestHostName_0" #[])
        pure ()
    else
        l_location := (<- JR.call this "getHostName_0" #[])
        pure ()
    return l_location


def m_getCurrentHostNamePath_0 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_location : JV := JV.null
    if JR.truth (<- JR.callStatic "URLGLOBALS" "isTestingMode_0" #[]) then
        l_location := (<- JR.call this "getTestHostNamePath_0" #[])
        pure ()
    else
        l_location := (<- JR.call this "getHostNamePath_0" #[])
        pure ()
    return l_location


def m_getCurrentHomeHostName_0 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_location : JV := JV.null
    if JR.truth (<- JR.callStatic "URLGLOBALS" "isTestingMode_0" #[]) then
        l_location := (<- JR.call this "getTestHomeHostName_0" #[])
        pure ()
    else
        l_location := (<- JR.call this "getHomeHostName_0" #[])
        pure ()
    return l_location


def m_getCurrentHomeHostNamePath_0 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_location : JV := JV.null
    if JR.truth (<- JR.callStatic "URLGLOBALS" "isTestingMode_0" #[]) then
        l_location := (<- JR.call this "getTestHomeHostNamePath_0" #[])
        pure ()
    else
        l_location := (<- JR.call this "getHomeHostNamePath_0" #[])
        pure ()
    return l_location


def m_getName_0 (this : JV) (jargs : Array JV) : JM JV := do
    return (<- JR.getField this "name")


def m_getUserName_0 (this : JV) (jargs : Array JV) : JM JV := do
    return (<- JR.getField this "userName")


def m_getBasketName_0 (this : JV) (jargs : Array JV) : JM JV := do
    return (<- JR.getField this "basketName")


def m_getHomeHostName_0 (this : JV) (jargs : Array JV) : JM JV := do
    return (<- JR.getField this "homeHostName")


def m_getHomeHostNamePath_0 (this : JV) (jargs : Array JV) : JM JV := do
    return (<- JR.getField this "homeHostNamePath")


def m_getHostName_0 (this : JV) (jargs : Array JV) : JM JV := do
    return (<- JR.getField this "hostName")


def m_getHostNamePath_0 (this : JV) (jargs : Array JV) : JM JV := do
    return (<- JR.getField this "hostNamePath")


def m_getTestHomeHostName_0 (this : JV) (jargs : Array JV) : JM JV := do
    return (<- JR.getField this "testHomeHostName")


def m_getTestHomeHostNamePath_0 (this : JV) (jargs : Array JV) : JM JV := do
    return (<- JR.getField this "testHomeHostNamePath")


def m_getTestHostName_0 (this : JV) (jargs : Array JV) : JM JV := do
    return (<- JR.getField this "testHostName")


def m_getTestHostNamePath_0 (this : JV) (jargs : Array JV) : JM JV := do
    return (<- JR.getField this "testHostNamePath")


def m_getStaticPath_0 (this : JV) (jargs : Array JV) : JM JV := do
    return (<- JR.getField this "staticPath")


def m_getCategoryPath_0 (this : JV) (jargs : Array JV) : JM JV := do
    return (<- JR.getField this "categoryPath")


def m_getInventoryControl_0 (this : JV) (jargs : Array JV) : JM JV := do
    return (<- JR.getField this "inventoryControl")


def m_getSubStores_0 (this : JV) (jargs : Array JV) : JM JV := do
    try
        let mut l_tokenizer : JV := (<- JR.new "Tokenizer" #[(<- JR.getField (<- JR.callStatic "CommonSeps" "getInstance_0" #[]) "SEMICOLON")])
        let mut l_subStoreVector : JV := (<- JR.call l_tokenizer "getTokensFromString_2" #[(<- JR.getField this "subStores"), (<- JR.new "BasicArrayListD" #[])])
        return l_subStoreVector
    catch jex0 =>
        if (<- JR.isInstanceOfAny jex0 #["Exception"]) then
            let mut l_e : JV := jex0
            throw l_e
        else
            throw jex0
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
    return (<- JR.getField this "ftpPath")


def m_getTestFtpPath_0 (this : JV) (jargs : Array JV) : JM JV := do
    return (<- JR.getField this "testFtpPath")


def m_getTimeCreated_0 (this : JV) (jargs : Array JV) : JM JV := do
    return (<- JR.getField this "timeCreated")


def m_getLastModified_0 (this : JV) (jargs : Array JV) : JM JV := do
    return (<- JR.getField this "lastModified")


def jinit_0 (this : JV) (jargs : Array JV) : JM JV := do
    let _ <- JR.superInit "Object" this #[]
    let _ <- jfields this
    pure this


def jinit_1 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_storeHashMap : JV := (JR.arg jargs 0)
    let _ <- JR.superInit "Object" this #[]
    let _ <- jfields this
    let mut l_storeFrontData : JV := (<- JR.callStatic "StoreFrontData" "getInstance_0" #[])
    JR.setField this "name" (<- JR.call l_storeHashMap "get_1" #[(<- JR.getField l_storeFrontData "NAME")])
    JR.setField this "userName" (<- JR.call l_storeHashMap "get_1" #[(<- JR.getStatic "UserData" "USERNAME")])
    JR.setField this "basketName" (<- JR.call l_storeHashMap "get_1" #[(<- JR.getField l_storeFrontData "NAME")])
    JR.setField this "homeHostName" (<- JR.call l_storeHashMap "get_1" #[(<- JR.getField l_storeFrontData "HOMEHOSTNAME")])
    JR.setField this "homeHostNamePath" (<- JR.call l_storeHashMap "get_1" #[(<- JR.getField l_storeFrontData "HOMEHOSTNAMEPATH")])
    JR.setField this "hostName" (<- JR.call l_storeHashMap "get_1" #[(<- JR.getField l_storeFrontData "HOSTNAME")])
    JR.setField this "hostNamePath" (<- JR.call l_storeHashMap "get_1" #[(<- JR.getField l_storeFrontData "HOSTNAMEPATH")])
    JR.setField this "testHomeHostName" (<- JR.call l_storeHashMap "get_1" #[(<- JR.getField l_storeFrontData "TESTHOMEHOSTNAME")])
    JR.setField this "testHomeHostNamePath" (<- JR.call l_storeHashMap "get_1" #[(<- JR.getField l_storeFrontData "TESTHOMEHOSTNAMEPATH")])
    JR.setField this "testHostName" (<- JR.call l_storeHashMap "get_1" #[(<- JR.getField l_storeFrontData "TESTHOSTNAME")])
    JR.setField this "testHostNamePath" (<- JR.call l_storeHashMap "get_1" #[(<- JR.getField l_storeFrontData "TESTHOSTNAMEPATH")])
    JR.setField this "imagePath" (<- JR.call l_storeHashMap "get_1" #[(<- JR.getField l_storeFrontData "IMAGEPATH")])
    JR.setField this "staticPath" (<- JR.call l_storeHashMap "get_1" #[(<- JR.getField l_storeFrontData "STATICPATH")])
    JR.setField this "categoryPath" (<- JR.call l_storeHashMap "get_1" #[(<- JR.getField l_storeFrontData "CATEGORYPATH")])
    JR.setField this "inventoryControl" (<- JR.call l_storeHashMap "get_1" #[(<- JR.getField l_storeFrontData "INVENTORYCONTROL")])
    JR.setField this "subStores" (<- JR.call l_storeHashMap "get_1" #[(<- JR.getField l_storeFrontData "SUBSTORES")])
    JR.setField this "tagLocation" (<- JR.call l_storeHashMap "get_1" #[(<- JR.getField l_storeFrontData "TAGLOCATION")])
    JR.setField this "packageLocation" (<- JR.call l_storeHashMap "get_1" #[(<- JR.getField l_storeFrontData "PACKAGELOCATION")])
    JR.setField this "ftp" (<- JR.call l_storeHashMap "get_1" #[(<- JR.getField l_storeFrontData "FTP")])
    JR.setField this "ftpPath" (<- JR.call l_storeHashMap "get_1" #[(<- JR.getField l_storeFrontData "FTPPATH")])
    JR.setField this "ftpUserName" (<- JR.call l_storeHashMap "get_1" #[(<- JR.getField l_storeFrontData "FTPUSERNAME")])
    JR.setField this "ftpPassword" (<- JR.call l_storeHashMap "get_1" #[(<- JR.getField l_storeFrontData "FTPPASSWORD")])
    JR.setField this "testFtp" (<- JR.call l_storeHashMap "get_1" #[(<- JR.getField l_storeFrontData "TESTFTP")])
    JR.setField this "testFtpPath" (<- JR.call l_storeHashMap "get_1" #[(<- JR.getField l_storeFrontData "TESTFTPPATH")])
    JR.setField this "testFtpUserName" (<- JR.call l_storeHashMap "get_1" #[(<- JR.getField l_storeFrontData "TESTFTPUSERNAME")])
    JR.setField this "testFtpPassword" (<- JR.call l_storeHashMap "get_1" #[(<- JR.getField l_storeFrontData "TESTFTPPASSWORD")])
    JR.setField this "timeCreated" (<- JR.call l_storeHashMap "get_1" #[(<- JR.getField (<- JR.callStatic "EntryData" "getInstance_0" #[]) "TIMECREATED")])
    JR.setField this "lastModified" (<- JR.call l_storeHashMap "get_1" #[(<- JR.getField (<- JR.callStatic "EntryData" "getInstance_0" #[]) "LASTMODIFIED")])
    pure this

initialize JR.registerClass {
    name := "BasicStoreFront",
    javaName := "org.allbinary.business.context.modules.storefronts.BasicStoreFront",
    super := "Object",
    interfaces := #["BasicStoreFrontInterface"],
    isInterface := false,
    fields := #[("name", JV.null), ("userName", JV.null), ("basketName", JV.null), ("homeHostName", JV.null), ("homeHostNamePath", JV.null), ("hostName", JV.null), ("hostNamePath", JV.null), ("testHomeHostName", JV.null), ("testHomeHostNamePath", JV.null), ("testHostName", JV.null), ("testHostNamePath", JV.null), ("imagePath", JV.null), ("staticPath", JV.null), ("categoryPath", JV.null), ("inventoryControl", JV.null), ("subStores", JV.null), ("tagLocation", JV.null), ("packageLocation", JV.null), ("ftp", JV.null), ("ftpPath", JV.null), ("ftpUserName", JV.null), ("ftpPassword", JV.null), ("testFtp", JV.null), ("testFtpPath", JV.null), ("testFtpUserName", JV.null), ("testFtpPassword", JV.null), ("timeCreated", JV.null), ("lastModified", JV.null)],
    statics := #[],
    methods := #[
        ("getTestHtmlPath_0", #[], false, m_getTestHtmlPath_0), 
        ("getCurrentHostName_0", #[], false, m_getCurrentHostName_0), 
        ("getCurrentHostNamePath_0", #[], false, m_getCurrentHostNamePath_0), 
        ("getCurrentHomeHostName_0", #[], false, m_getCurrentHomeHostName_0), 
        ("getCurrentHomeHostNamePath_0", #[], false, m_getCurrentHomeHostNamePath_0), 
        ("getName_0", #[], false, m_getName_0), 
        ("getUserName_0", #[], false, m_getUserName_0), 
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
        ("jinit_0", #[], false, jinit_0), 
        ("jinit_1", #["HashMap"], false, jinit_1)],
    fieldInit := jfields,
    clinit := jclinit }

end jclass_BasicStoreFront


