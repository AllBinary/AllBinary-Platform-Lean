-- Generated Code Do Not Modify
-- package org.allbinary.input.automation.module.game
import AllBinaryJava
set_option linter.unusedVariables false
set_option maxHeartbeats 0
set_option maxRecDepth 20000


namespace jclass_GraphicsAnalysisUtil

def jfields (this : JV) : JM JV := do
    pure JV.null

def jclinit : JM JV := do
    pure JV.null


def m_getNominator_4 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_bufferedImage : JV := (JR.arg jargs 0)
    let mut l_min_x : JV := (JR.arg jargs 1)
    let mut l_max_x : JV := (JR.arg jargs 2)
    let mut l_y : JV := (JR.arg jargs 3)
    if true then
        let mut l_index : JV := (JR.asI (<- JR.call l_max_x "intValue_0" #[]))
        repeat
            if !(JR.truth (<- JR.gt l_index (<- JR.call l_min_x "intValue_0" #[]))) then break
            let mut l_colorInteger : JV := (<- JR.callStatic "Integer" "valueOf_1" #[(<- JR.call l_bufferedImage "getRGB_2" #[l_index, (<- JR.call l_y "intValue_0" #[])])])
            let mut l_automaticCacheInterface : JV := (<- JR.callStatic "ColorCacheFactory" "getInstance_0" #[])
            let mut l_colorCacheable : JV := (<- JR.call l_automaticCacheInterface "get_1" #[l_colorInteger])
            let mut l_color : JV := (<- JR.call l_colorCacheable "getColor_0" #[])
            if JR.truth (<- JR.cand (<- JR.cand (<- JR.lt (<- JR.call l_color "getRed_0" #[]) (<- JR.getStatic "GraphicsAnalysisUtil" "MAX")) (do pure (<- JR.lt (<- JR.call l_color "getGreen_0" #[]) (<- JR.getStatic "GraphicsAnalysisUtil" "MAX")))) (do pure (<- JR.lt (<- JR.call l_color "getBlue_0" #[]) (<- JR.getStatic "GraphicsAnalysisUtil" "MAX")))) then
                pure ()
            else
                return (JR.asD (JR.toD (<- JR.sub l_index (<- JR.call l_min_x "intValue_0" #[]))))
            l_index := (JR.castLike l_index (<- JR.sub l_index (JV.int 1)))
            pure ()
        pure ()
    return (JR.asD (JV.double 0.0))


def jinit_0 (this : JV) (jargs : Array JV) : JM JV := do
    let _ <- JR.superInit "Object" this #[]
    let _ <- jfields this
    pure this

initialize JR.registerClass {
    name := "GraphicsAnalysisUtil",
    javaName := "org.allbinary.input.automation.module.game.GraphicsAnalysisUtil",
    super := "Object",
    interfaces := #[],
    isInterface := false,
    fields := #[],
    statics := #[("MAX", (JR.asI (JV.int 122)))],
    methods := #[
        ("getNominator_4", #["BufferedImage", "Integer", "Integer", "Integer"], true, m_getNominator_4), 
        ("jinit_0", #[], false, jinit_0)],
    fieldInit := jfields,
    clinit := jclinit }

end jclass_GraphicsAnalysisUtil


