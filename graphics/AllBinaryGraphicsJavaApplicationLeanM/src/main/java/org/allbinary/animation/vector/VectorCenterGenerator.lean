-- Generated Code Do Not Modify
-- package org.allbinary.animation.vector
import AllBinaryJava
set_option linter.unusedVariables false
set_option maxHeartbeats 0
set_option maxRecDepth 20000


namespace jclass_VectorCenterGenerator

def jfields (this : JV) : JM JV := do
    JR.setField this "logUtil" (<- JR.callStatic "LogUtil" "getInstance_0" #[])
    JR.setField this "commonStrings" (<- JR.callStatic "CommonStrings" "getInstance_0" #[])
    JR.setField this "minX" (JR.asI (<- JR.getStatic "Integer" "MAX_VALUE"))
    JR.setField this "minY" (JR.asI (<- JR.getStatic "Integer" "MAX_VALUE"))
    JR.setField this "maxX" (JR.asI (<- JR.getStatic "Integer" "MIN_VALUE"))
    JR.setField this "maxY" (JR.asI (<- JR.getStatic "Integer" "MIN_VALUE"))
    JR.setField this "dx" (JR.asI (JV.int 0))
    JR.setField this "dy" (JR.asI (JV.int 0))
    pure JV.null

def jclinit : JM JV := do
    pure JV.null


def m_calculate_1 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_hashMap : JV := (JR.arg jargs 0)
    let mut l_graphicItemArray : JV := (<- JR.call (<- JR.call l_hashMap "keySet_0" #[]) "toArray_0" #[])
    let mut l_size : JV := (JR.asI (<- JR.alen l_graphicItemArray))
    if true then
        let mut l_index : JV := (JR.asI (JV.int 0))
        repeat
            if !(JR.truth (<- JR.lt l_index l_size)) then break
            let mut l_item : JV := (<- JR.call l_hashMap "get_1" #[(<- JR.aget l_graphicItemArray l_index)])
            if JR.truth (<- JR.eq (<- JR.call l_item "getName_0" #[]) (<- JR.callStatic "LinesGraphicItem" "getStaticName_0" #[])) then
                let _ := (<- JR.call this "getInstance_1" #[(<- JR.call (<- JR.call l_item "getPointsInterface_0" #[]) "getPoints_0" #[])])
                pure ()
            l_index := (JR.inc l_index)
            pure ()
        pure ()
    let _ := (<- JR.call (<- JR.getField this "logUtil") "putF_3" #[(<- JR.concat (<- JR.concat (<- JR.concat (<- JR.concat (<- JR.concat (<- JR.concat (<- JR.concat (JV.str "minX: ") (<- JR.getField this "minX")) (JV.str " minY: ")) (<- JR.getField this "minY")) (JV.str " maxX: ")) (<- JR.getField this "maxX")) (JV.str " maxY: ")) (<- JR.getField this "maxY")), this, (<- JR.getField (<- JR.getField this "commonStrings") "GET_INSTANCE")])
    let _ := (<- JR.call this "setWidth_1" #[(<- JR.sub (<- JR.getField this "maxX") (<- JR.getField this "minX"))])
    let _ := (<- JR.call this "setHeight_1" #[(<- JR.sub (<- JR.getField this "maxY") (<- JR.getField this "minY"))])
    let mut l_max : JV := (JR.asI (<- JR.call this "getWidth_0" #[]))
    if JR.truth (<- JR.gt (<- JR.call this "getHeight_0" #[]) l_max) then
        l_max := (JR.asI (<- JR.call this "getHeight_0" #[]))
        pure ()
    let mut l_middle : JV := (JR.asI (<- JR.div l_max (JV.int 2)))
    let mut l_commonLabels : JV := (<- JR.callStatic "CommonLabels" "getInstance_0" #[])
    let mut l_s : JV := (<- JR.call (<- JR.call (<- JR.call (<- JR.call (<- JR.call (<- JR.call (<- JR.call (<- JR.call (<- JR.call (<- JR.new "StringMaker" #[]) "append_1" #[(<- JR.getField l_commonLabels "WIDTH_LABEL")]) "appendint_1" #[(<- JR.call this "getWidth_0" #[])]) "append_1" #[(<- JR.getField l_commonLabels "HEIGHT_LABEL")]) "appendint_1" #[(<- JR.call this "getHeight_0" #[])]) "append_1" #[(JV.str " max: ")]) "appendint_1" #[l_max]) "append_1" #[(JV.str " middle: ")]) "appendint_1" #[l_middle]) "toString_0" #[])
    let _ := (<- JR.call (<- JR.getField this "logUtil") "putF_3" #[l_s, this, (<- JR.getField (<- JR.getField this "commonStrings") "GET_INSTANCE")])
    let mut l_currentMiddleX : JV := (JR.asI (<- JR.add (<- JR.getField this "minX") (<- JR.div (<- JR.call this "getWidth_0" #[]) (JV.int 2))))
    let mut l_currentMiddleY : JV := (JR.asI (<- JR.add (<- JR.getField this "minY") (<- JR.div (<- JR.call this "getHeight_0" #[]) (JV.int 2))))
    JR.setField this "dx" (JR.asI (<- JR.sub l_middle l_currentMiddleX))
    JR.setField this "dy" (JR.asI (<- JR.sub l_middle l_currentMiddleY))
    pure JV.null


def m_transform_1 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_hashMap : JV := (JR.arg jargs 0)
    let _ := (<- JR.call this "calculate_1" #[l_hashMap])
    let _ := (<- JR.call (<- JR.getField this "logUtil") "putF_3" #[(<- JR.call (<- JR.call (<- JR.call (<- JR.call (<- JR.call (<- JR.new "StringMaker" #[]) "append_1" #[(JV.str " dx: ")]) "appendint_1" #[(<- JR.getField this "dx")]) "append_1" #[(JV.str " dy: ")]) "appendint_1" #[(<- JR.getField this "dy")]) "toString_0" #[]), this, (<- JR.getField (<- JR.getField this "commonStrings") "GET_INSTANCE")])
    let mut l_graphicItemArray : JV := (<- JR.call (<- JR.call l_hashMap "keySet_0" #[]) "toArray_0" #[])
    let mut l_size : JV := (JR.asI (<- JR.alen l_graphicItemArray))
    if true then
        let mut l_index : JV := (JR.asI (JV.int 0))
        repeat
            if !(JR.truth (<- JR.lt l_index l_size)) then break
            let mut l_item : JV := (<- JR.call l_hashMap "get_1" #[(<- JR.aget l_graphicItemArray l_index)])
            let mut l_list : JV := (<- JR.callStatic "VectorCenterGenerator" "translate_3" #[(<- JR.call (<- JR.call l_item "getPointsInterface_0" #[]) "getPoints_0" #[]), (<- JR.getField this "dx"), (<- JR.getField this "dy")])
            let mut l_newPoints : JV := (<- JR.new "Points" #[])
            let _ := (<- JR.call l_newPoints "addPoints_1" #[l_list])
            let _ := (<- JR.call l_item "setPointsInterface_1" #[l_newPoints])
            l_index := (JR.inc l_index)
            pure ()
        pure ()
    pure JV.null


def m_getInstance_1 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_pointVector : JV := (JR.arg jargs 0)
    try
        let mut l_size : JV := (JR.asI (<- JR.call l_pointVector "size_0" #[]))
        if true then
            let mut l_index : JV := (JR.asI (JV.int 0))
            repeat
                if !(JR.truth (<- JR.lt l_index l_size)) then break
                let mut l_point : JV := (<- JR.call l_pointVector "get_1" #[l_index])
                if JR.truth (<- JR.lt (<- JR.call l_point "getX_0" #[]) (<- JR.getField this "minX")) then
                    JR.setField this "minX" (JR.asI (<- JR.call l_point "getX_0" #[]))
                    pure ()
                if JR.truth (<- JR.gt (<- JR.call l_point "getX_0" #[]) (<- JR.getField this "maxX")) then
                    JR.setField this "maxX" (JR.asI (<- JR.call l_point "getX_0" #[]))
                    pure ()
                if JR.truth (<- JR.lt (<- JR.call l_point "getY_0" #[]) (<- JR.getField this "minY")) then
                    JR.setField this "minY" (JR.asI (<- JR.call l_point "getY_0" #[]))
                    pure ()
                if JR.truth (<- JR.gt (<- JR.call l_point "getY_0" #[]) (<- JR.getField this "maxY")) then
                    JR.setField this "maxY" (JR.asI (<- JR.call l_point "getY_0" #[]))
                    pure ()
                l_index := (JR.inc l_index)
                pure ()
            pure ()
        pure ()
    catch jex0 =>
        if (<- JR.isInstanceOfAny jex0 #["Exception"]) then
            let mut l_e : JV := jex0
            let _ := (<- JR.call (<- JR.getField this "logUtil") "put_4" #[(<- JR.getField (<- JR.getField this "commonStrings") "EXCEPTION"), this, (<- JR.getField (<- JR.getField this "commonStrings") "GET_INSTANCE"), l_e])
            throw l_e
        else
            throw jex0
    pure JV.null


def m_translate_3 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_list : JV := (JR.arg jargs 0)
    let mut l_x : JV := (JR.asI (JR.arg jargs 1))
    let mut l_y : JV := (JR.asI (JR.arg jargs 2))
    let mut l_graphicsPipe : JV := (<- JR.new "BasicGraphicsPipeline" #[l_list])
    let _ := (<- JR.call l_graphicsPipe "createMatrix_0" #[])
    let _ := (<- JR.call l_graphicsPipe "translate_2" #[l_x, l_y])
    return (<- JR.call l_graphicsPipe "getMatrix_0" #[])


def m_getWidth_0 (this : JV) (jargs : Array JV) : JM JV := do
    return (JR.asI (<- JR.getField this "width"))


def m_setWidth_1 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_width : JV := (JR.asI (JR.arg jargs 0))
    JR.setField this "width" (JR.asI l_width)
    pure JV.null


def m_getHeight_0 (this : JV) (jargs : Array JV) : JM JV := do
    return (JR.asI (<- JR.getField this "height"))


def m_setHeight_1 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_height : JV := (JR.asI (JR.arg jargs 0))
    JR.setField this "height" (JR.asI l_height)
    pure JV.null


def jinit_0 (this : JV) (jargs : Array JV) : JM JV := do
    let _ <- JR.superInit "Object" this #[]
    let _ <- jfields this
    pure this

initialize JR.registerClass {
    name := "VectorCenterGenerator",
    javaName := "org.allbinary.animation.vector.VectorCenterGenerator",
    super := "Object",
    interfaces := #[],
    isInterface := false,
    fields := #[("logUtil", JV.null), ("commonStrings", JV.null), ("minX", (JV.int 0)), ("minY", (JV.int 0)), ("maxX", (JV.int 0)), ("maxY", (JV.int 0)), ("dx", (JV.int 0)), ("dy", (JV.int 0)), ("width", (JV.int 0)), ("height", (JV.int 0))],
    statics := #[],
    methods := #[
        ("calculate_1", #["HashMap"], false, m_calculate_1), 
        ("transform_1", #["HashMap"], false, m_transform_1), 
        ("getInstance_1", #["BasicArrayList"], false, m_getInstance_1), 
        ("translate_3", #["BasicArrayList", "int", "int"], true, m_translate_3), 
        ("getWidth_0", #[], false, m_getWidth_0), 
        ("setWidth_1", #["int"], false, m_setWidth_1), 
        ("getHeight_0", #[], false, m_getHeight_0), 
        ("setHeight_1", #["int"], false, m_setHeight_1), 
        ("jinit_0", #[], false, jinit_0)],
    fieldInit := jfields,
    clinit := jclinit }

end jclass_VectorCenterGenerator


