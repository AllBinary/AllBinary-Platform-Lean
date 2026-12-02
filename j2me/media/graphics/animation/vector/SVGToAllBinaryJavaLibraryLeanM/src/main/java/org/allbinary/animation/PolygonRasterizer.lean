-- Generated Code Do Not Modify
-- package org.allbinary.animation
import AllBinaryJava
set_option linter.unusedVariables false
set_option maxHeartbeats 0
set_option maxRecDepth 20000


namespace jclass_PolygonRasterizer

def jfields (this : JV) : JM JV := do
    pure JV.null

def jclinit : JM JV := do
    JR.setStatic "PolygonRasterizer" "instance" (<- JR.new "PolygonRasterizer" #[])
    pure JV.null


def m_getInstance_0 (this : JV) (jargs : Array JV) : JM JV := do
    return (<- JR.getStatic "PolygonRasterizer" "instance")


def m_getPixelBuffer_6 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_svgPath : JV := (JR.arg jargs 0)
    let mut l_pathX : JV := (JR.arg jargs 1)
    let mut l_pathY : JV := (JR.arg jargs 2)
    let mut l_pixelBuffer : JV := (JR.arg jargs 3)
    let mut l_width : JV := (JR.asI (JR.arg jargs 4))
    let mut l_height : JV := (JR.asI (JR.arg jargs 5))
    let mut l_pointCount : JV := (JR.asI (<- JR.callStatic "PathParser" "parsePath_4" #[l_svgPath, l_pathX, l_pathY, (<- JR.alen l_pathX)]))
    if true then
        let mut l_i : JV := (JR.asI (JV.int 0))
        repeat
            if !(JR.truth (<- JR.lt l_i (<- JR.alen l_pixelBuffer))) then break
            JR.aset l_pixelBuffer l_i (JR.asI (JV.int (JR.wrapI 0xFFFFFFFF)))
            l_i := (JR.inc l_i)
            pure ()
        pure ()
    let _ := (<- JR.call (<- JR.callStatic "PolygonRasterizer" "getInstance_0" #[]) "fillPolygon_7" #[l_pathX, l_pathY, l_pointCount, l_pixelBuffer, l_width, l_height, (JV.int (JR.wrapI 0xFFFF00FF))])
    return l_pixelBuffer


def m_fillPolygon_7 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_polyX : JV := (JR.arg jargs 0)
    let mut l_polyY : JV := (JR.arg jargs 1)
    let mut l_numPoints : JV := (JR.asI (JR.arg jargs 2))
    let mut l_buffer : JV := (JR.arg jargs 3)
    let mut l_width : JV := (JR.asI (JR.arg jargs 4))
    let mut l_height : JV := (JR.asI (JR.arg jargs 5))
    let mut l_colorRGB : JV := (JR.asI (JR.arg jargs 6))
    if JR.truth (<- JR.lt l_numPoints (JV.int 3)) then
        return JV.null
    let mut l_fixedPoint : JV := (<- JR.callStatic "FixedPoint" "getInstance_0" #[])
    let mut l_x : JV := (<- JR.newArray "I" 1 #[l_numPoints])
    let mut l_y : JV := (<- JR.newArray "I" 1 #[l_numPoints])
    let mut l_minY : JV := (JR.asI l_height)
    let mut l_maxY : JV := (JR.asI (JV.int 0))
    if true then
        let mut l_i : JV := (JR.asI (JV.int 0))
        repeat
            if !(JR.truth (<- JR.lt l_i l_numPoints)) then break
            JR.aset l_x l_i (JR.asI (<- JR.call l_fixedPoint "toInt_1" #[(<- JR.aget l_polyX l_i)]))
            JR.aset l_y l_i (JR.asI (<- JR.call l_fixedPoint "toInt_1" #[(<- JR.aget l_polyY l_i)]))
            if JR.truth (<- JR.lt (<- JR.aget l_y l_i) l_minY) then
                l_minY := (JR.asI (<- JR.aget l_y l_i))
                pure ()
            if JR.truth (<- JR.gt (<- JR.aget l_y l_i) l_maxY) then
                l_maxY := (JR.asI (<- JR.aget l_y l_i))
                pure ()
            l_i := (JR.inc l_i)
            pure ()
        pure ()
    if JR.truth (<- JR.lt l_minY (JV.int 0)) then
        l_minY := (JR.asI (JV.int 0))
        pure ()
    if JR.truth (<- JR.ge l_maxY l_height) then
        l_maxY := (JR.asI (<- JR.sub l_height (JV.int 1)))
        pure ()
    let mut l_scanlineX : JV := (<- JR.newArray "I" 1 #[l_numPoints])
    if true then
        let mut l_scanY : JV := (JR.asI l_minY)
        repeat
            if !(JR.truth (<- JR.le l_scanY l_maxY)) then break
            let mut l_intersectCount : JV := (JR.asI (JV.int 0))
            if true then
                let mut l_i : JV := (JR.asI (JV.int 0))
                repeat
                    if !(JR.truth (<- JR.lt l_i l_numPoints)) then break
                    let mut l_next : JV := (JR.asI (<- JR.rem ((<- JR.add l_i (JV.int 1))) l_numPoints))
                    let mut l_x1 : JV := (JR.asI (<- JR.aget l_x l_i))
                    let mut l_y1 : JV := (JR.asI (<- JR.aget l_y l_i))
                    let mut l_x2 : JV := (JR.asI (<- JR.aget l_x l_next))
                    let mut l_y2 : JV := (JR.asI (<- JR.aget l_y l_next))
                    if JR.truth (<- JR.cor ((<- JR.cand (<- JR.lt l_y1 l_scanY) (do pure (<- JR.ge l_y2 l_scanY)))) (do pure ((<- JR.cand (<- JR.lt l_y2 l_scanY) (do pure (<- JR.ge l_y1 l_scanY)))))) then
                        if JR.truth (<- JR.ne l_y2 l_y1) then
                            let mut l_interX : JV := (JR.asI (<- JR.add l_x1 (<- JR.div (<- JR.mul ((<- JR.sub l_scanY l_y1)) ((<- JR.sub l_x2 l_x1))) ((<- JR.sub l_y2 l_y1)))))
                            let jtemp2 : JV := l_intersectCount
                            l_intersectCount := (JR.inc jtemp2)
                            JR.aset l_scanlineX jtemp2 (JR.asI l_interX)
                            pure ()
                        pure ()
                    l_i := (JR.inc l_i)
                    pure ()
                pure ()
            if true then
                let mut l_i : JV := (JR.asI (JV.int 0))
                repeat
                    if !(JR.truth (<- JR.lt l_i (<- JR.sub l_intersectCount (JV.int 1)))) then break
                    if true then
                        let mut l_j : JV := (JR.asI (<- JR.add l_i (JV.int 1)))
                        repeat
                            if !(JR.truth (<- JR.lt l_j l_intersectCount)) then break
                            if JR.truth (<- JR.gt (<- JR.aget l_scanlineX l_i) (<- JR.aget l_scanlineX l_j)) then
                                let mut l_temp : JV := (JR.asI (<- JR.aget l_scanlineX l_i))
                                JR.aset l_scanlineX l_i (JR.asI (<- JR.aget l_scanlineX l_j))
                                JR.aset l_scanlineX l_j (JR.asI l_temp)
                                pure ()
                            l_j := (JR.inc l_j)
                            pure ()
                        pure ()
                    l_i := (JR.inc l_i)
                    pure ()
                pure ()
            if true then
                let mut l_i : JV := (JR.asI (JV.int 0))
                repeat
                    if !(JR.truth (<- JR.lt l_i l_intersectCount)) then break
                    if JR.truth (<- JR.ge (<- JR.add l_i (JV.int 1)) l_intersectCount) then
                        break
                    let mut l_startX : JV := (JR.asI (<- JR.aget l_scanlineX l_i))
                    let mut l_endX : JV := (JR.asI (<- JR.aget l_scanlineX (<- JR.add l_i (JV.int 1))))
                    if JR.truth (<- JR.lt l_startX (JV.int 0)) then
                        l_startX := (JR.asI (JV.int 0))
                        pure ()
                    if JR.truth (<- JR.ge l_endX l_width) then
                        l_endX := (JR.asI (<- JR.sub l_width (JV.int 1)))
                        pure ()
                    let mut l_rowOffset : JV := (JR.asI (<- JR.mul l_scanY l_width))
                    if true then
                        let mut l_pixelX : JV := (JR.asI l_startX)
                        repeat
                            if !(JR.truth (<- JR.le l_pixelX l_endX)) then break
                            JR.aset l_buffer (<- JR.add l_rowOffset l_pixelX) (JR.asI l_colorRGB)
                            l_pixelX := (JR.inc l_pixelX)
                            pure ()
                        pure ()
                    l_i := (JR.castLike l_i (<- JR.add l_i (JV.int 2)))
                    pure ()
                pure ()
            l_scanY := (JR.inc l_scanY)
            pure ()
        pure ()
    pure JV.null


def m_main_1 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_args : JV := (JR.arg jargs 0)
    let mut l_width : JV := (JR.asI (JV.int 100))
    let mut l_height : JV := (JR.asI (JV.int 100))
    let mut l_pathX : JV := (<- JR.newArray "I" 1 #[(JV.int 200)])
    let mut l_pathY : JV := (<- JR.newArray "I" 1 #[(JV.int 200)])
    let mut l_pixelBuffer : JV := (<- JR.newArray "I" 1 #[(<- JR.mul l_width l_height)])
    let mut l_svgPath : JV := (JV.str "M 32.139812,81.554575 14.450128,74.294372 V 50.000034 25.705697 l 17.73231,-7.268329 C 41.935209,14.439788 49.953112,11.168898 50,11.168723 c 0.04689,-1.74e-4 8.064791,3.270238 17.817562,7.267583 l 17.73231,7.267899 V 50 74.295795 l -17.73231,7.2679 c -9.752771,3.997344 -17.789855,7.264116 -17.860188,7.259492 -0.07033,-0.0046 -8.088235,-3.275499 -17.817562,-7.268612 z")
    let _ := (<- JR.call (<- JR.callStatic "PolygonRasterizer" "getInstance_0" #[]) "getPixelBuffer_6" #[l_svgPath, l_pathX, l_pathY, l_pixelBuffer, l_width, l_height])
    pure JV.null


def jinit_0 (this : JV) (jargs : Array JV) : JM JV := do
    let _ <- JR.superInit "Object" this #[]
    let _ <- jfields this
    pure this

initialize JR.registerClass {
    name := "PolygonRasterizer",
    javaName := "org.allbinary.animation.PolygonRasterizer",
    super := "Object",
    interfaces := #[],
    isInterface := false,
    fields := #[],
    statics := #[("instance", JV.null)],
    methods := #[
        ("getInstance_0", #[], true, m_getInstance_0), 
        ("getPixelBuffer_6", #["String", "intArr", "intArr", "intArr", "int", "int"], false, m_getPixelBuffer_6), 
        ("fillPolygon_7", #["intArr", "intArr", "int", "intArr", "int", "int", "int"], false, m_fillPolygon_7), 
        ("main_1", #["StringArr"], false, m_main_1), 
        ("jinit_0", #[], false, jinit_0)],
    fieldInit := jfields,
    clinit := jclinit }

end jclass_PolygonRasterizer


