-- Generated Code Do Not Modify
-- package org.allbinary.game.score.remote
import AllBinaryJava
set_option linter.unusedVariables false
set_option maxHeartbeats 0
set_option maxRecDepth 20000


namespace jclass_RemoteHighScores

def jfields (this : JV) : JM JV := do
    JR.setField this "logUtil" (<- JR.callStatic "LogUtil" "getInstance_0" #[])
    JR.setField this "enumerationUtil" (<- JR.callStatic "EnumerationUtil" "getInstance_0" #[])
    JR.setField this "ASCENDING" (JV.str "ASCENDING")
    pure JV.null

def jclinit : JM JV := do
    JR.setStatic "RemoteHighScores" "hashTable" (<- JR.call (<- JR.callStatic "StdUtil" "getInstance_0" #[]) "createHashtable_0" #[])
    pure JV.null


def m_getInstance_6 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_abeClientInformation : JV := (JR.arg jargs 0)
    let mut l_softwareInformation : JV := (JR.arg jargs 1)
    let mut l_gameInfo : JV := (JR.arg jargs 2)
    let mut l_heading : JV := (JR.arg jargs 3)
    let mut l_columnTwoHeading : JV := (JR.arg jargs 4)
    let mut l_isAscending : JV := (JR.arg jargs 5)
    return (<- JR.callStatic "RemoteHighScores" "getInstancePreload_7" #[l_abeClientInformation, l_softwareInformation, l_gameInfo, l_heading, l_columnTwoHeading, l_isAscending, (JV.bool true)])


def m_getInstancePreload_7 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_abeClientInformation : JV := (JR.arg jargs 0)
    let mut l_softwareInformation : JV := (JR.arg jargs 1)
    let mut l_gameInfo : JV := (JR.arg jargs 2)
    let mut l_heading : JV := (JR.arg jargs 3)
    let mut l_columnTwoHeading : JV := (JR.arg jargs 4)
    let mut l_isAscending : JV := (JR.arg jargs 5)
    let mut l_preload : JV := (JR.arg jargs 6)
    let mut l_logUtil : JV := (<- JR.callStatic "LogUtil" "getInstance_0" #[])
    try
        let mut l_highScores : JV := (<- JR.call (<- JR.getStatic "RemoteHighScores" "hashTable") "get_1" #[l_gameInfo])
        if JR.truth (<- JR.eq l_highScores JV.null) then
            l_highScores := (<- JR.new "RemoteHighScores" #[l_abeClientInformation, l_softwareInformation, l_gameInfo, l_heading, l_columnTwoHeading, l_isAscending, l_preload])
            let _ := (<- JR.call (<- JR.getStatic "RemoteHighScores" "hashTable") "put_2" #[l_gameInfo, l_highScores])
            pure ()
        return l_highScores
    catch jex0 =>
        if (<- JR.isInstanceOfAny jex0 #["Exception"]) then
            let mut l_e : JV := jex0
            let mut l_commonStrings : JV := (<- JR.callStatic "CommonStrings" "getInstance_0" #[])
            let _ := (<- JR.call l_logUtil "put_4" #[(<- JR.getField l_commonStrings "EXCEPTION"), (<- JR.callStatic "RemoteErrorHighScoresSingletonFactory" "getInstance_0" #[]), (<- JR.getField l_commonStrings "GET_INSTANCE"), l_e])
            return (<- JR.callStatic "RemoteErrorHighScoresSingletonFactory" "getInstance_0" #[])
        else
            throw jex0
    pure JV.null


def m_addHighScore_1 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_newHighScore : JV := (JR.arg jargs 0)
    let _ := (<- JR.call (<- JR.callStatic "RemoteHighScoresSubmissionProcessorFactory" "getInstance_0" #[]) "process_3" #[this, (<- JR.getField this "abeClientInformation"), l_newHighScore])
    pure JV.null


def m_update_1 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_hashtable : JV := (JR.arg jargs 0)
    let _ := (<- JR.call (<- JR.callInherited this "RemoteHighScores" "getList_0" #[]) "clear_0" #[])
    let mut l_vector : JV := (<- JR.call l_hashtable "get_1" #[(<- JR.getField (<- JR.callStatic "RemoteHighScoresData" "getInstance_0" #[]) "HIGH_SCORES")])
    if JR.truth (<- JR.ne l_vector JV.null) then
        let mut l_size : JV := (JR.asI (<- JR.call l_vector "size_0" #[]))
        if true then
            let mut l_index : JV := (JR.asI (JV.int 0))
            repeat
                if !(JR.truth (<- JR.lt l_index l_size)) then break
                let mut l_highScoreVector : JV := (<- JR.call l_vector "get_1" #[l_index])
                let mut l_displayName : JV := (<- JR.call l_highScoreVector "get_1" #[(JV.int 0)])
                let mut l_score : JV := (<- JR.call l_highScoreVector "get_1" #[(JV.int 1)])
                let mut l_longScore : JV := (JR.asJ (<- JR.callStatic "Long" "parseLong_1" #[l_score]))
                let mut l_highScore : JV := (<- JR.new "HighScore" #[(JV.int (-1)), l_displayName, JV.null, l_longScore])
                let _ := (<- JR.call (<- JR.callInherited this "RemoteHighScores" "getList_0" #[]) "add_1" #[l_highScore])
                l_index := (JR.inc l_index)
                pure ()
            pure ()
        pure ()
    else
        let mut l_NEXT_ELEMENT : JV := (<- JR.call (<- JR.call (<- JR.call (<- JR.new "StringMaker" #[]) "append_1" #[(<- JR.getField (<- JR.callStatic "CommonLabels" "getInstance_0" #[]) "NEXT")]) "append_1" #[(JV.str "Element: ")]) "toString_0" #[])
        let mut l_commonStrings : JV := (<- JR.callStatic "CommonStrings" "getInstance_0" #[])
        let mut l_enumeration : JV := (<- JR.call l_hashtable "elements_0" #[])
        let mut l_nextElement : JV := JV.null
        repeat
            if !(JR.truth (<- JR.call (<- JR.getField this "enumerationUtil") "hasMoreElements_1" #[l_enumeration])) then break
            l_nextElement := (<- JR.call (<- JR.getField this "enumerationUtil") "nextElement_1" #[l_enumeration])
            let _ := (<- JR.call (<- JR.getField this "logUtil") "putF_3" #[(<- JR.concat l_NEXT_ELEMENT l_nextElement), this, (<- JR.getField l_commonStrings "PROCESS")])
            pure ()
        pure ()
    pure JV.null


def m_setAscending_1 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_ascending : JV := (JR.arg jargs 0)
    JR.setField this "ascending" l_ascending
    pure JV.null


def m_getAscending_0 (this : JV) (jargs : Array JV) : JM JV := do
    return (<- JR.getField this "ascending")


def m_getSoftwareInformation_0 (this : JV) (jargs : Array JV) : JM JV := do
    return (<- JR.getField this "softwareInformation")


def jinit_7 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_abeClientInformation : JV := (JR.arg jargs 0)
    let mut l_softwareInformation : JV := (JR.arg jargs 1)
    let mut l_gameInfo : JV := (JR.arg jargs 2)
    let mut l_heading : JV := (JR.arg jargs 3)
    let mut l_columnTwoHeading : JV := (JR.arg jargs 4)
    let mut l_ascending : JV := (JR.arg jargs 5)
    let mut l_preload : JV := (JR.arg jargs 6)
    let _ <- JR.superInit "HighScores" this #[(<- JR.call l_gameInfo "toString_0" #[]), l_heading, l_columnTwoHeading]
    let _ <- jfields this
    JR.setField this "abeClientInformation" l_abeClientInformation
    JR.setField this "softwareInformation" l_softwareInformation
    let _ := (<- JR.call this "setAscending_1" #[l_ascending])
    if JR.truth l_preload then
        let _ := (<- JR.call (<- JR.callStatic "RemoteHighScoresProcessorFactory" "getInstance_0" #[]) "process_3" #[this, (<- JR.getField this "abeClientInformation"), l_gameInfo])
        pure ()
    pure this

initialize JR.registerClass {
    name := "RemoteHighScores",
    javaName := "org.allbinary.game.score.remote.RemoteHighScores",
    super := "HighScores",
    interfaces := #[],
    isInterface := false,
    fields := #[("logUtil", JV.null), ("enumerationUtil", JV.null), ("abeClientInformation", JV.null), ("softwareInformation", JV.null), ("ascending", JV.null), ("ASCENDING", JV.null)],
    statics := #[("hashTable", JV.null)],
    methods := #[
        ("getInstance_6", #["AbeClientInformationInterface", "SoftwareInformation", "GameInfo", "String", "String", "Boolean"], true, m_getInstance_6), 
        ("getInstancePreload_7", #["AbeClientInformationInterface", "SoftwareInformation", "GameInfo", "String", "String", "Boolean", "boolean"], true, m_getInstancePreload_7), 
        ("addHighScore_1", #["HighScore"], false, m_addHighScore_1), 
        ("update_1", #["ABHashtable"], false, m_update_1), 
        ("setAscending_1", #["Boolean"], false, m_setAscending_1), 
        ("getAscending_0", #[], false, m_getAscending_0), 
        ("getSoftwareInformation_0", #[], false, m_getSoftwareInformation_0), 
        ("jinit_7", #["AbeClientInformationInterface", "SoftwareInformation", "GameInfo", "String", "String", "Boolean", "boolean"], false, jinit_7)],
    fieldInit := jfields,
    clinit := jclinit }

end jclass_RemoteHighScores


