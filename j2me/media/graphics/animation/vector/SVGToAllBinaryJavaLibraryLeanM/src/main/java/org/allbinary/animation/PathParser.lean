-- Generated Code Do Not Modify
-- package org.allbinary.animation
import AllBinaryJava
set_option linter.unusedVariables false
set_option maxHeartbeats 0
set_option maxRecDepth 20000


namespace jclass_PathParser

def jfields (this : JV) : JM JV := do
    pure JV.null

def jclinit : JM JV := do
    pure JV.null


def m_tokenize_1 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_d : JV := (JR.arg jargs 0)
    let mut l_tokens : JV := (<- JR.new "BasicArrayListD" #[])
    let mut l_sb : JV := (<- JR.new "StringBuffer" #[])
    if true then
        let mut l_i : JV := (JR.asI (JV.int 0))
        repeat
            if !(JR.truth (<- JR.lt l_i (<- JR.call l_d "length_0" #[]))) then break
            let mut l_c : JV := (JR.asC (<- JR.call l_d "charAt_1" #[l_i]))
            if JR.truth (<- JR.cor (<- JR.cor (<- JR.cor (<- JR.cor (<- JR.eq l_c (JV.char 32)) (do pure (<- JR.eq l_c (JV.char 44)))) (do pure (<- JR.eq l_c (JV.char 9)))) (do pure (<- JR.eq l_c (JV.char 10)))) (do pure (<- JR.eq l_c (JV.char 13)))) then
                if JR.truth (<- JR.gt (<- JR.call l_sb "length_0" #[]) (JV.int 0)) then
                    let _ := (<- JR.call l_tokens "add_1" #[(<- JR.call l_sb "toString_0" #[])])
                    let _ := (<- JR.call l_sb "setLength_1" #[(JV.int 0)])
                    pure ()
                pure ()
            else
                if JR.truth (<- JR.cor (<- JR.cor (<- JR.cor (<- JR.cor (<- JR.cor (<- JR.cor (<- JR.cor (<- JR.cor (<- JR.cor (<- JR.eq l_c (JV.char 77)) (do pure (<- JR.eq l_c (JV.char 109)))) (do pure (<- JR.eq l_c (JV.char 76)))) (do pure (<- JR.eq l_c (JV.char 108)))) (do pure (<- JR.eq l_c (JV.char 86)))) (do pure (<- JR.eq l_c (JV.char 118)))) (do pure (<- JR.eq l_c (JV.char 67)))) (do pure (<- JR.eq l_c (JV.char 99)))) (do pure (<- JR.eq l_c (JV.char 90)))) (do pure (<- JR.eq l_c (JV.char 122)))) then
                    if JR.truth (<- JR.gt (<- JR.call l_sb "length_0" #[]) (JV.int 0)) then
                        let _ := (<- JR.call l_tokens "add_1" #[(<- JR.call l_sb "toString_0" #[])])
                        let _ := (<- JR.call l_sb "setLength_1" #[(JV.int 0)])
                        pure ()
                    let _ := (<- JR.call l_tokens "add_1" #[(<- JR.callStatic "String" "valueOf_1" #[l_c])])
                    pure ()
                else
                    let _ := (<- JR.call l_sb "append_1" #[l_c])
                    pure ()
            l_i := (JR.inc l_i)
            pure ()
        pure ()
    if JR.truth (<- JR.gt (<- JR.call l_sb "length_0" #[]) (JV.int 0)) then
        let _ := (<- JR.call l_tokens "add_1" #[(<- JR.call l_sb "toString_0" #[])])
        pure ()
    let mut l_res : JV := (<- JR.newArray "L" 1 #[(<- JR.call l_tokens "size_0" #[])])
    let _ := (<- JR.call l_tokens "toArrayType_1" #[l_res])
    return l_res


def m_parsePath_4 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_d : JV := (JR.arg jargs 0)
    let mut l_outX : JV := (JR.arg jargs 1)
    let mut l_outY : JV := (JR.arg jargs 2)
    let mut l_maxPoints : JV := (JR.asI (JR.arg jargs 3))
    let mut l_tokens : JV := (<- JR.callStatic "PathParser" "tokenize_1" #[l_d])
    let mut l_count : JV := (<- JR.arrayOf "I" #[(JV.int 0)])
    let mut l_fixedPoint : JV := (<- JR.callStatic "FixedPoint" "getInstance_0" #[])
    let mut l_curX : JV := (JR.asI (JV.int 0))
    let mut l_curY : JV := (JR.asI (JV.int 0))
    let mut l_startX : JV := (JR.asI (JV.int 0))
    let mut l_startY : JV := (JR.asI (JV.int 0))
    let mut l_idx : JV := (JR.asI (JV.int 0))
    repeat
        if !(JR.truth (<- JR.lt l_idx (<- JR.alen l_tokens))) then break
        let jtemp1 : JV := l_idx
        l_idx := (JR.inc jtemp1)
        let mut l_tok : JV := (<- JR.aget l_tokens jtemp1)
        let mut l_cmd : JV := (JR.asC (<- JR.call l_tok "charAt_1" #[(JV.int 0)]))
        if JR.truth (<- JR.cor (<- JR.eq l_cmd (JV.char 77)) (do pure (<- JR.eq l_cmd (JV.char 109)))) then
            let jtemp12 : JV := l_idx
            l_idx := (JR.inc jtemp12)
            let mut l_x : JV := (JR.asI (<- JR.call l_fixedPoint "toFixed_1" #[(<- JR.callStatic "Double" "parseDouble_1" #[(<- JR.aget l_tokens jtemp12)])]))
            let jtemp13 : JV := l_idx
            l_idx := (JR.inc jtemp13)
            let mut l_y : JV := (JR.asI (<- JR.call l_fixedPoint "toFixed_1" #[(<- JR.callStatic "Double" "parseDouble_1" #[(<- JR.aget l_tokens jtemp13)])]))
            if JR.truth (<- JR.eq l_cmd (JV.char 109)) then
                l_x := (JR.castLike l_x (<- JR.add l_x l_curX))
                l_y := (JR.castLike l_y (<- JR.add l_y l_curY))
                pure ()
            l_curX := (JR.asI l_x)
            l_curY := (JR.asI l_y)
            l_startX := (JR.asI l_x)
            l_startY := (JR.asI l_y)
            JR.aset l_outX (<- JR.aget l_count (JV.int 0)) (JR.asI l_curX)
            JR.aset l_outY (<- JR.aget l_count (JV.int 0)) (JR.asI l_curY)
            JR.aset l_count (JV.int 0) (JR.inc (<- JR.aget l_count (JV.int 0)))
            pure ()
        else
            if JR.truth (<- JR.cor (<- JR.eq l_cmd (JV.char 76)) (do pure (<- JR.eq l_cmd (JV.char 108)))) then
                let jtemp10 : JV := l_idx
                l_idx := (JR.inc jtemp10)
                let mut l_x : JV := (JR.asI (<- JR.call l_fixedPoint "toFixed_1" #[(<- JR.callStatic "Double" "parseDouble_1" #[(<- JR.aget l_tokens jtemp10)])]))
                let jtemp11 : JV := l_idx
                l_idx := (JR.inc jtemp11)
                let mut l_y : JV := (JR.asI (<- JR.call l_fixedPoint "toFixed_1" #[(<- JR.callStatic "Double" "parseDouble_1" #[(<- JR.aget l_tokens jtemp11)])]))
                if JR.truth (<- JR.eq l_cmd (JV.char 108)) then
                    l_x := (JR.castLike l_x (<- JR.add l_x l_curX))
                    l_y := (JR.castLike l_y (<- JR.add l_y l_curY))
                    pure ()
                l_curX := (JR.asI l_x)
                l_curY := (JR.asI l_y)
                JR.aset l_outX (<- JR.aget l_count (JV.int 0)) (JR.asI l_curX)
                JR.aset l_outY (<- JR.aget l_count (JV.int 0)) (JR.asI l_curY)
                JR.aset l_count (JV.int 0) (JR.inc (<- JR.aget l_count (JV.int 0)))
                pure ()
            else
                if JR.truth (<- JR.cor (<- JR.eq l_cmd (JV.char 86)) (do pure (<- JR.eq l_cmd (JV.char 118)))) then
                    let jtemp9 : JV := l_idx
                    l_idx := (JR.inc jtemp9)
                    let mut l_y : JV := (JR.asI (<- JR.call l_fixedPoint "toFixed_1" #[(<- JR.callStatic "Double" "parseDouble_1" #[(<- JR.aget l_tokens jtemp9)])]))
                    if JR.truth (<- JR.eq l_cmd (JV.char 118)) then
                        l_y := (JR.castLike l_y (<- JR.add l_y l_curY))
                        pure ()
                    l_curY := (JR.asI l_y)
                    JR.aset l_outX (<- JR.aget l_count (JV.int 0)) (JR.asI l_curX)
                    JR.aset l_outY (<- JR.aget l_count (JV.int 0)) (JR.asI l_curY)
                    JR.aset l_count (JV.int 0) (JR.inc (<- JR.aget l_count (JV.int 0)))
                    pure ()
                else
                    if JR.truth (<- JR.cor (<- JR.eq l_cmd (JV.char 67)) (do pure (<- JR.eq l_cmd (JV.char 99)))) then
                        let jtemp2 : JV := l_idx
                        l_idx := (JR.inc jtemp2)
                        let mut l_x1 : JV := (JR.asI (<- JR.call l_fixedPoint "toFixed_1" #[(<- JR.callStatic "Double" "parseDouble_1" #[(<- JR.aget l_tokens jtemp2)])]))
                        let jtemp3 : JV := l_idx
                        l_idx := (JR.inc jtemp3)
                        let mut l_y1 : JV := (JR.asI (<- JR.call l_fixedPoint "toFixed_1" #[(<- JR.callStatic "Double" "parseDouble_1" #[(<- JR.aget l_tokens jtemp3)])]))
                        let jtemp4 : JV := l_idx
                        l_idx := (JR.inc jtemp4)
                        let mut l_x2 : JV := (JR.asI (<- JR.call l_fixedPoint "toFixed_1" #[(<- JR.callStatic "Double" "parseDouble_1" #[(<- JR.aget l_tokens jtemp4)])]))
                        let jtemp5 : JV := l_idx
                        l_idx := (JR.inc jtemp5)
                        let mut l_y2 : JV := (JR.asI (<- JR.call l_fixedPoint "toFixed_1" #[(<- JR.callStatic "Double" "parseDouble_1" #[(<- JR.aget l_tokens jtemp5)])]))
                        let jtemp6 : JV := l_idx
                        l_idx := (JR.inc jtemp6)
                        let mut l_x3 : JV := (JR.asI (<- JR.call l_fixedPoint "toFixed_1" #[(<- JR.callStatic "Double" "parseDouble_1" #[(<- JR.aget l_tokens jtemp6)])]))
                        let jtemp7 : JV := l_idx
                        l_idx := (JR.inc jtemp7)
                        let mut l_y3 : JV := (JR.asI (<- JR.call l_fixedPoint "toFixed_1" #[(<- JR.callStatic "Double" "parseDouble_1" #[(<- JR.aget l_tokens jtemp7)])]))
                        if JR.truth (<- JR.eq l_cmd (JV.char 99)) then
                            l_x1 := (JR.castLike l_x1 (<- JR.add l_x1 l_curX))
                            l_y1 := (JR.castLike l_y1 (<- JR.add l_y1 l_curY))
                            l_x2 := (JR.castLike l_x2 (<- JR.add l_x2 l_curX))
                            l_y2 := (JR.castLike l_y2 (<- JR.add l_y2 l_curY))
                            l_x3 := (JR.castLike l_x3 (<- JR.add l_x3 l_curX))
                            l_y3 := (JR.castLike l_y3 (<- JR.add l_y3 l_curY))
                            pure ()
                        let _ := (<- JR.call (<- JR.callStatic "PGUtil" "getInstance_0" #[]) "flattenCubicBezier_12" #[l_curX, l_curY, l_x1, l_y1, l_x2, l_y2, l_x3, l_y3, l_outX, l_outY, l_count, l_maxPoints])
                        l_curX := (JR.asI l_x3)
                        l_curY := (JR.asI l_y3)
                        pure ()
                    else
                        if JR.truth (<- JR.cor (<- JR.eq l_cmd (JV.char 90)) (do pure (<- JR.eq l_cmd (JV.char 122)))) then
                            l_curX := (JR.asI l_startX)
                            l_curY := (JR.asI l_startY)
                            JR.aset l_outX (<- JR.aget l_count (JV.int 0)) (JR.asI l_curX)
                            JR.aset l_outY (<- JR.aget l_count (JV.int 0)) (JR.asI l_curY)
                            JR.aset l_count (JV.int 0) (JR.inc (<- JR.aget l_count (JV.int 0)))
                            pure ()
        repeat
            if !(JR.truth (<- JR.cand (<- JR.lt l_idx (<- JR.alen l_tokens)) (do pure (JR.not (<- JR.callStatic "PathParser" "isCommand_1" #[(<- JR.aget l_tokens l_idx)]))))) then break
            if JR.truth (<- JR.cor (<- JR.cor (<- JR.cor (<- JR.eq l_cmd (JV.char 77)) (do pure (<- JR.eq l_cmd (JV.char 109)))) (do pure (<- JR.eq l_cmd (JV.char 76)))) (do pure (<- JR.eq l_cmd (JV.char 108)))) then
                let jtemp15 : JV := l_idx
                l_idx := (JR.inc jtemp15)
                let mut l_x : JV := (JR.asI (<- JR.call l_fixedPoint "toFixed_1" #[(<- JR.callStatic "Double" "parseDouble_1" #[(<- JR.aget l_tokens jtemp15)])]))
                let jtemp16 : JV := l_idx
                l_idx := (JR.inc jtemp16)
                let mut l_y : JV := (JR.asI (<- JR.call l_fixedPoint "toFixed_1" #[(<- JR.callStatic "Double" "parseDouble_1" #[(<- JR.aget l_tokens jtemp16)])]))
                if JR.truth (<- JR.cor (<- JR.eq l_cmd (JV.char 109)) (do pure (<- JR.eq l_cmd (JV.char 108)))) then
                    l_x := (JR.castLike l_x (<- JR.add l_x l_curX))
                    l_y := (JR.castLike l_y (<- JR.add l_y l_curY))
                    pure ()
                l_curX := (JR.asI l_x)
                l_curY := (JR.asI l_y)
                JR.aset l_outX (<- JR.aget l_count (JV.int 0)) (JR.asI l_curX)
                JR.aset l_outY (<- JR.aget l_count (JV.int 0)) (JR.asI l_curY)
                JR.aset l_count (JV.int 0) (JR.inc (<- JR.aget l_count (JV.int 0)))
                pure ()
            else
                if JR.truth (<- JR.cor (<- JR.eq l_cmd (JV.char 86)) (do pure (<- JR.eq l_cmd (JV.char 118)))) then
                    let jtemp14 : JV := l_idx
                    l_idx := (JR.inc jtemp14)
                    let mut l_y : JV := (JR.asI (<- JR.call l_fixedPoint "toFixed_1" #[(<- JR.callStatic "Double" "parseDouble_1" #[(<- JR.aget l_tokens jtemp14)])]))
                    if JR.truth (<- JR.eq l_cmd (JV.char 118)) then
                        l_y := (JR.castLike l_y (<- JR.add l_y l_curY))
                        pure ()
                    l_curY := (JR.asI l_y)
                    JR.aset l_outX (<- JR.aget l_count (JV.int 0)) (JR.asI l_curX)
                    JR.aset l_outY (<- JR.aget l_count (JV.int 0)) (JR.asI l_curY)
                    JR.aset l_count (JV.int 0) (JR.inc (<- JR.aget l_count (JV.int 0)))
                    pure ()
            pure ()
        pure ()
    return (JR.asI (<- JR.aget l_count (JV.int 0)))


def m_isCommand_1 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_tok : JV := (JR.arg jargs 0)
    let mut l_c : JV := (JR.asC (<- JR.call l_tok "charAt_1" #[(JV.int 0)]))
    return (<- JR.ge (<- JR.call (JV.str "MmLlVvCcZz") "indexOf_1" #[l_c]) (JV.int 0))


def jinit_0 (this : JV) (jargs : Array JV) : JM JV := do
    let _ <- JR.superInit "Object" this #[]
    let _ <- jfields this
    pure this

initialize JR.registerClass {
    name := "PathParser",
    javaName := "org.allbinary.animation.PathParser",
    super := "Object",
    interfaces := #[],
    isInterface := false,
    fields := #[],
    statics := #[],
    methods := #[
        ("tokenize_1", #["String"], true, m_tokenize_1), 
        ("parsePath_4", #["String", "intArr", "intArr", "int"], true, m_parsePath_4), 
        ("isCommand_1", #["String"], true, m_isCommand_1), 
        ("jinit_0", #[], false, jinit_0)],
    fieldInit := jfields,
    clinit := jclinit }

end jclass_PathParser


