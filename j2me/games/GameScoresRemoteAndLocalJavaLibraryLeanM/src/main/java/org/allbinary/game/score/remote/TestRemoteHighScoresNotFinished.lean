-- Generated Code Do Not Modify
-- package org.allbinary.game.score.remote
import AllBinaryJava
set_option linter.unusedVariables false
set_option maxHeartbeats 0
set_option maxRecDepth 20000


namespace jclass_TestRemoteHighScoresNotFinished

def jfields (this : JV) : JM JV := do
    pure JV.null

def jclinit : JM JV := do
    pure JV.null


def m_main_1 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_args : JV := (JR.arg jargs 0)
    let _ := (<- JR.new "TestRemoteHighScoresNotFinished" #[])
    pure JV.null


def jinit_0 (this : JV) (jargs : Array JV) : JM JV := do
    let _ <- JR.superInit "Object" this #[]
    let _ <- jfields this
    pure this

initialize JR.registerClass {
    name := "TestRemoteHighScoresNotFinished",
    javaName := "org.allbinary.game.score.remote.TestRemoteHighScoresNotFinished",
    super := "Object",
    interfaces := #[],
    isInterface := false,
    fields := #[],
    statics := #[("PATH", (JV.str "G:\\mnt\\bc\\mydev\\work\\allbinary_src\\licensing\\data\\"))],
    methods := #[
        ("main_1", #["StringArr"], true, m_main_1), 
        ("jinit_0", #[], false, jinit_0)],
    fieldInit := jfields,
    clinit := jclinit }

end jclass_TestRemoteHighScoresNotFinished


