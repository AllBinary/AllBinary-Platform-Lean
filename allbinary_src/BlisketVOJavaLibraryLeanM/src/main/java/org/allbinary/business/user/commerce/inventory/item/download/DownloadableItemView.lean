-- Generated Code Do Not Modify
-- package org.allbinary.business.user.commerce.inventory.item.download
import AllBinaryJava
set_option linter.unusedVariables false
set_option maxHeartbeats 0
set_option maxRecDepth 20000


namespace jclass_DownloadableItemView

def jfields (this : JV) : JM JV := do
    JR.setField this "logUtil" (<- JR.callStatic "LogUtil" "getInstance_0" #[])
    JR.setField this "commonStrings" (<- JR.callStatic "CommonStrings" "getInstance_0" #[])
    pure JV.null

def jclinit : JM JV := do
    pure JV.null


def m_toXmlNode_1 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_document : JV := (JR.arg jargs 0)
    if JR.truth (<- JR.call (<- JR.getStatic "LogConfigTypes" "LOGGING") "contains_1" #[(<- JR.getField (<- JR.callStatic "LogConfigTypeFactory" "getInstance_0" #[]) "PRODUCTSEARCHLOGGING")]) then
        let _ := (<- JR.call (<- JR.getField this "logUtil") "putF_3" #[(<- JR.getField (<- JR.getField this "commonStrings") "START"), this, (JV.str "toXmlNode")])
        pure ()
    let mut l_hashMap : JV := (<- JR.call (<- JR.getField this "downloadableItem") "toHashMap_0" #[])
    let mut l_totalTime : JV := (JR.asJ (<- JR.call (<- JR.call (<- JR.getField this "downloadableItem") "getValidTime_0" #[]) "longValue_0" #[]))
    let mut l_calendar : JV := (<- JR.callStatic "Calendar" "getInstance_0" #[])
    let mut l_year : JV := (JR.asI (<- JR.call l_calendar "get_1" #[(<- JR.getStatic "Calendar" "YEAR")]))
    let mut l_month : JV := (JR.asI (<- JR.call l_calendar "get_1" #[(<- JR.getStatic "Calendar" "MONTH")]))
    let mut l_day : JV := (JR.asI (<- JR.call l_calendar "get_1" #[(<- JR.getStatic "Calendar" "DAY_OF_MONTH")]))
    let mut l_hour : JV := (JR.asI (<- JR.call l_calendar "get_1" #[(<- JR.getStatic "Calendar" "HOUR")]))
    let mut l_minute : JV := (JR.asI (<- JR.call l_calendar "get_1" #[(<- JR.getStatic "Calendar" "MINUTE")]))
    let mut l_second : JV := (JR.asI (<- JR.call l_calendar "get_1" #[(<- JR.getStatic "Calendar" "SECOND")]))
    let _ := (<- JR.call l_calendar "setTimeInMillis_1" #[(<- JR.add (<- JR.call l_calendar "getTimeInMillis_0" #[]) l_totalTime)])
    let mut l_yearDelta : JV := (JR.asI (<- JR.call l_calendar "get_1" #[(<- JR.getStatic "Calendar" "YEAR")]))
    let mut l_monthDelta : JV := (JR.asI (<- JR.call l_calendar "get_1" #[(<- JR.getStatic "Calendar" "MONTH")]))
    let mut l_dayDelta : JV := (JR.asI (<- JR.call l_calendar "get_1" #[(<- JR.getStatic "Calendar" "DAY_OF_MONTH")]))
    let mut l_hourDelta : JV := (JR.asI (<- JR.call l_calendar "get_1" #[(<- JR.getStatic "Calendar" "HOUR")]))
    let mut l_minuteDelta : JV := (JR.asI (<- JR.call l_calendar "get_1" #[(<- JR.getStatic "Calendar" "MINUTE")]))
    let mut l_secondDelta : JV := (JR.asI (<- JR.call l_calendar "get_1" #[(<- JR.getStatic "Calendar" "SECOND")]))
    let _ := (<- JR.call l_hashMap "put_2" #[(<- JR.getStatic "DownloadItemData" "VALID_TIME_YEARS"), (<- JR.callStatic "Integer" "valueOf_1" #[(<- JR.sub l_yearDelta l_year)])])
    let _ := (<- JR.call l_hashMap "put_2" #[(<- JR.getStatic "DownloadItemData" "VALID_TIME_MONTHS"), (<- JR.callStatic "Integer" "valueOf_1" #[(<- JR.sub l_monthDelta l_month)])])
    let _ := (<- JR.call l_hashMap "put_2" #[(<- JR.getStatic "DownloadItemData" "VALID_TIME_DAYS"), (<- JR.callStatic "Integer" "valueOf_1" #[(<- JR.sub l_dayDelta l_day)])])
    let _ := (<- JR.call l_hashMap "put_2" #[(<- JR.getStatic "DownloadItemData" "VALID_TIME_HOURS"), (<- JR.callStatic "Integer" "valueOf_1" #[(<- JR.sub l_hourDelta l_hour)])])
    let _ := (<- JR.call l_hashMap "put_2" #[(<- JR.getStatic "DownloadItemData" "VALID_TIME_MINUTES"), (<- JR.callStatic "Integer" "valueOf_1" #[(<- JR.sub l_minuteDelta l_minute)])])
    let _ := (<- JR.call l_hashMap "put_2" #[(<- JR.getStatic "DownloadItemData" "VALID_TIME_SECONDS"), (<- JR.callStatic "Integer" "valueOf_1" #[(<- JR.sub l_secondDelta l_second)])])
    let mut l_keySet : JV := (<- JR.call l_hashMap "keySet_0" #[])
    let mut l_node : JV := (<- JR.call l_document "createElement_1" #[(<- JR.getStatic "DownloadItemData" "NAME")])
    let mut l_stringUtil : JV := (<- JR.callStatic "StringUtil" "getInstance_0" #[])
    let mut l_nameArray : JV := (<- JR.call l_keySet "toArray_0" #[])
    let mut l_size : JV := (JR.asI (<- JR.alen l_nameArray))
    if true then
        let mut l_index : JV := (JR.asI (JV.int 0))
        repeat
            if !(JR.truth (<- JR.lt l_index l_size)) then break
            let mut l_name : JV := (<- JR.aget l_nameArray l_index)
            let mut l_value : JV := (<- JR.call l_hashMap "get_1" #[l_name])
            l_value := (<- JR.call l_stringUtil "getNonNull_1" #[l_value])
            let _ := (<- JR.call l_node "appendChild_1" #[(<- JR.callStatic "ModDomHelper" "createNameValueNodes_3" #[l_document, l_name, l_value])])
            l_index := (JR.inc l_index)
            pure ()
        pure ()
    return l_node


def m_toXmlDoc_0 (this : JV) (jargs : Array JV) : JM JV := do
    return JV.null


def m_view_0 (this : JV) (jargs : Array JV) : JM JV := do
    return JV.null


def jinit_1 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_downloadableItem : JV := (JR.arg jargs 0)
    let _ <- JR.superInit "Object" this #[]
    let _ <- jfields this
    JR.setField this "downloadableItem" l_downloadableItem
    pure this

initialize JR.registerClass {
    name := "DownloadableItemView",
    javaName := "org.allbinary.business.user.commerce.inventory.item.download.DownloadableItemView",
    super := "Object",
    interfaces := #["DomNodeInterface"],
    isInterface := false,
    fields := #[("logUtil", JV.null), ("commonStrings", JV.null), ("downloadableItem", JV.null)],
    statics := #[],
    methods := #[
        ("toXmlNode_1", #["Document"], false, m_toXmlNode_1), 
        ("toXmlDoc_0", #[], false, m_toXmlDoc_0), 
        ("view_0", #[], false, m_view_0), 
        ("jinit_1", #["DownloadableItem"], false, jinit_1)],
    fieldInit := jfields,
    clinit := jclinit }

end jclass_DownloadableItemView


