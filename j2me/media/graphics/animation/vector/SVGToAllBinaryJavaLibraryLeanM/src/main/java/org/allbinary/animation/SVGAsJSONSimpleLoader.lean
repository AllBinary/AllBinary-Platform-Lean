-- Generated Code Do Not Modify
-- package org.allbinary.animation
import AllBinaryJava
set_option linter.unusedVariables false
set_option maxHeartbeats 0
set_option maxRecDepth 20000


namespace jclass_SVGAsJSONSimpleLoader

def jfields (this : JV) : JM JV := do
    JR.setField this "graphicsStrings" (<- JR.callStatic "GraphicsStrings" "getInstance_0" #[])
    JR.setField this "shapeTypeFactory" (<- JR.callStatic "ShapeTypeFactory" "getInstance_0" #[])
    JR.setField this "KEY_SVG" (JV.str "svg")
    JR.setField this "KEY_X1" (JV.str "x1")
    JR.setField this "KEY_Y1" (JV.str "y1")
    JR.setField this "KEY_X2" (JV.str "x2")
    JR.setField this "KEY_Y2" (JV.str "y2")
    JR.setField this "KEY_CX" (JV.str "cx")
    JR.setField this "KEY_CY" (JV.str "cy")
    JR.setField this "KEY_R" (JV.str "r")
    JR.setField this "KEY_X" (<- JR.getField (<- JR.callStatic "PositionStrings" "getInstance_0" #[]) "X")
    JR.setField this "KEY_Y" (<- JR.getField (<- JR.callStatic "PositionStrings" "getInstance_0" #[]) "Y")
    JR.setField this "ERROR_PARSE_SVG_JSON" (JV.str "Unable to parse SVG JSON")
    JR.setField this "ERROR_MISSING_KEY_PREFIX" (JV.str "Missing key: ")
    JR.setField this "ERROR_INVALID_NUMBER_PREFIX" (JV.str "Invalid number for key: ")
    JR.setField this "ERROR_EXPECTED_OBJECT_PREFIX" (JV.str "Expected object for: ")
    JR.setField this "EMPTY_POINTS" (<- JR.callStatic "PrimitiveIntUtil" "getTwoDimensionalArrayInstance_0" #[])
    JR.setField this "SHAPE_SEPARATOR" (<- JR.arrayOf "I" #[(JV.int 1000), (JV.int 1000)])
    JR.setField this "CIRCLE_SEGMENTS" (JR.asI (JV.int 16))
    pure JV.null

def jclinit : JM JV := do
    JR.setStatic "SVGAsJSONSimpleLoader" "instance" (<- JR.new "SVGAsJSONSimpleLoader" #[])
    pure JV.null


def m_getInstance_0 (this : JV) (jargs : Array JV) : JM JV := do
    return (<- JR.getStatic "SVGAsJSONSimpleLoader" "instance")


def m_load_1 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_svgAsJson : JV := (JR.arg jargs 0)
    if JR.truth (<- JR.eq l_svgAsJson JV.null) then
        return (<- JR.getField this "EMPTY_POINTS")
    try
        let mut l_root : JV := (<- JR.new "JSONObject" #[l_svgAsJson])
        let mut l_svgValue : JV := (<- JR.call l_root "opt_1" #[(<- JR.getField this "KEY_SVG")])
        let mut l_svg : JV := (<- JR.cond (<- JR.eq l_svgValue JV.null) (do pure l_root) (do pure (<- JR.call this "asObject_2" #[l_svgValue, (<- JR.getField this "KEY_SVG")])))
        let mut l_pointVector : JV := (<- JR.new "BasicArrayListD" #[])
        let mut l_objectArray : JV := (<- JR.call l_svg "keysAsArray_0" #[])
        let mut l_size : JV := (JR.asI (<- JR.alen l_objectArray))
        if true then
            let mut l_index : JV := (JR.asI (JV.int 0))
            repeat
                if !(JR.truth (<- JR.lt l_index l_size)) then break
                let mut l_key : JV := (<- JR.aget l_objectArray l_index)
                let mut l_value : JV := (<- JR.call l_svg "opt_1" #[l_key])
                if JR.truth (<- JR.call (<- JR.getField (<- JR.getField this "shapeTypeFactory") "KEY_LINE") "equals_1" #[l_key]) then
                    let _ := (<- JR.call this "addShapes_3" #[l_pointVector, l_value, (<- JR.getField (<- JR.getField this "shapeTypeFactory") "LINE")])
                    pure ()
                else
                    if JR.truth (<- JR.call (<- JR.getField this "shapeTypeFactory") "equals_1" #[l_key]) then
                        let _ := (<- JR.call this "addShapes_3" #[l_pointVector, l_value, (<- JR.getField (<- JR.getField this "shapeTypeFactory") "CIRCLE")])
                        pure ()
                    else
                        if JR.truth (<- JR.cor (<- JR.call (<- JR.getField (<- JR.getField this "shapeTypeFactory") "KEY_RECT") "equals_1" #[l_key]) (do pure (<- JR.call (<- JR.getField (<- JR.getField this "shapeTypeFactory") "KEY_RECTANGLE") "equals_1" #[l_key]))) then
                            let _ := (<- JR.call this "addShapes_3" #[l_pointVector, l_value, (<- JR.getField (<- JR.getField this "shapeTypeFactory") "RECTANGLE")])
                            pure ()
                l_index := (JR.inc l_index)
                pure ()
            pure ()
        return (<- JR.call this "toPoints_1" #[l_pointVector])
    catch jex0 =>
        if (<- JR.isInstanceOfAny jex0 #["JSONException"]) then
            let mut l_e : JV := jex0
            throw (<- JR.new "IllegalArgumentException" #[(<- JR.getField this "ERROR_PARSE_SVG_JSON"), l_e])
        else
            throw jex0
    pure JV.null


def m_addShapes_3 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_pointVector : JV := (JR.arg jargs 0)
    let mut l_value : JV := (JR.arg jargs 1)
    let mut l_shapeType : JV := (JR.arg jargs 2)
    if JR.truth (<- JR.instanceOf l_value "JSONArray") then
        let mut l_array : JV := l_value
        let mut l_size : JV := (JR.asI (<- JR.call l_array "length_0" #[]))
        if true then
            let mut l_index : JV := (JR.asI (JV.int 0))
            repeat
                if !(JR.truth (<- JR.lt l_index l_size)) then break
                let _ := (<- JR.call this "addShape_3" #[l_pointVector, (<- JR.call l_array "opt_1" #[l_index]), l_shapeType])
                l_index := (JR.inc l_index)
                pure ()
            pure ()
        pure ()
    else
        let _ := (<- JR.call this "addShape_3" #[l_pointVector, l_value, l_shapeType])
        pure ()
    pure JV.null


def m_addShape_3 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_pointVector : JV := (JR.arg jargs 0)
    let mut l_value : JV := (JR.arg jargs 1)
    let mut l_shapeType : JV := (JR.arg jargs 2)
    let mut l_shape : JV := (<- JR.call this "asObject_2" #[l_value, (<- JR.call l_shapeType "getName_0" #[])])
    if JR.truth (<- JR.eq l_shapeType (<- JR.getField (<- JR.getField this "shapeTypeFactory") "LINE")) then
        let _ := (<- JR.call this "addLine_2" #[l_pointVector, l_shape])
        pure ()
    else
        if JR.truth (<- JR.eq l_shapeType (<- JR.getField (<- JR.getField this "shapeTypeFactory") "CIRCLE")) then
            let _ := (<- JR.call this "addCircle_2" #[l_pointVector, l_shape])
            pure ()
        else
            let _ := (<- JR.call this "addRectangle_2" #[l_pointVector, l_shape])
            pure ()
    pure JV.null


def m_addLine_2 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_pointVector : JV := (JR.arg jargs 0)
    let mut l_line : JV := (JR.arg jargs 1)
    let _ := (<- JR.call this "addPoint_3" #[l_pointVector, (<- JR.call this "readInt_2" #[l_line, (<- JR.getField this "KEY_X1")]), (<- JR.call this "readInt_2" #[l_line, (<- JR.getField this "KEY_Y1")])])
    let _ := (<- JR.call this "addPoint_3" #[l_pointVector, (<- JR.call this "readInt_2" #[l_line, (<- JR.getField this "KEY_X2")]), (<- JR.call this "readInt_2" #[l_line, (<- JR.getField this "KEY_Y2")])])
    let _ := (<- JR.call this "addSeparator_1" #[l_pointVector])
    pure JV.null


def m_addCircle_2 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_pointVector : JV := (JR.arg jargs 0)
    let mut l_circle : JV := (JR.arg jargs 1)
    let mut l_cx : JV := (JR.asI (<- JR.call this "readInt_2" #[l_circle, (<- JR.getField this "KEY_CX")]))
    let mut l_cy : JV := (JR.asI (<- JR.call this "readInt_2" #[l_circle, (<- JR.getField this "KEY_CY")]))
    let mut l_radius : JV := (JR.asI (<- JR.call this "readInt_2" #[l_circle, (<- JR.getField this "KEY_R")]))
    if true then
        let mut l_index : JV := (JR.asI (JV.int 0))
        repeat
            if !(JR.truth (<- JR.le l_index (<- JR.getField this "CIRCLE_SEGMENTS"))) then break
            let mut l_angle : JV := (JR.asD (<- JR.div ((<- JR.mul (<- JR.mul (<- JR.getStatic "Math" "PI") (JV.double 2.0)) (JR.toD l_index))) (JR.toD (<- JR.getField this "CIRCLE_SEGMENTS"))))
            let mut l_x : JV := (JR.asI (JR.toI (<- JR.callStatic "Math" "round_1" #[(<- JR.add (JR.toD l_cx) ((<- JR.mul (<- JR.callStatic "Math" "cos_1" #[l_angle]) (JR.toD l_radius))))])))
            let mut l_y : JV := (JR.asI (JR.toI (<- JR.callStatic "Math" "round_1" #[(<- JR.add (JR.toD l_cy) ((<- JR.mul (<- JR.callStatic "Math" "sin_1" #[l_angle]) (JR.toD l_radius))))])))
            let _ := (<- JR.call this "addPoint_3" #[l_pointVector, l_x, l_y])
            l_index := (JR.inc l_index)
            pure ()
        pure ()
    let _ := (<- JR.call this "addSeparator_1" #[l_pointVector])
    pure JV.null


def m_addRectangle_2 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_pointVector : JV := (JR.arg jargs 0)
    let mut l_rectangle : JV := (JR.arg jargs 1)
    let mut l_x : JV := (JR.asI (<- JR.call this "readInt_3" #[l_rectangle, (<- JR.getField this "KEY_X"), (JV.int 0)]))
    let mut l_y : JV := (JR.asI (<- JR.call this "readInt_3" #[l_rectangle, (<- JR.getField this "KEY_Y"), (JV.int 0)]))
    let mut l_width : JV := (JR.asI (<- JR.call this "readInt_2" #[l_rectangle, (<- JR.getField (<- JR.getField this "graphicsStrings") "WIDTH")]))
    let mut l_height : JV := (JR.asI (<- JR.call this "readInt_2" #[l_rectangle, (<- JR.getField (<- JR.getField this "graphicsStrings") "HEIGHT")]))
    let _ := (<- JR.call this "addPoint_3" #[l_pointVector, l_x, l_y])
    let _ := (<- JR.call this "addPoint_3" #[l_pointVector, (<- JR.add l_x l_width), l_y])
    let _ := (<- JR.call this "addPoint_3" #[l_pointVector, (<- JR.add l_x l_width), (<- JR.add l_y l_height)])
    let _ := (<- JR.call this "addPoint_3" #[l_pointVector, l_x, (<- JR.add l_y l_height)])
    let _ := (<- JR.call this "addPoint_3" #[l_pointVector, l_x, l_y])
    let _ := (<- JR.call this "addSeparator_1" #[l_pointVector])
    pure JV.null


def m_addPoint_3 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_pointVector : JV := (JR.arg jargs 0)
    let mut l_x : JV := (JR.asI (JR.arg jargs 1))
    let mut l_y : JV := (JR.asI (JR.arg jargs 2))
    let _ := (<- JR.call l_pointVector "add_1" #[(<- JR.arrayOf "I" #[l_x, l_y])])
    pure JV.null


def m_addSeparator_1 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_pointVector : JV := (JR.arg jargs 0)
    let _ := (<- JR.call l_pointVector "add_1" #[(<- JR.arrayOf "I" #[(<- JR.aget (<- JR.getField this "SHAPE_SEPARATOR") (JV.int 0)), (<- JR.aget (<- JR.getField this "SHAPE_SEPARATOR") (JV.int 1))])])
    pure JV.null


def m_readInt_2 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_anyType : JV := (JR.arg jargs 0)
    let mut l_key : JV := (JR.arg jargs 1)
    let mut l_value : JV := (<- JR.call l_anyType "get_1" #[l_key])
    if JR.truth (<- JR.eq l_value JV.null) then
        throw (<- JR.new "IllegalArgumentException" #[(<- JR.concat (<- JR.getField this "ERROR_MISSING_KEY_PREFIX") l_key)])
    return (JR.asI (<- JR.call this "toInt_2" #[l_value, l_key]))


def m_readInt_3 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_anyType : JV := (JR.arg jargs 0)
    let mut l_key : JV := (JR.arg jargs 1)
    let mut l_defaultValue : JV := (JR.asI (JR.arg jargs 2))
    try
        if JR.truth (<- JR.call l_anyType "has_1" #[l_key]) then
            let mut l_value : JV := (<- JR.call l_anyType "get_1" #[l_key])
            return (JR.asI (<- JR.call this "toInt_2" #[l_value, l_key]))
        pure ()
    catch jex1 =>
        if (<- JR.isInstanceOfAny jex1 #["Exception"]) then
            let mut l_e : JV := jex1
            let _ := (<- JR.call l_e "printStackTrace_0" #[])
            pure ()
        else
            throw jex1
    return (JR.asI l_defaultValue)


def m_toInt_2 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_value : JV := (JR.arg jargs 0)
    let mut l_key : JV := (JR.arg jargs 1)
    if JR.truth (<- JR.instanceOf l_value "Number") then
        return (JR.asI (JR.toI (<- JR.callStatic "Math" "round_1" #[(<- JR.call (l_value) "doubleValue_0" #[])])))
    if JR.truth (<- JR.instanceOf l_value "String") then
        return (JR.asI (JR.toI (<- JR.callStatic "Math" "round_1" #[(<- JR.callStatic "Double" "parseDouble_1" #[l_value])])))
    throw (<- JR.new "IllegalArgumentException" #[(<- JR.concat (<- JR.getField this "ERROR_INVALID_NUMBER_PREFIX") l_key)])


def m_asObject_2 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_value : JV := (JR.arg jargs 0)
    let mut l_name : JV := (JR.arg jargs 1)
    if JR.truth (<- JR.instanceOf l_value "JSONObject") then
        return l_value
    throw (<- JR.new "IllegalArgumentException" #[(<- JR.concat (<- JR.getField this "ERROR_EXPECTED_OBJECT_PREFIX") l_name)])


def m_toPoints_1 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_pointVector : JV := (JR.arg jargs 0)
    if JR.truth (<- JR.eq (<- JR.call l_pointVector "size_0" #[]) (JV.int 0)) then
        return (<- JR.getField this "EMPTY_POINTS")
    let mut l_points : JV := (<- JR.newArray "I" 2 #[(<- JR.call l_pointVector "size_0" #[]), (JV.int 2)])
    if true then
        let mut l_index : JV := (JR.asI (JV.int 0))
        repeat
            if !(JR.truth (<- JR.lt l_index (<- JR.call l_pointVector "size_0" #[]))) then break
            let mut l_point : JV := (<- JR.call l_pointVector "get_1" #[l_index])
            JR.aset l_points l_index l_point
            l_index := (JR.inc l_index)
            pure ()
        pure ()
    return l_points


def m_main_1 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_args : JV := (JR.arg jargs 0)
    let mut l_svgAsJson : JV := (<- JR.concat (<- JR.concat (<- JR.concat (<- JR.concat (<- JR.concat (<- JR.concat (<- JR.concat (<- JR.concat (<- JR.concat (JV.str "{\"svg\": {\n") (JV.str "    \"rect\": {\n")) (JV.str "        \"width\": 20,\n")) (JV.str "        \"fill\": \"#008c00\",\n")) (JV.str "        \"height\": 20\n")) (JV.str "    },\n")) (JV.str "    \"xmlns\": \"http://www.w3.org/2000/svg\",\n")) (JV.str "    \"width\": 20,\n")) (JV.str "    \"height\": 20\n")) (JV.str "}}\n"))
    let mut l_points : JV := (<- JR.call (<- JR.callStatic "SVGAsJSONSimpleLoader" "getInstance_0" #[]) "load_1" #[l_svgAsJson])
    let mut l_stringBuilder : JV := (<- JR.new "StringMaker" #[])
    let mut l_size : JV := (JR.asI (<- JR.alen l_points))
    if true then
        let mut l_index : JV := (JR.asI (JV.int 0))
        repeat
            if !(JR.truth (<- JR.lt l_index l_size)) then break
            let mut l_size2 : JV := (JR.asI (<- JR.alen (<- JR.aget l_points l_index)))
            if true then
                let mut l_index2 : JV := (JR.asI (JV.int 0))
                repeat
                    if !(JR.truth (<- JR.lt l_index2 l_size2)) then break
                    let _ := (<- JR.call l_stringBuilder "appendint_1" #[(JR.toI (<- JR.aget (<- JR.aget l_points l_index) l_index2))])
                    let _ := (<- JR.call l_stringBuilder "append_1" #[(<- JR.getField (<- JR.callStatic "CommonSeps" "getInstance_0" #[]) "COMMA")])
                    l_index2 := (JR.inc l_index2)
                    pure ()
                pure ()
            l_index := (JR.inc l_index)
            pure ()
        pure ()
    let _ := (<- JR.call (<- JR.getStatic "System" "out") "println_1" #[(<- JR.call l_stringBuilder "toString_0" #[])])
    pure JV.null


def jinit_0 (this : JV) (jargs : Array JV) : JM JV := do
    let _ <- JR.superInit "Object" this #[]
    let _ <- jfields this
    pure this

initialize JR.registerClass {
    name := "SVGAsJSONSimpleLoader",
    javaName := "org.allbinary.animation.SVGAsJSONSimpleLoader",
    super := "Object",
    interfaces := #[],
    isInterface := false,
    fields := #[("graphicsStrings", JV.null), ("shapeTypeFactory", JV.null), ("KEY_SVG", JV.null), ("KEY_X1", JV.null), ("KEY_Y1", JV.null), ("KEY_X2", JV.null), ("KEY_Y2", JV.null), ("KEY_CX", JV.null), ("KEY_CY", JV.null), ("KEY_R", JV.null), ("KEY_X", JV.null), ("KEY_Y", JV.null), ("ERROR_PARSE_SVG_JSON", JV.null), ("ERROR_MISSING_KEY_PREFIX", JV.null), ("ERROR_INVALID_NUMBER_PREFIX", JV.null), ("ERROR_EXPECTED_OBJECT_PREFIX", JV.null), ("EMPTY_POINTS", JV.null), ("SHAPE_SEPARATOR", JV.null), ("CIRCLE_SEGMENTS", (JV.int 0))],
    statics := #[("instance", JV.null)],
    methods := #[
        ("getInstance_0", #[], true, m_getInstance_0), 
        ("load_1", #["String"], false, m_load_1), 
        ("addShapes_3", #["BasicArrayList", "Any", "ShapeType"], false, m_addShapes_3), 
        ("addShape_3", #["BasicArrayList", "Any", "ShapeType"], false, m_addShape_3), 
        ("addLine_2", #["BasicArrayList", "JSONObject"], false, m_addLine_2), 
        ("addCircle_2", #["BasicArrayList", "JSONObject"], false, m_addCircle_2), 
        ("addRectangle_2", #["BasicArrayList", "JSONObject"], false, m_addRectangle_2), 
        ("addPoint_3", #["BasicArrayList", "int", "int"], false, m_addPoint_3), 
        ("addSeparator_1", #["BasicArrayList"], false, m_addSeparator_1), 
        ("readInt_2", #["JSONObject", "String"], false, m_readInt_2), 
        ("readInt_3", #["JSONObject", "String", "int"], false, m_readInt_3), 
        ("toInt_2", #["Any", "String"], false, m_toInt_2), 
        ("asObject_2", #["Any", "String"], false, m_asObject_2), 
        ("toPoints_1", #["BasicArrayList"], false, m_toPoints_1), 
        ("main_1", #["StringArr"], true, m_main_1), 
        ("jinit_0", #[], false, jinit_0)],
    fieldInit := jfields,
    clinit := jclinit }

end jclass_SVGAsJSONSimpleLoader


