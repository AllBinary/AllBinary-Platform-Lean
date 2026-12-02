-- Generated Code Do Not Modify
-- package org.allbinary.business.user.commerce.inventory.item.download
import AllBinaryJava
set_option linter.unusedVariables false
set_option maxHeartbeats 0
set_option maxRecDepth 20000


namespace jclass_DownloadableItem

def jfields (this : JV) : JM JV := do
    pure JV.null

def jclinit : JM JV := do
    pure JV.null


def m_toVector_0 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_calendar : JV := (<- JR.callStatic "Calendar" "getInstance_0" #[])
    let mut l_time : JV := (<- JR.call (<- JR.new "Long" #[(<- JR.call l_calendar "getTimeInMillis_0" #[])]) "toString_0" #[])
    let mut l_values : JV := (<- JR.new "BasicArrayListD" #[])
    let _ := (<- JR.call l_values "add_1" #[(<- JR.call this "getId_0" #[])])
    let _ := (<- JR.call l_values "add_1" #[(<- JR.getField this "basicItemId")])
    let _ := (<- JR.call l_values "add_1" #[(<- JR.getField this "enabled")])
    let _ := (<- JR.call l_values "add_1" #[(<- JR.call this "getSpecialName_0" #[])])
    let _ := (<- JR.call l_values "add_1" #[(<- JR.call this "getVersion_0" #[])])
    let _ := (<- JR.call l_values "add_1" #[(<- JR.call this "getChanges_0" #[])])
    let _ := (<- JR.call l_values "add_1" #[(<- JR.call this "getSystem_0" #[])])
    let _ := (<- JR.call l_values "add_1" #[(<- JR.call this "getPlatform_0" #[])])
    let _ := (<- JR.call l_values "add_1" #[(<- JR.call this "getLicenseFile_0" #[])])
    let _ := (<- JR.call l_values "add_1" #[(<- JR.call this "getFile_0" #[])])
    let _ := (<- JR.call l_values "add_1" #[(<- JR.call (<- JR.call this "getSize_0" #[]) "toString_0" #[])])
    let _ := (<- JR.call l_values "add_1" #[(<- JR.call (<- JR.call this "getValidTime_0" #[]) "toString_0" #[])])
    let _ := (<- JR.call l_values "add_1" #[(<- JR.call this "getRetries_0" #[])])
    let _ := (<- JR.call l_values "add_1" #[l_time])
    let _ := (<- JR.call l_values "add_1" #[l_time])
    return l_values


def m_toHashMap_0 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_values : JV := (<- JR.call (<- JR.callStatic "StdUtil" "getInstance_0" #[]) "createHashMap_0" #[])
    let _ := (<- JR.call l_values "put_2" #[(<- JR.getStatic "DownloadItemData" "ID"), (<- JR.call this "getId_0" #[])])
    let _ := (<- JR.call l_values "put_2" #[(<- JR.getField (<- JR.callStatic "BasicItemData" "getInstance_0" #[]) "ID"), (<- JR.getField this "basicItemId")])
    let _ := (<- JR.call l_values "put_2" #[(<- JR.getField (<- JR.callStatic "EntryData" "getInstance_0" #[]) "ENABLE"), (<- JR.getField this "enabled")])
    let _ := (<- JR.call l_values "put_2" #[(<- JR.getStatic "DownloadItemData" "SYSTEM"), (<- JR.call this "getSystem_0" #[])])
    let _ := (<- JR.call l_values "put_2" #[(<- JR.getStatic "DownloadItemData" "PLATFORM"), (<- JR.call this "getPlatform_0" #[])])
    let _ := (<- JR.call l_values "put_2" #[(<- JR.getStatic "DownloadItemData" "SPECIAL_NAME"), (<- JR.call this "getSpecialName_0" #[])])
    let _ := (<- JR.call l_values "put_2" #[(<- JR.getStatic "DownloadItemData" "VERSION"), (<- JR.call this "getVersion_0" #[])])
    let _ := (<- JR.call l_values "put_2" #[(<- JR.getStatic "DownloadItemData" "CHANGES"), (<- JR.call this "getChanges_0" #[])])
    let _ := (<- JR.call l_values "put_2" #[(<- JR.getStatic "DownloadItemData" "LICENSE_FILE"), (<- JR.call this "getLicenseFile_0" #[])])
    let _ := (<- JR.call l_values "put_2" #[(<- JR.getStatic "DownloadItemData" "FILE"), (<- JR.call this "getFile_0" #[])])
    let _ := (<- JR.call l_values "put_2" #[(<- JR.getStatic "DownloadItemData" "SIZE"), (<- JR.call (<- JR.call this "getSize_0" #[]) "toString_0" #[])])
    let _ := (<- JR.call l_values "put_2" #[(<- JR.getStatic "DownloadItemData" "VALID_TIME"), (<- JR.call (<- JR.call this "getValidTime_0" #[]) "toString_0" #[])])
    let _ := (<- JR.call l_values "put_2" #[(<- JR.getStatic "DownloadItemData" "RETRIES"), (<- JR.call this "getRetries_0" #[])])
    let mut l_calendar : JV := (<- JR.callStatic "Calendar" "getInstance_0" #[])
    let mut l_time : JV := (<- JR.new "String" #[(<- JR.call (<- JR.new "Long" #[(<- JR.call l_calendar "getTimeInMillis_0" #[])]) "toString_0" #[])])
    let _ := (<- JR.call l_values "put_2" #[(<- JR.getField (<- JR.callStatic "EntryData" "getInstance_0" #[]) "LASTMODIFIED"), l_time])
    return l_values


def m_getId_0 (this : JV) (jargs : Array JV) : JM JV := do
    return (<- JR.getField this "id")


def m_getSystem_0 (this : JV) (jargs : Array JV) : JM JV := do
    return (<- JR.getField this "system")


def m_getPlatform_0 (this : JV) (jargs : Array JV) : JM JV := do
    return (<- JR.getField this "platform")


def m_getSpecialName_0 (this : JV) (jargs : Array JV) : JM JV := do
    return (<- JR.getField this "specialName")


def m_getVersion_0 (this : JV) (jargs : Array JV) : JM JV := do
    return (<- JR.getField this "version")


def m_getChanges_0 (this : JV) (jargs : Array JV) : JM JV := do
    return (<- JR.getField this "changes")


def m_getLicenseFile_0 (this : JV) (jargs : Array JV) : JM JV := do
    return (<- JR.getField this "licenseFile")


def m_getFile_0 (this : JV) (jargs : Array JV) : JM JV := do
    return (<- JR.getField this "file")


def m_getSize_0 (this : JV) (jargs : Array JV) : JM JV := do
    return (<- JR.getField this "size")


def m_getValidTime_0 (this : JV) (jargs : Array JV) : JM JV := do
    return (<- JR.getField this "validTime")


def m_getRetries_0 (this : JV) (jargs : Array JV) : JM JV := do
    return (<- JR.getField this "retries")


def jinit_1_String (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_id : JV := (JR.arg jargs 0)
    let _ <- JR.superInit "Object" this #[]
    let _ <- jfields this
    let mut l_EMPTY_STRING : JV := (<- JR.getField (<- JR.callStatic "StringUtil" "getInstance_0" #[]) "EMPTY_STRING")
    JR.setField this "id" (<- JR.call (<- JR.new "ProductIdGenerator" #[]) "getNext_0" #[])
    JR.setField this "basicItemId" l_id
    JR.setField this "enabled" (<- JR.getField (<- JR.callStatic "EntryData" "getInstance_0" #[]) "YES")
    JR.setField this "system" (JV.str "Java")
    JR.setField this "platform" (JV.str "Android")
    JR.setField this "specialName" l_EMPTY_STRING
    JR.setField this "version" l_EMPTY_STRING
    JR.setField this "changes" l_EMPTY_STRING
    JR.setField this "licenseFile" l_EMPTY_STRING
    JR.setField this "file" l_EMPTY_STRING
    JR.setField this "size" (<- JR.callStatic "Long" "valueOf_1" #[(JV.int 0)])
    JR.setField this "validTime" (<- JR.callStatic "Long" "valueOf_1" #[(JV.int 0)])
    JR.setField this "retries" l_EMPTY_STRING
    pure this


def jinit_1_HashMap (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_hashMap : JV := (JR.arg jargs 0)
    let _ <- JR.superInit "Object" this #[]
    let _ <- jfields this
    JR.setField this "id" (<- JR.call l_hashMap "get_1" #[(<- JR.getStatic "DownloadItemData" "ID")])
    JR.setField this "basicItemId" (<- JR.call l_hashMap "get_1" #[(<- JR.getField (<- JR.callStatic "BasicItemData" "getInstance_0" #[]) "ID")])
    JR.setField this "enabled" (<- JR.call l_hashMap "get_1" #[(<- JR.getField (<- JR.callStatic "EntryData" "getInstance_0" #[]) "ENABLE")])
    JR.setField this "system" (<- JR.call l_hashMap "get_1" #[(<- JR.getStatic "DownloadItemData" "SYSTEM")])
    JR.setField this "platform" (<- JR.call l_hashMap "get_1" #[(<- JR.getStatic "DownloadItemData" "PLATFORM")])
    JR.setField this "specialName" (<- JR.call l_hashMap "get_1" #[(<- JR.getStatic "DownloadItemData" "SPECIAL_NAME")])
    JR.setField this "version" (<- JR.call l_hashMap "get_1" #[(<- JR.getStatic "DownloadItemData" "VERSION")])
    JR.setField this "changes" (<- JR.call l_hashMap "get_1" #[(<- JR.getStatic "DownloadItemData" "CHANGES")])
    JR.setField this "licenseFile" (<- JR.call l_hashMap "get_1" #[(<- JR.getStatic "DownloadItemData" "LICENSE_FILE")])
    JR.setField this "file" (<- JR.call l_hashMap "get_1" #[(<- JR.getStatic "DownloadItemData" "FILE")])
    let mut l_value : JV := (<- JR.call l_hashMap "get_1" #[(<- JR.getStatic "DownloadItemData" "SIZE")])
    if JR.truth (JR.not (<- JR.call (<- JR.callStatic "StringValidationUtil" "getInstance_0" #[]) "isEmpty_1" #[l_value])) then
        JR.setField this "size" (<- JR.callStatic "Long" "valueOf_1" #[l_value])
        pure ()
    else
        JR.setField this "size" (<- JR.new "Long" #[(JV.int 0)])
        pure ()
    let mut l_validTime : JV := (<- JR.call l_hashMap "get_1" #[(<- JR.getStatic "DownloadItemData" "VALID_TIME")])
    if JR.truth (JR.not (<- JR.call (<- JR.callStatic "StringValidationUtil" "getInstance_0" #[]) "isEmpty_1" #[l_validTime])) then
        JR.setField this "validTime" (<- JR.callStatic "Long" "valueOf_1" #[l_validTime])
        pure ()
    else
        let mut l_totalYears : JV := (<- JR.call l_hashMap "get_1" #[(<- JR.getStatic "DownloadItemData" "VALID_TIME_YEARS")])
        let mut l_totalMonths : JV := (<- JR.call l_hashMap "get_1" #[(<- JR.getStatic "DownloadItemData" "VALID_TIME_MONTHS")])
        let mut l_totalDays : JV := (<- JR.call l_hashMap "get_1" #[(<- JR.getStatic "DownloadItemData" "VALID_TIME_DAYS")])
        let mut l_totalHours : JV := (<- JR.call l_hashMap "get_1" #[(<- JR.getStatic "DownloadItemData" "VALID_TIME_HOURS")])
        let mut l_totalMinutes : JV := (<- JR.call l_hashMap "get_1" #[(<- JR.getStatic "DownloadItemData" "VALID_TIME_MINUTES")])
        let mut l_totalSeconds : JV := (<- JR.call l_hashMap "get_1" #[(<- JR.getStatic "DownloadItemData" "VALID_TIME_SECONDS")])
        let mut l_totalTime : JV := (JR.asJ (<- JR.call (<- JR.callStatic "TimeUtil" "getInstance_0" #[]) "getTotalTime_6" #[l_totalYears, l_totalMonths, l_totalDays, l_totalHours, l_totalMinutes, l_totalSeconds]))
        JR.setField this "validTime" (<- JR.new "Long" #[l_totalTime])
        pure ()
    JR.setField this "retries" (<- JR.call l_hashMap "get_1" #[(<- JR.getStatic "DownloadItemData" "RETRIES")])
    pure this

initialize JR.registerClass {
    name := "DownloadableItem",
    javaName := "org.allbinary.business.user.commerce.inventory.item.download.DownloadableItem",
    super := "Object",
    interfaces := #[],
    isInterface := false,
    fields := #[("id", JV.null), ("basicItemId", JV.null), ("enabled", JV.null), ("system", JV.null), ("platform", JV.null), ("specialName", JV.null), ("version", JV.null), ("changes", JV.null), ("licenseFile", JV.null), ("file", JV.null), ("size", JV.null), ("validTime", JV.null), ("retries", JV.null)],
    statics := #[],
    methods := #[
        ("toVector_0", #[], false, m_toVector_0), 
        ("toHashMap_0", #[], false, m_toHashMap_0), 
        ("getId_0", #[], false, m_getId_0), 
        ("getSystem_0", #[], false, m_getSystem_0), 
        ("getPlatform_0", #[], false, m_getPlatform_0), 
        ("getSpecialName_0", #[], false, m_getSpecialName_0), 
        ("getVersion_0", #[], false, m_getVersion_0), 
        ("getChanges_0", #[], false, m_getChanges_0), 
        ("getLicenseFile_0", #[], false, m_getLicenseFile_0), 
        ("getFile_0", #[], false, m_getFile_0), 
        ("getSize_0", #[], false, m_getSize_0), 
        ("getValidTime_0", #[], false, m_getValidTime_0), 
        ("getRetries_0", #[], false, m_getRetries_0), 
        ("jinit_1", #["String"], false, jinit_1_String), 
        ("jinit_1", #["HashMap"], false, jinit_1_HashMap)],
    fieldInit := jfields,
    clinit := jclinit }

end jclass_DownloadableItem


