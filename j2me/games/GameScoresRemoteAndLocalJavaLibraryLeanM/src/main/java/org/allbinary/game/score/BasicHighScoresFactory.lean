-- Generated Code Do Not Modify
-- package org.allbinary.game.score
import AllBinaryJava
set_option linter.unusedVariables false
set_option maxHeartbeats 0
set_option maxRecDepth 20000


namespace jclass_BasicHighScoresFactory

def jfields (this : JV) : JM JV := do
    JR.setField this "logUtil" (<- JR.callStatic "LogUtil" "getInstance_0" #[])
    JR.setField this "highScoresArray" (<- JR.newArray "L" 1 #[(JV.int 2)])
    JR.setField this "TOP" (JV.str "Top")
    JR.setField this "SCORES" (JV.str "Scores")
    JR.setField this "PERSONAL_HIGH_SCORES" (JV.str "Personal Top Scores")
    JR.setField this "WORLD_TOP_SCORES" (JV.str "World Top Scores")
    JR.setField this "FETCH" (JV.str "fetchHighScores")
    pure JV.null

def jclinit : JM JV := do
    pure JV.null


def m_fetchHighScores_2 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_gameInfo : JV := (JR.arg jargs 0)
    let mut l_highScoresResultsListener : JV := (JR.arg jargs 1)
    let _ := (<- JR.call (<- JR.getField this "logUtil") "putF_3" #[(JV.str "Getting Remote/Local HighScores"), this, (<- JR.getField this "FETCH")])
    let _ := (<- JR.call this "fetchHighScoresPreload_3" #[l_gameInfo, l_highScoresResultsListener, (JV.bool true)])
    pure JV.null


def m_fetchHighScoresPreload_3 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_gameInfo : JV := (JR.arg jargs 0)
    let mut l_highScoresResultsListener : JV := (JR.arg jargs 1)
    let mut l_preload : JV := (JR.arg jargs 2)
    let _ := (<- JR.call (<- JR.callStatic "SecondaryThreadPool" "getInstance_0" #[]) "runTask_1" #[(<- JR.newWith "BasicHighScoresFactory_jAnon1" this #[("jc_gameInfo", l_gameInfo), ("jc_preload", l_preload), ("jc_highScoresResultsListener", l_highScoresResultsListener)] #[])])
    pure JV.null


def m_createHighScoresHelper_0 (this : JV) (jargs : Array JV) : JM JV := do
    return (<- JR.new "HighScoresHelper2" #[])


def m_loaded_1 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_index2 : JV := (JR.asI (JR.arg jargs 0))
    if JR.truth (<- JR.ge l_index2 (JV.int 0)) then
        return (JV.bool true)
    return (JV.bool false)


def jinit_2 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_abeClientInformation : JV := (JR.arg jargs 0)
    let mut l_softwareInformation : JV := (JR.arg jargs 1)
    let _ <- JR.superInit "HighScoresBase" this #[]
    let _ <- jfields this
    JR.setField this "abeClientInformation" l_abeClientInformation
    JR.setField this "softwareInformation" l_softwareInformation
    pure this

initialize JR.registerClass {
    name := "BasicHighScoresFactory",
    javaName := "org.allbinary.game.score.BasicHighScoresFactory",
    super := "HighScoresBase",
    interfaces := #[],
    isInterface := false,
    fields := #[("logUtil", JV.null), ("abeClientInformation", JV.null), ("softwareInformation", JV.null), ("highScoresArray", JV.null), ("TOP", JV.null), ("SCORES", JV.null), ("PERSONAL_HIGH_SCORES", JV.null), ("WORLD_TOP_SCORES", JV.null), ("FETCH", JV.null)],
    statics := #[],
    methods := #[
        ("fetchHighScores_2", #["GameInfo", "HighScoresResultsListener"], false, m_fetchHighScores_2), 
        ("fetchHighScoresPreload_3", #["GameInfo", "HighScoresResultsListener", "boolean"], false, m_fetchHighScoresPreload_3), 
        ("createHighScoresHelper_0", #[], false, m_createHighScoresHelper_0), 
        ("loaded_1", #["int"], true, m_loaded_1), 
        ("jinit_2", #["AbeClientInformationInterface", "SoftwareInformation"], false, jinit_2)],
    fieldInit := jfields,
    clinit := jclinit }

end jclass_BasicHighScoresFactory


namespace jclass_BasicHighScoresFactory_jAnon1

def jfields (this : JV) : JM JV := do
    pure JV.null

def jclinit : JM JV := do
    pure JV.null


def m_run_0 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_logUtil : JV := (<- JR.callStatic "LogUtil" "getInstance_0" #[])
    try
        let _ := (<- JR.call l_logUtil "putF_3" #[(<- JR.getField (<- JR.getField (<- JR.outer this 1) "commonStrings") "START"), this, (<- JR.getField (<- JR.outer this 1) "FETCH")])
        JR.aset (<- JR.getField (<- JR.outer this 1) "highScoresArray") (JV.int 0) (<- JR.callStatic "RecordStoreHighScores" "getInstance_6" #[(<- JR.getField (<- JR.outer this 1) "abeClientInformation"), (<- JR.getField this "jc_gameInfo"), (<- JR.getField (<- JR.outer this 1) "TOP"), (<- JR.getField (<- JR.outer this 1) "PERSONAL_HIGH_SCORES"), (<- JR.getField (<- JR.outer this 1) "SCORES"), (<- JR.new "ScoreComparator" #[(JV.bool true)])])
        let mut l_gameType : JV := (<- JR.call (<- JR.getField this "jc_gameInfo") "getGameType_0" #[])
        let mut l_gameTypeFactory : JV := (<- JR.callStatic "GameTypeFactory" "getInstance_0" #[])
        let mut l_gameInfo2 : JV := (<- JR.getField this "jc_gameInfo")
        if JR.truth (<- JR.cor (<- JR.eq l_gameType (<- JR.getField l_gameTypeFactory "SINGLE_PLAYER")) (do pure (<- JR.eq l_gameType (<- JR.getField l_gameTypeFactory "BOT")))) then
            l_gameInfo2 := (<- JR.getField (<- JR.callStatic "BasicHighScoresGameInfoFactory" "getInstance_0" #[]) "SINGLE_PLAYER_SERVER")
            pure ()
        else
            if JR.truth (<- JR.eq l_gameType (<- JR.getField l_gameTypeFactory "MULTI_PLAYER")) then
                l_gameInfo2 := (<- JR.getField (<- JR.callStatic "BasicHighScoresGameInfoFactory" "getInstance_0" #[]) "MULTI_PLAYER_SERVER")
                pure ()
        JR.aset (<- JR.getField (<- JR.outer this 1) "highScoresArray") (JV.int 1) (<- JR.callStatic "RemoteHighScores" "getInstancePreload_7" #[(<- JR.getField (<- JR.outer this 1) "abeClientInformation"), (<- JR.getField (<- JR.outer this 1) "softwareInformation"), l_gameInfo2, (<- JR.getField (<- JR.outer this 1) "WORLD_TOP_SCORES"), (<- JR.getField (<- JR.outer this 1) "SCORES"), (<- JR.getField (<- JR.callStatic "BooleanFactory" "getInstance_0" #[]) "FALSE"), (<- JR.getField this "jc_preload")])
        let _ := (<- JR.call l_logUtil "putF_3" #[(<- JR.getField (<- JR.getField (<- JR.outer this 1) "commonStrings") "END"), this, (<- JR.getField (<- JR.outer this 1) "FETCH")])
        JR.setField (<- JR.callStatic "LastFetchHighScoresFactory" "getInstance_0" #[]) "highScoresArray" (<- JR.getField (<- JR.outer this 1) "highScoresArray")
        let _ := (<- JR.call (<- JR.getField this "jc_highScoresResultsListener") "setHighScoresArray_1" #[(<- JR.getField (<- JR.outer this 1) "highScoresArray")])
        pure ()
    catch jex0 =>
        if (<- JR.isInstanceOfAny jex0 #["Exception"]) then
            let mut l_e : JV := jex0
            let _ := (<- JR.call l_logUtil "put_4" #[(<- JR.getField (<- JR.getInherited this "BasicHighScoresFactory_jAnon1" "commonStrings") "EXCEPTION"), this, (<- JR.getField (<- JR.outer this 1) "FETCH"), l_e])
            pure ()
        else
            throw jex0
    pure JV.null


def jinit_0 (this : JV) (jargs : Array JV) : JM JV := do
    let _ <- JR.superInit "ARunnable" this jargs
    let _ <- jfields this
    pure this

initialize JR.registerClass {
    name := "BasicHighScoresFactory_jAnon1",
    javaName := "org.allbinary.game.score.BasicHighScoresFactory$1",
    super := "ARunnable",
    interfaces := #[],
    isInterface := false,
    fields := #[("jouter", JV.null), ("jc_gameInfo", JV.null), ("jc_preload", JV.null), ("jc_highScoresResultsListener", JV.null)],
    statics := #[],
    methods := #[
        ("run_0", #[], false, m_run_0), 
        ("jinit_0", #[], false, jinit_0)],
    fieldInit := jfields,
    clinit := jclinit }

end jclass_BasicHighScoresFactory_jAnon1


