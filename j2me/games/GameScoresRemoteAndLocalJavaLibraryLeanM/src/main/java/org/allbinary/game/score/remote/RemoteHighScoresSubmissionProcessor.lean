-- Generated Code Do Not Modify
-- package org.allbinary.game.score.remote
import AllBinaryJava
set_option linter.unusedVariables false
set_option maxHeartbeats 0
set_option maxRecDepth 20000


namespace jclass_RemoteHighScoresSubmissionProcessor

def jfields (this : JV) : JM JV := do
    JR.setField this "logUtil" (<- JR.callStatic "LogUtil" "getInstance_0" #[])
    JR.setField this "commonStrings" (<- JR.callStatic "CommonStrings" "getInstance_0" #[])
    JR.setField this "noCrypt" (<- JR.new "NoCrypt" #[])
    pure JV.null

def jclinit : JM JV := do
    pure JV.null


def m_process_3 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_remoteHighScores : JV := (JR.arg jargs 0)
    let mut l_abeClientInformation : JV := (JR.arg jargs 1)
    let mut l_highScore : JV := (JR.arg jargs 2)
    try
        let _ := (<- JR.call (<- JR.getField this "logUtil") "putF_3" #[(JV.str "Begin Remote HighScores Submission"), this, (<- JR.getField (<- JR.getField this "commonStrings") "PROCESS")])
        let mut l_gameInfoData : JV := (<- JR.callStatic "GameInfoData" "getInstance_0" #[])
        let mut l_hashtable : JV := (<- JR.call l_abeClientInformation "toHashtable_0" #[])
        let _ := (<- JR.call (<- JR.callStatic "HashtableUtil" "getInstance_0" #[]) "putAll_2" #[(<- JR.call (<- JR.call l_highScore "getGameInfo_0" #[]) "toHashtable_0" #[]), l_hashtable])
        let _ := (<- JR.call l_hashtable "put_2" #[(<- JR.getField (<- JR.callStatic "RemoteHighScoresData" "getInstance_0" #[]) "CUSTOMER_USER_NAME"), (JV.str "None")])
        let _ := (<- JR.call l_hashtable "put_2" #[(<- JR.getField (<- JR.callStatic "RemoteHighScoresData" "getInstance_0" #[]) "DISPLAY_NAME"), (<- JR.call l_highScore "getName_0" #[])])
        let _ := (<- JR.call l_hashtable "put_2" #[(<- JR.getField l_gameInfoData "SOFTWARE_INFORMATION"), (<- JR.call (<- JR.call l_remoteHighScores "getSoftwareInformation_0" #[]) "toString_0" #[])])
        let _ := (<- JR.call l_hashtable "put_2" #[(<- JR.getField l_remoteHighScores "ASCENDING"), (<- JR.call (<- JR.call l_remoteHighScores "getAscending_0" #[]) "toString_0" #[])])
        let mut l_displayInfoSingleton : JV := (<- JR.callStatic "DisplayInfoSingleton" "getInstance_0" #[])
        let _ := (<- JR.call l_hashtable "put_2" #[(<- JR.getField l_displayInfoSingleton "ORIENTATION"), (<- JR.call (<- JR.callStatic "BooleanFactory" "getInstance_0" #[]) "toStringb_1" #[(<- JR.call l_displayInfoSingleton "isPortrait_0" #[])])])
        let _ := (<- JR.call l_hashtable "put_2" #[(<- JR.getField (<- JR.callStatic "RemoteHighScoresData" "getInstance_0" #[]) "GAME_CONFIGURATION"), (<- JR.call (<- JR.callStatic "GameConfigurationCentral" "getInstance_0" #[]) "toString_0" #[])])
        let _ := (<- JR.call l_hashtable "put_2" #[(<- JR.getField (<- JR.callStatic "RemoteHighScoresData" "getInstance_0" #[]) "SCORE"), (<- JR.callStatic "Long" "toString_1" #[(<- JR.call l_highScore "getScore_0" #[])])])
        if JR.truth (<- JR.getStatic "XmlRpcAbeClient" "isOnline") then
            let mut l_resultHashtable : JV := (<- JR.call (<- JR.new "XmlRpcRemoteHighScoresClient" #[l_abeClientInformation, (JV.str "highscoresubmissionservicessl.php"), (JV.str "HighScoreSubmissionService.process")]) "get_2" #[l_hashtable, (<- JR.getField this "noCrypt")])
            let _ := (<- JR.call l_remoteHighScores "update_1" #[l_resultHashtable])
            pure ()
        pure ()
    catch jex0 =>
        if (<- JR.isInstanceOfAny jex0 #["Exception"]) then
            let mut l_e : JV := jex0
            let _ := (<- JR.call (<- JR.getField this "logUtil") "put_4" #[(<- JR.getField (<- JR.getField this "commonStrings") "EXCEPTION"), this, (<- JR.getField (<- JR.getField this "commonStrings") "PROCESS"), l_e])
            pure ()
        else
            throw jex0
    pure JV.null


def jinit_0 (this : JV) (jargs : Array JV) : JM JV := do
    let _ <- JR.superInit "Object" this #[]
    let _ <- jfields this
    pure this

initialize JR.registerClass {
    name := "RemoteHighScoresSubmissionProcessor",
    javaName := "org.allbinary.game.score.remote.RemoteHighScoresSubmissionProcessor",
    super := "Object",
    interfaces := #["RemoteHighScoresSubmissionProcessorInterface"],
    isInterface := false,
    fields := #[("logUtil", JV.null), ("commonStrings", JV.null), ("noCrypt", JV.null)],
    statics := #[],
    methods := #[
        ("process_3", #["RemoteHighScores", "AbeClientInformationInterface", "HighScore"], false, m_process_3), 
        ("jinit_0", #[], false, jinit_0)],
    fieldInit := jfields,
    clinit := jclinit }

end jclass_RemoteHighScoresSubmissionProcessor


