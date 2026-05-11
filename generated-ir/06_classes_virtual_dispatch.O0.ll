; ModuleID = '/home/terencem/Desktop/llv-practice/exercises/06_classes_virtual_dispatch.cpp'
source_filename = "/home/terencem/Desktop/llv-practice/exercises/06_classes_virtual_dispatch.cpp"
target datalayout = "e-m:e-p270:32:32-p271:32:32-p272:64:64-i64:64-f80:128-n8:16:32:64-S128"
target triple = "x86_64-pc-linux-gnu"

%class.Shape = type { i32 (...)** }
%class.Rectangle = type { %class.Shape, i32, i32 }
%class.Square = type <{ %class.Shape, i32, [4 x i8] }>
%"class.std::unique_ptr" = type { %"struct.std::__uniq_ptr_data" }
%"struct.std::__uniq_ptr_data" = type { %"class.std::__uniq_ptr_impl" }
%"class.std::__uniq_ptr_impl" = type { %"class.std::tuple" }
%"class.std::tuple" = type { %"struct.std::_Tuple_impl" }
%"struct.std::_Tuple_impl" = type { %"struct.std::_Head_base.1" }
%"struct.std::_Head_base.1" = type { %class.Shape* }
%"class.std::unique_ptr.2" = type { %"struct.std::__uniq_ptr_data.3" }
%"struct.std::__uniq_ptr_data.3" = type { %"class.std::__uniq_ptr_impl.4" }
%"class.std::__uniq_ptr_impl.4" = type { %"class.std::tuple.5" }
%"class.std::tuple.5" = type { %"struct.std::_Tuple_impl.6" }
%"struct.std::_Tuple_impl.6" = type { %"struct.std::_Head_base.9" }
%"struct.std::_Head_base.9" = type { %class.Rectangle* }
%"struct.std::default_delete" = type { i8 }
%"struct.std::default_delete.10" = type { i8 }
%"struct.std::_Tuple_impl.7" = type { i8 }
%"struct.std::_Head_base.8" = type { i8 }
%"struct.std::_Tuple_impl.0" = type { i8 }
%"struct.std::_Head_base" = type { i8 }

$_ZN9RectangleC2Eii = comdat any

$_ZN6SquareC2Ei = comdat any

$_ZSt11make_uniqueI9RectangleJiiEENSt9_MakeUniqIT_E15__single_objectEDpOT0_ = comdat any

$_ZNSt10unique_ptrI5ShapeSt14default_deleteIS0_EEC2I9RectangleS1_IS5_EvEEOS_IT_T0_E = comdat any

$_ZNSt10unique_ptrI9RectangleSt14default_deleteIS0_EED2Ev = comdat any

$_ZNKSt10unique_ptrI5ShapeSt14default_deleteIS0_EEdeEv = comdat any

$_ZNSt10unique_ptrI5ShapeSt14default_deleteIS0_EED2Ev = comdat any

$_ZN6SquareD2Ev = comdat any

$_ZN9RectangleD2Ev = comdat any

$_ZN5ShapeC2Ev = comdat any

$_ZN9RectangleD0Ev = comdat any

$_ZNK9Rectangle4areaEv = comdat any

$_ZNK9Rectangle9perimeterEv = comdat any

$_ZN5ShapeD2Ev = comdat any

$_ZN5ShapeD0Ev = comdat any

$_ZN6SquareD0Ev = comdat any

$_ZNK6Square4areaEv = comdat any

$_ZNK6Square9perimeterEv = comdat any

$_ZSt7forwardIiEOT_RNSt16remove_referenceIS0_E4typeE = comdat any

$_ZNSt10unique_ptrI9RectangleSt14default_deleteIS0_EEC2IS2_vEEPS0_ = comdat any

$_ZNSt15__uniq_ptr_dataI9RectangleSt14default_deleteIS0_ELb1ELb1EECI2St15__uniq_ptr_implIS0_S2_EEPS0_ = comdat any

$__clang_call_terminate = comdat any

$_ZNSt15__uniq_ptr_implI9RectangleSt14default_deleteIS0_EEC2EPS0_ = comdat any

$_ZNSt5tupleIJP9RectangleSt14default_deleteIS0_EEEC2ILb1ELb1EEEv = comdat any

$_ZNSt15__uniq_ptr_implI9RectangleSt14default_deleteIS0_EE6_M_ptrEv = comdat any

$_ZNSt11_Tuple_implILm0EJP9RectangleSt14default_deleteIS0_EEEC2Ev = comdat any

$_ZNSt11_Tuple_implILm1EJSt14default_deleteI9RectangleEEEC2Ev = comdat any

$_ZNSt10_Head_baseILm0EP9RectangleLb0EEC2Ev = comdat any

$_ZNSt10_Head_baseILm1ESt14default_deleteI9RectangleELb1EEC2Ev = comdat any

$_ZSt3getILm0EJP9RectangleSt14default_deleteIS0_EEERNSt13tuple_elementIXT_ESt5tupleIJDpT0_EEE4typeERS8_ = comdat any

$_ZSt12__get_helperILm0EP9RectangleJSt14default_deleteIS0_EEERT0_RSt11_Tuple_implIXT_EJS4_DpT1_EE = comdat any

$_ZNSt11_Tuple_implILm0EJP9RectangleSt14default_deleteIS0_EEE7_M_headERS4_ = comdat any

$_ZNSt10_Head_baseILm0EP9RectangleLb0EE7_M_headERS2_ = comdat any

$_ZNSt10unique_ptrI9RectangleSt14default_deleteIS0_EE11get_deleterEv = comdat any

$_ZNKSt14default_deleteI9RectangleEclEPS0_ = comdat any

$_ZSt4moveIRP9RectangleEONSt16remove_referenceIT_E4typeEOS4_ = comdat any

$_ZNSt15__uniq_ptr_implI9RectangleSt14default_deleteIS0_EE10_M_deleterEv = comdat any

$_ZSt3getILm1EJP9RectangleSt14default_deleteIS0_EEERNSt13tuple_elementIXT_ESt5tupleIJDpT0_EEE4typeERS8_ = comdat any

$_ZSt12__get_helperILm1ESt14default_deleteI9RectangleEJEERT0_RSt11_Tuple_implIXT_EJS3_DpT1_EE = comdat any

$_ZNSt11_Tuple_implILm1EJSt14default_deleteI9RectangleEEE7_M_headERS3_ = comdat any

$_ZNSt10_Head_baseILm1ESt14default_deleteI9RectangleELb1EE7_M_headERS3_ = comdat any

$_ZNSt10unique_ptrI9RectangleSt14default_deleteIS0_EE7releaseEv = comdat any

$_ZSt7forwardISt14default_deleteI9RectangleEEOT_RNSt16remove_referenceIS3_E4typeE = comdat any

$_ZNSt15__uniq_ptr_dataI5ShapeSt14default_deleteIS0_ELb1ELb1EECI2St15__uniq_ptr_implIS0_S2_EIS1_I9RectangleEEEPS0_OT_ = comdat any

$_ZNSt15__uniq_ptr_implI9RectangleSt14default_deleteIS0_EE7releaseEv = comdat any

$_ZNSt15__uniq_ptr_implI5ShapeSt14default_deleteIS0_EEC2IS1_I9RectangleEEEPS0_OT_ = comdat any

$_ZNSt5tupleIJP5ShapeSt14default_deleteIS0_EEEC2IRS1_S2_I9RectangleELb1EEEOT_OT0_ = comdat any

$_ZSt7forwardIRP5ShapeEOT_RNSt16remove_referenceIS3_E4typeE = comdat any

$_ZNSt11_Tuple_implILm0EJP5ShapeSt14default_deleteIS0_EEEC2IRS1_JS2_I9RectangleEEvEEOT_DpOT0_ = comdat any

$_ZNSt11_Tuple_implILm1EJSt14default_deleteI5ShapeEEEC2IS0_I9RectangleEEEOT_ = comdat any

$_ZNSt10_Head_baseILm0EP5ShapeLb0EEC2IRS1_EEOT_ = comdat any

$_ZNSt10_Head_baseILm1ESt14default_deleteI5ShapeELb1EEC2IS0_I9RectangleEEEOT_ = comdat any

$_ZNSt14default_deleteI5ShapeEC2I9RectanglevEERKS_IT_E = comdat any

$_ZNSt15__uniq_ptr_implI5ShapeSt14default_deleteIS0_EE6_M_ptrEv = comdat any

$_ZNSt10unique_ptrI5ShapeSt14default_deleteIS0_EE11get_deleterEv = comdat any

$_ZNKSt14default_deleteI5ShapeEclEPS0_ = comdat any

$_ZSt4moveIRP5ShapeEONSt16remove_referenceIT_E4typeEOS4_ = comdat any

$_ZSt3getILm0EJP5ShapeSt14default_deleteIS0_EEERNSt13tuple_elementIXT_ESt5tupleIJDpT0_EEE4typeERS8_ = comdat any

$_ZSt12__get_helperILm0EP5ShapeJSt14default_deleteIS0_EEERT0_RSt11_Tuple_implIXT_EJS4_DpT1_EE = comdat any

$_ZNSt11_Tuple_implILm0EJP5ShapeSt14default_deleteIS0_EEE7_M_headERS4_ = comdat any

$_ZNSt10_Head_baseILm0EP5ShapeLb0EE7_M_headERS2_ = comdat any

$_ZNSt15__uniq_ptr_implI5ShapeSt14default_deleteIS0_EE10_M_deleterEv = comdat any

$_ZSt3getILm1EJP5ShapeSt14default_deleteIS0_EEERNSt13tuple_elementIXT_ESt5tupleIJDpT0_EEE4typeERS8_ = comdat any

$_ZSt12__get_helperILm1ESt14default_deleteI5ShapeEJEERT0_RSt11_Tuple_implIXT_EJS3_DpT1_EE = comdat any

$_ZNSt11_Tuple_implILm1EJSt14default_deleteI5ShapeEEE7_M_headERS3_ = comdat any

$_ZNSt10_Head_baseILm1ESt14default_deleteI5ShapeELb1EE7_M_headERS3_ = comdat any

$_ZNKSt10unique_ptrI5ShapeSt14default_deleteIS0_EE3getEv = comdat any

$_ZNKSt15__uniq_ptr_implI5ShapeSt14default_deleteIS0_EE6_M_ptrEv = comdat any

$_ZSt3getILm0EJP5ShapeSt14default_deleteIS0_EEERKNSt13tuple_elementIXT_ESt5tupleIJDpT0_EEE4typeERKS8_ = comdat any

$_ZSt12__get_helperILm0EP5ShapeJSt14default_deleteIS0_EEERKT0_RKSt11_Tuple_implIXT_EJS4_DpT1_EE = comdat any

$_ZNSt11_Tuple_implILm0EJP5ShapeSt14default_deleteIS0_EEE7_M_headERKS4_ = comdat any

$_ZNSt10_Head_baseILm0EP5ShapeLb0EE7_M_headERKS2_ = comdat any

$_ZTV9Rectangle = comdat any

$_ZTS9Rectangle = comdat any

$_ZTS5Shape = comdat any

$_ZTI5Shape = comdat any

$_ZTI9Rectangle = comdat any

$_ZTV5Shape = comdat any

$_ZTV6Square = comdat any

$_ZTS6Square = comdat any

$_ZTI6Square = comdat any

@.str = private unnamed_addr constant [18 x i8] c"virtual total=%d\0A\00", align 1
@_ZTV9Rectangle = linkonce_odr dso_local unnamed_addr constant { [6 x i8*] } { [6 x i8*] [i8* null, i8* bitcast ({ i8*, i8*, i8* }* @_ZTI9Rectangle to i8*), i8* bitcast (void (%class.Rectangle*)* @_ZN9RectangleD2Ev to i8*), i8* bitcast (void (%class.Rectangle*)* @_ZN9RectangleD0Ev to i8*), i8* bitcast (i32 (%class.Rectangle*)* @_ZNK9Rectangle4areaEv to i8*), i8* bitcast (i32 (%class.Rectangle*)* @_ZNK9Rectangle9perimeterEv to i8*)] }, comdat, align 8
@_ZTVN10__cxxabiv120__si_class_type_infoE = external global i8*
@_ZTS9Rectangle = linkonce_odr dso_local constant [11 x i8] c"9Rectangle\00", comdat, align 1
@_ZTVN10__cxxabiv117__class_type_infoE = external global i8*
@_ZTS5Shape = linkonce_odr dso_local constant [7 x i8] c"5Shape\00", comdat, align 1
@_ZTI5Shape = linkonce_odr dso_local constant { i8*, i8* } { i8* bitcast (i8** getelementptr inbounds (i8*, i8** @_ZTVN10__cxxabiv117__class_type_infoE, i64 2) to i8*), i8* getelementptr inbounds ([7 x i8], [7 x i8]* @_ZTS5Shape, i32 0, i32 0) }, comdat, align 8
@_ZTI9Rectangle = linkonce_odr dso_local constant { i8*, i8*, i8* } { i8* bitcast (i8** getelementptr inbounds (i8*, i8** @_ZTVN10__cxxabiv120__si_class_type_infoE, i64 2) to i8*), i8* getelementptr inbounds ([11 x i8], [11 x i8]* @_ZTS9Rectangle, i32 0, i32 0), i8* bitcast ({ i8*, i8* }* @_ZTI5Shape to i8*) }, comdat, align 8
@_ZTV5Shape = linkonce_odr dso_local unnamed_addr constant { [6 x i8*] } { [6 x i8*] [i8* null, i8* bitcast ({ i8*, i8* }* @_ZTI5Shape to i8*), i8* bitcast (void (%class.Shape*)* @_ZN5ShapeD2Ev to i8*), i8* bitcast (void (%class.Shape*)* @_ZN5ShapeD0Ev to i8*), i8* bitcast (void ()* @__cxa_pure_virtual to i8*), i8* bitcast (void ()* @__cxa_pure_virtual to i8*)] }, comdat, align 8
@_ZTV6Square = linkonce_odr dso_local unnamed_addr constant { [6 x i8*] } { [6 x i8*] [i8* null, i8* bitcast ({ i8*, i8*, i8* }* @_ZTI6Square to i8*), i8* bitcast (void (%class.Square*)* @_ZN6SquareD2Ev to i8*), i8* bitcast (void (%class.Square*)* @_ZN6SquareD0Ev to i8*), i8* bitcast (i32 (%class.Square*)* @_ZNK6Square4areaEv to i8*), i8* bitcast (i32 (%class.Square*)* @_ZNK6Square9perimeterEv to i8*)] }, comdat, align 8
@_ZTS6Square = linkonce_odr dso_local constant [8 x i8] c"6Square\00", comdat, align 1
@_ZTI6Square = linkonce_odr dso_local constant { i8*, i8*, i8* } { i8* bitcast (i8** getelementptr inbounds (i8*, i8** @_ZTVN10__cxxabiv120__si_class_type_infoE, i64 2) to i8*), i8* getelementptr inbounds ([8 x i8], [8 x i8]* @_ZTS6Square, i32 0, i32 0), i8* bitcast ({ i8*, i8* }* @_ZTI5Shape to i8*) }, comdat, align 8

; Function Attrs: mustprogress noinline optnone uwtable
define dso_local noundef i32 @_Z7measureRK5Shape(%class.Shape* noundef nonnull align 8 dereferenceable(8) %0) #0 {
  %2 = alloca %class.Shape*, align 8
  store %class.Shape* %0, %class.Shape** %2, align 8
  %3 = load %class.Shape*, %class.Shape** %2, align 8
  %4 = bitcast %class.Shape* %3 to i32 (%class.Shape*)***
  %5 = load i32 (%class.Shape*)**, i32 (%class.Shape*)*** %4, align 8
  %6 = getelementptr inbounds i32 (%class.Shape*)*, i32 (%class.Shape*)** %5, i64 2
  %7 = load i32 (%class.Shape*)*, i32 (%class.Shape*)** %6, align 8
  %8 = call noundef i32 %7(%class.Shape* noundef nonnull align 8 dereferenceable(8) %3)
  %9 = load %class.Shape*, %class.Shape** %2, align 8
  %10 = bitcast %class.Shape* %9 to i32 (%class.Shape*)***
  %11 = load i32 (%class.Shape*)**, i32 (%class.Shape*)*** %10, align 8
  %12 = getelementptr inbounds i32 (%class.Shape*)*, i32 (%class.Shape*)** %11, i64 3
  %13 = load i32 (%class.Shape*)*, i32 (%class.Shape*)** %12, align 8
  %14 = call noundef i32 %13(%class.Shape* noundef nonnull align 8 dereferenceable(8) %9)
  %15 = add nsw i32 %8, %14
  ret i32 %15
}

; Function Attrs: mustprogress noinline norecurse optnone uwtable
define dso_local noundef i32 @main() #1 personality i8* bitcast (i32 (...)* @__gxx_personality_v0 to i8*) {
  %1 = alloca %class.Rectangle, align 8
  %2 = alloca %class.Square, align 8
  %3 = alloca i8*, align 8
  %4 = alloca i32, align 4
  %5 = alloca %"class.std::unique_ptr", align 8
  %6 = alloca %"class.std::unique_ptr.2", align 8
  %7 = alloca i32, align 4
  %8 = alloca i32, align 4
  %9 = alloca i32, align 4
  call void @_ZN9RectangleC2Eii(%class.Rectangle* noundef nonnull align 8 dereferenceable(16) %1, i32 noundef 8, i32 noundef 5)
  invoke void @_ZN6SquareC2Ei(%class.Square* noundef nonnull align 8 dereferenceable(16) %2, i32 noundef 6)
          to label %10 unwind label %27

10:                                               ; preds = %0
  store i32 3, i32* %7, align 4
  store i32 7, i32* %8, align 4
  invoke void @_ZSt11make_uniqueI9RectangleJiiEENSt9_MakeUniqIT_E15__single_objectEDpOT0_(%"class.std::unique_ptr.2"* sret(%"class.std::unique_ptr.2") align 8 %6, i32* noundef nonnull align 4 dereferenceable(4) %7, i32* noundef nonnull align 4 dereferenceable(4) %8)
          to label %11 unwind label %31

11:                                               ; preds = %10
  call void @_ZNSt10unique_ptrI5ShapeSt14default_deleteIS0_EEC2I9RectangleS1_IS5_EvEEOS_IT_T0_E(%"class.std::unique_ptr"* noundef nonnull align 8 dereferenceable(8) %5, %"class.std::unique_ptr.2"* noundef nonnull align 8 dereferenceable(8) %6) #10
  call void @_ZNSt10unique_ptrI9RectangleSt14default_deleteIS0_EED2Ev(%"class.std::unique_ptr.2"* noundef nonnull align 8 dereferenceable(8) %6) #10
  %12 = bitcast %class.Rectangle* %1 to %class.Shape*
  %13 = invoke noundef i32 @_Z7measureRK5Shape(%class.Shape* noundef nonnull align 8 dereferenceable(8) %12)
          to label %14 unwind label %35

14:                                               ; preds = %11
  %15 = bitcast %class.Square* %2 to %class.Shape*
  %16 = invoke noundef i32 @_Z7measureRK5Shape(%class.Shape* noundef nonnull align 8 dereferenceable(8) %15)
          to label %17 unwind label %35

17:                                               ; preds = %14
  %18 = add nsw i32 %13, %16
  %19 = invoke noundef nonnull align 8 dereferenceable(8) %class.Shape* @_ZNKSt10unique_ptrI5ShapeSt14default_deleteIS0_EEdeEv(%"class.std::unique_ptr"* noundef nonnull align 8 dereferenceable(8) %5)
          to label %20 unwind label %35

20:                                               ; preds = %17
  %21 = invoke noundef i32 @_Z7measureRK5Shape(%class.Shape* noundef nonnull align 8 dereferenceable(8) %19)
          to label %22 unwind label %35

22:                                               ; preds = %20
  %23 = add nsw i32 %18, %21
  store i32 %23, i32* %9, align 4
  %24 = load i32, i32* %9, align 4
  %25 = invoke i32 (i8*, ...) @printf(i8* noundef getelementptr inbounds ([18 x i8], [18 x i8]* @.str, i64 0, i64 0), i32 noundef %24)
          to label %26 unwind label %35

26:                                               ; preds = %22
  call void @_ZNSt10unique_ptrI5ShapeSt14default_deleteIS0_EED2Ev(%"class.std::unique_ptr"* noundef nonnull align 8 dereferenceable(8) %5) #10
  call void @_ZN6SquareD2Ev(%class.Square* noundef nonnull align 8 dereferenceable(16) %2) #10
  call void @_ZN9RectangleD2Ev(%class.Rectangle* noundef nonnull align 8 dereferenceable(16) %1) #10
  ret i32 0

27:                                               ; preds = %0
  %28 = landingpad { i8*, i32 }
          cleanup
  %29 = extractvalue { i8*, i32 } %28, 0
  store i8* %29, i8** %3, align 8
  %30 = extractvalue { i8*, i32 } %28, 1
  store i32 %30, i32* %4, align 4
  br label %40

31:                                               ; preds = %10
  %32 = landingpad { i8*, i32 }
          cleanup
  %33 = extractvalue { i8*, i32 } %32, 0
  store i8* %33, i8** %3, align 8
  %34 = extractvalue { i8*, i32 } %32, 1
  store i32 %34, i32* %4, align 4
  br label %39

35:                                               ; preds = %22, %20, %17, %14, %11
  %36 = landingpad { i8*, i32 }
          cleanup
  %37 = extractvalue { i8*, i32 } %36, 0
  store i8* %37, i8** %3, align 8
  %38 = extractvalue { i8*, i32 } %36, 1
  store i32 %38, i32* %4, align 4
  call void @_ZNSt10unique_ptrI5ShapeSt14default_deleteIS0_EED2Ev(%"class.std::unique_ptr"* noundef nonnull align 8 dereferenceable(8) %5) #10
  br label %39

39:                                               ; preds = %35, %31
  call void @_ZN6SquareD2Ev(%class.Square* noundef nonnull align 8 dereferenceable(16) %2) #10
  br label %40

40:                                               ; preds = %39, %27
  call void @_ZN9RectangleD2Ev(%class.Rectangle* noundef nonnull align 8 dereferenceable(16) %1) #10
  br label %41

41:                                               ; preds = %40
  %42 = load i8*, i8** %3, align 8
  %43 = load i32, i32* %4, align 4
  %44 = insertvalue { i8*, i32 } undef, i8* %42, 0
  %45 = insertvalue { i8*, i32 } %44, i32 %43, 1
  resume { i8*, i32 } %45
}

; Function Attrs: noinline nounwind optnone uwtable
define linkonce_odr dso_local void @_ZN9RectangleC2Eii(%class.Rectangle* noundef nonnull align 8 dereferenceable(16) %0, i32 noundef %1, i32 noundef %2) unnamed_addr #2 comdat align 2 {
  %4 = alloca %class.Rectangle*, align 8
  %5 = alloca i32, align 4
  %6 = alloca i32, align 4
  store %class.Rectangle* %0, %class.Rectangle** %4, align 8
  store i32 %1, i32* %5, align 4
  store i32 %2, i32* %6, align 4
  %7 = load %class.Rectangle*, %class.Rectangle** %4, align 8
  %8 = bitcast %class.Rectangle* %7 to %class.Shape*
  call void @_ZN5ShapeC2Ev(%class.Shape* noundef nonnull align 8 dereferenceable(8) %8) #10
  %9 = bitcast %class.Rectangle* %7 to i32 (...)***
  store i32 (...)** bitcast (i8** getelementptr inbounds ({ [6 x i8*] }, { [6 x i8*] }* @_ZTV9Rectangle, i32 0, inrange i32 0, i32 2) to i32 (...)**), i32 (...)*** %9, align 8
  %10 = getelementptr inbounds %class.Rectangle, %class.Rectangle* %7, i32 0, i32 1
  %11 = load i32, i32* %5, align 4
  store i32 %11, i32* %10, align 8
  %12 = getelementptr inbounds %class.Rectangle, %class.Rectangle* %7, i32 0, i32 2
  %13 = load i32, i32* %6, align 4
  store i32 %13, i32* %12, align 4
  ret void
}

; Function Attrs: noinline nounwind optnone uwtable
define linkonce_odr dso_local void @_ZN6SquareC2Ei(%class.Square* noundef nonnull align 8 dereferenceable(16) %0, i32 noundef %1) unnamed_addr #2 comdat align 2 {
  %3 = alloca %class.Square*, align 8
  %4 = alloca i32, align 4
  store %class.Square* %0, %class.Square** %3, align 8
  store i32 %1, i32* %4, align 4
  %5 = load %class.Square*, %class.Square** %3, align 8
  %6 = bitcast %class.Square* %5 to %class.Shape*
  call void @_ZN5ShapeC2Ev(%class.Shape* noundef nonnull align 8 dereferenceable(8) %6) #10
  %7 = bitcast %class.Square* %5 to i32 (...)***
  store i32 (...)** bitcast (i8** getelementptr inbounds ({ [6 x i8*] }, { [6 x i8*] }* @_ZTV6Square, i32 0, inrange i32 0, i32 2) to i32 (...)**), i32 (...)*** %7, align 8
  %8 = getelementptr inbounds %class.Square, %class.Square* %5, i32 0, i32 1
  %9 = load i32, i32* %4, align 4
  store i32 %9, i32* %8, align 8
  ret void
}

declare i32 @__gxx_personality_v0(...)

; Function Attrs: mustprogress noinline optnone uwtable
define linkonce_odr dso_local void @_ZSt11make_uniqueI9RectangleJiiEENSt9_MakeUniqIT_E15__single_objectEDpOT0_(%"class.std::unique_ptr.2"* noalias sret(%"class.std::unique_ptr.2") align 8 %0, i32* noundef nonnull align 4 dereferenceable(4) %1, i32* noundef nonnull align 4 dereferenceable(4) %2) #0 comdat personality i8* bitcast (i32 (...)* @__gxx_personality_v0 to i8*) {
  %4 = alloca i8*, align 8
  %5 = alloca i32*, align 8
  %6 = alloca i32*, align 8
  %7 = alloca i8*, align 8
  %8 = alloca i32, align 4
  %9 = bitcast %"class.std::unique_ptr.2"* %0 to i8*
  store i8* %9, i8** %4, align 8
  store i32* %1, i32** %5, align 8
  store i32* %2, i32** %6, align 8
  %10 = call noalias noundef nonnull i8* @_Znwm(i64 noundef 16) #11
  %11 = bitcast i8* %10 to %class.Rectangle*
  %12 = load i32*, i32** %5, align 8
  %13 = call noundef nonnull align 4 dereferenceable(4) i32* @_ZSt7forwardIiEOT_RNSt16remove_referenceIS0_E4typeE(i32* noundef nonnull align 4 dereferenceable(4) %12) #10
  %14 = load i32, i32* %13, align 4
  %15 = load i32*, i32** %6, align 8
  %16 = call noundef nonnull align 4 dereferenceable(4) i32* @_ZSt7forwardIiEOT_RNSt16remove_referenceIS0_E4typeE(i32* noundef nonnull align 4 dereferenceable(4) %15) #10
  %17 = load i32, i32* %16, align 4
  invoke void @_ZN9RectangleC2Eii(%class.Rectangle* noundef nonnull align 8 dereferenceable(16) %11, i32 noundef %14, i32 noundef %17)
          to label %18 unwind label %19

18:                                               ; preds = %3
  call void @_ZNSt10unique_ptrI9RectangleSt14default_deleteIS0_EEC2IS2_vEEPS0_(%"class.std::unique_ptr.2"* noundef nonnull align 8 dereferenceable(8) %0, %class.Rectangle* noundef %11) #10
  ret void

19:                                               ; preds = %3
  %20 = landingpad { i8*, i32 }
          cleanup
  %21 = extractvalue { i8*, i32 } %20, 0
  store i8* %21, i8** %7, align 8
  %22 = extractvalue { i8*, i32 } %20, 1
  store i32 %22, i32* %8, align 4
  call void @_ZdlPv(i8* noundef %10) #12
  br label %23

23:                                               ; preds = %19
  %24 = load i8*, i8** %7, align 8
  %25 = load i32, i32* %8, align 4
  %26 = insertvalue { i8*, i32 } undef, i8* %24, 0
  %27 = insertvalue { i8*, i32 } %26, i32 %25, 1
  resume { i8*, i32 } %27
}

; Function Attrs: noinline nounwind optnone uwtable
define linkonce_odr dso_local void @_ZNSt10unique_ptrI5ShapeSt14default_deleteIS0_EEC2I9RectangleS1_IS5_EvEEOS_IT_T0_E(%"class.std::unique_ptr"* noundef nonnull align 8 dereferenceable(8) %0, %"class.std::unique_ptr.2"* noundef nonnull align 8 dereferenceable(8) %1) unnamed_addr #2 comdat align 2 personality i8* bitcast (i32 (...)* @__gxx_personality_v0 to i8*) {
  %3 = alloca %"class.std::unique_ptr"*, align 8
  %4 = alloca %"class.std::unique_ptr.2"*, align 8
  store %"class.std::unique_ptr"* %0, %"class.std::unique_ptr"** %3, align 8
  store %"class.std::unique_ptr.2"* %1, %"class.std::unique_ptr.2"** %4, align 8
  %5 = load %"class.std::unique_ptr"*, %"class.std::unique_ptr"** %3, align 8
  %6 = getelementptr inbounds %"class.std::unique_ptr", %"class.std::unique_ptr"* %5, i32 0, i32 0
  %7 = load %"class.std::unique_ptr.2"*, %"class.std::unique_ptr.2"** %4, align 8
  %8 = call noundef %class.Rectangle* @_ZNSt10unique_ptrI9RectangleSt14default_deleteIS0_EE7releaseEv(%"class.std::unique_ptr.2"* noundef nonnull align 8 dereferenceable(8) %7) #10
  %9 = bitcast %class.Rectangle* %8 to %class.Shape*
  %10 = load %"class.std::unique_ptr.2"*, %"class.std::unique_ptr.2"** %4, align 8
  %11 = call noundef nonnull align 1 dereferenceable(1) %"struct.std::default_delete"* @_ZNSt10unique_ptrI9RectangleSt14default_deleteIS0_EE11get_deleterEv(%"class.std::unique_ptr.2"* noundef nonnull align 8 dereferenceable(8) %10) #10
  %12 = call noundef nonnull align 1 dereferenceable(1) %"struct.std::default_delete"* @_ZSt7forwardISt14default_deleteI9RectangleEEOT_RNSt16remove_referenceIS3_E4typeE(%"struct.std::default_delete"* noundef nonnull align 1 dereferenceable(1) %11) #10
  invoke void @_ZNSt15__uniq_ptr_dataI5ShapeSt14default_deleteIS0_ELb1ELb1EECI2St15__uniq_ptr_implIS0_S2_EIS1_I9RectangleEEEPS0_OT_(%"struct.std::__uniq_ptr_data"* noundef nonnull align 8 dereferenceable(8) %6, %class.Shape* noundef %9, %"struct.std::default_delete"* noundef nonnull align 1 dereferenceable(1) %12)
          to label %13 unwind label %14

13:                                               ; preds = %2
  ret void

14:                                               ; preds = %2
  %15 = landingpad { i8*, i32 }
          catch i8* null
  %16 = extractvalue { i8*, i32 } %15, 0
  call void @__clang_call_terminate(i8* %16) #13
  unreachable
}

; Function Attrs: noinline nounwind optnone uwtable
define linkonce_odr dso_local void @_ZNSt10unique_ptrI9RectangleSt14default_deleteIS0_EED2Ev(%"class.std::unique_ptr.2"* noundef nonnull align 8 dereferenceable(8) %0) unnamed_addr #2 comdat align 2 personality i8* bitcast (i32 (...)* @__gxx_personality_v0 to i8*) {
  %2 = alloca %"class.std::unique_ptr.2"*, align 8
  %3 = alloca %class.Rectangle**, align 8
  store %"class.std::unique_ptr.2"* %0, %"class.std::unique_ptr.2"** %2, align 8
  %4 = load %"class.std::unique_ptr.2"*, %"class.std::unique_ptr.2"** %2, align 8
  %5 = getelementptr inbounds %"class.std::unique_ptr.2", %"class.std::unique_ptr.2"* %4, i32 0, i32 0
  %6 = bitcast %"struct.std::__uniq_ptr_data.3"* %5 to %"class.std::__uniq_ptr_impl.4"*
  %7 = call noundef nonnull align 8 dereferenceable(8) %class.Rectangle** @_ZNSt15__uniq_ptr_implI9RectangleSt14default_deleteIS0_EE6_M_ptrEv(%"class.std::__uniq_ptr_impl.4"* noundef nonnull align 8 dereferenceable(8) %6)
  store %class.Rectangle** %7, %class.Rectangle*** %3, align 8
  %8 = load %class.Rectangle**, %class.Rectangle*** %3, align 8
  %9 = load %class.Rectangle*, %class.Rectangle** %8, align 8
  %10 = icmp ne %class.Rectangle* %9, null
  br i1 %10, label %11, label %17

11:                                               ; preds = %1
  %12 = call noundef nonnull align 1 dereferenceable(1) %"struct.std::default_delete"* @_ZNSt10unique_ptrI9RectangleSt14default_deleteIS0_EE11get_deleterEv(%"class.std::unique_ptr.2"* noundef nonnull align 8 dereferenceable(8) %4) #10
  %13 = load %class.Rectangle**, %class.Rectangle*** %3, align 8
  %14 = call noundef nonnull align 8 dereferenceable(8) %class.Rectangle** @_ZSt4moveIRP9RectangleEONSt16remove_referenceIT_E4typeEOS4_(%class.Rectangle** noundef nonnull align 8 dereferenceable(8) %13) #10
  %15 = load %class.Rectangle*, %class.Rectangle** %14, align 8
  invoke void @_ZNKSt14default_deleteI9RectangleEclEPS0_(%"struct.std::default_delete"* noundef nonnull align 1 dereferenceable(1) %12, %class.Rectangle* noundef %15)
          to label %16 unwind label %19

16:                                               ; preds = %11
  br label %17

17:                                               ; preds = %16, %1
  %18 = load %class.Rectangle**, %class.Rectangle*** %3, align 8
  store %class.Rectangle* null, %class.Rectangle** %18, align 8
  ret void

19:                                               ; preds = %11
  %20 = landingpad { i8*, i32 }
          catch i8* null
  %21 = extractvalue { i8*, i32 } %20, 0
  call void @__clang_call_terminate(i8* %21) #13
  unreachable
}

; Function Attrs: mustprogress noinline nounwind optnone uwtable
define linkonce_odr dso_local noundef nonnull align 8 dereferenceable(8) %class.Shape* @_ZNKSt10unique_ptrI5ShapeSt14default_deleteIS0_EEdeEv(%"class.std::unique_ptr"* noundef nonnull align 8 dereferenceable(8) %0) #3 comdat align 2 {
  %2 = alloca %"class.std::unique_ptr"*, align 8
  store %"class.std::unique_ptr"* %0, %"class.std::unique_ptr"** %2, align 8
  %3 = load %"class.std::unique_ptr"*, %"class.std::unique_ptr"** %2, align 8
  br label %4

4:                                                ; preds = %1
  br label %5

5:                                                ; preds = %4
  %6 = call noundef %class.Shape* @_ZNKSt10unique_ptrI5ShapeSt14default_deleteIS0_EE3getEv(%"class.std::unique_ptr"* noundef nonnull align 8 dereferenceable(8) %3) #10
  ret %class.Shape* %6
}

declare i32 @printf(i8* noundef, ...) #4

; Function Attrs: noinline nounwind optnone uwtable
define linkonce_odr dso_local void @_ZNSt10unique_ptrI5ShapeSt14default_deleteIS0_EED2Ev(%"class.std::unique_ptr"* noundef nonnull align 8 dereferenceable(8) %0) unnamed_addr #2 comdat align 2 personality i8* bitcast (i32 (...)* @__gxx_personality_v0 to i8*) {
  %2 = alloca %"class.std::unique_ptr"*, align 8
  %3 = alloca %class.Shape**, align 8
  store %"class.std::unique_ptr"* %0, %"class.std::unique_ptr"** %2, align 8
  %4 = load %"class.std::unique_ptr"*, %"class.std::unique_ptr"** %2, align 8
  %5 = getelementptr inbounds %"class.std::unique_ptr", %"class.std::unique_ptr"* %4, i32 0, i32 0
  %6 = bitcast %"struct.std::__uniq_ptr_data"* %5 to %"class.std::__uniq_ptr_impl"*
  %7 = invoke noundef nonnull align 8 dereferenceable(8) %class.Shape** @_ZNSt15__uniq_ptr_implI5ShapeSt14default_deleteIS0_EE6_M_ptrEv(%"class.std::__uniq_ptr_impl"* noundef nonnull align 8 dereferenceable(8) %6)
          to label %8 unwind label %20

8:                                                ; preds = %1
  store %class.Shape** %7, %class.Shape*** %3, align 8
  %9 = load %class.Shape**, %class.Shape*** %3, align 8
  %10 = load %class.Shape*, %class.Shape** %9, align 8
  %11 = icmp ne %class.Shape* %10, null
  br i1 %11, label %12, label %18

12:                                               ; preds = %8
  %13 = call noundef nonnull align 1 dereferenceable(1) %"struct.std::default_delete.10"* @_ZNSt10unique_ptrI5ShapeSt14default_deleteIS0_EE11get_deleterEv(%"class.std::unique_ptr"* noundef nonnull align 8 dereferenceable(8) %4) #10
  %14 = load %class.Shape**, %class.Shape*** %3, align 8
  %15 = call noundef nonnull align 8 dereferenceable(8) %class.Shape** @_ZSt4moveIRP5ShapeEONSt16remove_referenceIT_E4typeEOS4_(%class.Shape** noundef nonnull align 8 dereferenceable(8) %14) #10
  %16 = load %class.Shape*, %class.Shape** %15, align 8
  invoke void @_ZNKSt14default_deleteI5ShapeEclEPS0_(%"struct.std::default_delete.10"* noundef nonnull align 1 dereferenceable(1) %13, %class.Shape* noundef %16)
          to label %17 unwind label %20

17:                                               ; preds = %12
  br label %18

18:                                               ; preds = %17, %8
  %19 = load %class.Shape**, %class.Shape*** %3, align 8
  store %class.Shape* null, %class.Shape** %19, align 8
  ret void

20:                                               ; preds = %12, %1
  %21 = landingpad { i8*, i32 }
          catch i8* null
  %22 = extractvalue { i8*, i32 } %21, 0
  call void @__clang_call_terminate(i8* %22) #13
  unreachable
}

; Function Attrs: noinline nounwind optnone uwtable
define linkonce_odr dso_local void @_ZN6SquareD2Ev(%class.Square* noundef nonnull align 8 dereferenceable(16) %0) unnamed_addr #2 comdat align 2 {
  %2 = alloca %class.Square*, align 8
  store %class.Square* %0, %class.Square** %2, align 8
  %3 = load %class.Square*, %class.Square** %2, align 8
  %4 = bitcast %class.Square* %3 to %class.Shape*
  call void @_ZN5ShapeD2Ev(%class.Shape* noundef nonnull align 8 dereferenceable(8) %4) #10
  ret void
}

; Function Attrs: noinline nounwind optnone uwtable
define linkonce_odr dso_local void @_ZN9RectangleD2Ev(%class.Rectangle* noundef nonnull align 8 dereferenceable(16) %0) unnamed_addr #2 comdat align 2 {
  %2 = alloca %class.Rectangle*, align 8
  store %class.Rectangle* %0, %class.Rectangle** %2, align 8
  %3 = load %class.Rectangle*, %class.Rectangle** %2, align 8
  %4 = bitcast %class.Rectangle* %3 to %class.Shape*
  call void @_ZN5ShapeD2Ev(%class.Shape* noundef nonnull align 8 dereferenceable(8) %4) #10
  ret void
}

; Function Attrs: noinline nounwind optnone uwtable
define linkonce_odr dso_local void @_ZN5ShapeC2Ev(%class.Shape* noundef nonnull align 8 dereferenceable(8) %0) unnamed_addr #2 comdat align 2 {
  %2 = alloca %class.Shape*, align 8
  store %class.Shape* %0, %class.Shape** %2, align 8
  %3 = load %class.Shape*, %class.Shape** %2, align 8
  %4 = bitcast %class.Shape* %3 to i32 (...)***
  store i32 (...)** bitcast (i8** getelementptr inbounds ({ [6 x i8*] }, { [6 x i8*] }* @_ZTV5Shape, i32 0, inrange i32 0, i32 2) to i32 (...)**), i32 (...)*** %4, align 8
  ret void
}

; Function Attrs: noinline nounwind optnone uwtable
define linkonce_odr dso_local void @_ZN9RectangleD0Ev(%class.Rectangle* noundef nonnull align 8 dereferenceable(16) %0) unnamed_addr #2 comdat align 2 {
  %2 = alloca %class.Rectangle*, align 8
  store %class.Rectangle* %0, %class.Rectangle** %2, align 8
  %3 = load %class.Rectangle*, %class.Rectangle** %2, align 8
  call void @_ZN9RectangleD2Ev(%class.Rectangle* noundef nonnull align 8 dereferenceable(16) %3) #10
  %4 = bitcast %class.Rectangle* %3 to i8*
  call void @_ZdlPv(i8* noundef %4) #12
  ret void
}

; Function Attrs: mustprogress noinline nounwind optnone uwtable
define linkonce_odr dso_local noundef i32 @_ZNK9Rectangle4areaEv(%class.Rectangle* noundef nonnull align 8 dereferenceable(16) %0) unnamed_addr #3 comdat align 2 {
  %2 = alloca %class.Rectangle*, align 8
  store %class.Rectangle* %0, %class.Rectangle** %2, align 8
  %3 = load %class.Rectangle*, %class.Rectangle** %2, align 8
  %4 = getelementptr inbounds %class.Rectangle, %class.Rectangle* %3, i32 0, i32 1
  %5 = load i32, i32* %4, align 8
  %6 = getelementptr inbounds %class.Rectangle, %class.Rectangle* %3, i32 0, i32 2
  %7 = load i32, i32* %6, align 4
  %8 = mul nsw i32 %5, %7
  ret i32 %8
}

; Function Attrs: mustprogress noinline nounwind optnone uwtable
define linkonce_odr dso_local noundef i32 @_ZNK9Rectangle9perimeterEv(%class.Rectangle* noundef nonnull align 8 dereferenceable(16) %0) unnamed_addr #3 comdat align 2 {
  %2 = alloca %class.Rectangle*, align 8
  store %class.Rectangle* %0, %class.Rectangle** %2, align 8
  %3 = load %class.Rectangle*, %class.Rectangle** %2, align 8
  %4 = getelementptr inbounds %class.Rectangle, %class.Rectangle* %3, i32 0, i32 1
  %5 = load i32, i32* %4, align 8
  %6 = getelementptr inbounds %class.Rectangle, %class.Rectangle* %3, i32 0, i32 2
  %7 = load i32, i32* %6, align 4
  %8 = add nsw i32 %5, %7
  %9 = mul nsw i32 2, %8
  ret i32 %9
}

; Function Attrs: noinline nounwind optnone uwtable
define linkonce_odr dso_local void @_ZN5ShapeD2Ev(%class.Shape* noundef nonnull align 8 dereferenceable(8) %0) unnamed_addr #2 comdat align 2 {
  %2 = alloca %class.Shape*, align 8
  store %class.Shape* %0, %class.Shape** %2, align 8
  %3 = load %class.Shape*, %class.Shape** %2, align 8
  ret void
}

; Function Attrs: noinline nounwind optnone uwtable
define linkonce_odr dso_local void @_ZN5ShapeD0Ev(%class.Shape* noundef nonnull align 8 dereferenceable(8) %0) unnamed_addr #2 comdat align 2 {
  %2 = alloca %class.Shape*, align 8
  store %class.Shape* %0, %class.Shape** %2, align 8
  %3 = load %class.Shape*, %class.Shape** %2, align 8
  call void @llvm.trap() #13
  unreachable
}

declare void @__cxa_pure_virtual() unnamed_addr

; Function Attrs: cold noreturn nounwind
declare void @llvm.trap() #5

; Function Attrs: nobuiltin nounwind
declare void @_ZdlPv(i8* noundef) #6

; Function Attrs: noinline nounwind optnone uwtable
define linkonce_odr dso_local void @_ZN6SquareD0Ev(%class.Square* noundef nonnull align 8 dereferenceable(16) %0) unnamed_addr #2 comdat align 2 {
  %2 = alloca %class.Square*, align 8
  store %class.Square* %0, %class.Square** %2, align 8
  %3 = load %class.Square*, %class.Square** %2, align 8
  call void @_ZN6SquareD2Ev(%class.Square* noundef nonnull align 8 dereferenceable(16) %3) #10
  %4 = bitcast %class.Square* %3 to i8*
  call void @_ZdlPv(i8* noundef %4) #12
  ret void
}

; Function Attrs: mustprogress noinline nounwind optnone uwtable
define linkonce_odr dso_local noundef i32 @_ZNK6Square4areaEv(%class.Square* noundef nonnull align 8 dereferenceable(16) %0) unnamed_addr #3 comdat align 2 {
  %2 = alloca %class.Square*, align 8
  store %class.Square* %0, %class.Square** %2, align 8
  %3 = load %class.Square*, %class.Square** %2, align 8
  %4 = getelementptr inbounds %class.Square, %class.Square* %3, i32 0, i32 1
  %5 = load i32, i32* %4, align 8
  %6 = getelementptr inbounds %class.Square, %class.Square* %3, i32 0, i32 1
  %7 = load i32, i32* %6, align 8
  %8 = mul nsw i32 %5, %7
  ret i32 %8
}

; Function Attrs: mustprogress noinline nounwind optnone uwtable
define linkonce_odr dso_local noundef i32 @_ZNK6Square9perimeterEv(%class.Square* noundef nonnull align 8 dereferenceable(16) %0) unnamed_addr #3 comdat align 2 {
  %2 = alloca %class.Square*, align 8
  store %class.Square* %0, %class.Square** %2, align 8
  %3 = load %class.Square*, %class.Square** %2, align 8
  %4 = getelementptr inbounds %class.Square, %class.Square* %3, i32 0, i32 1
  %5 = load i32, i32* %4, align 8
  %6 = mul nsw i32 %5, 4
  ret i32 %6
}

; Function Attrs: nobuiltin allocsize(0)
declare noundef nonnull i8* @_Znwm(i64 noundef) #7

; Function Attrs: mustprogress noinline nounwind optnone uwtable
define linkonce_odr dso_local noundef nonnull align 4 dereferenceable(4) i32* @_ZSt7forwardIiEOT_RNSt16remove_referenceIS0_E4typeE(i32* noundef nonnull align 4 dereferenceable(4) %0) #3 comdat {
  %2 = alloca i32*, align 8
  store i32* %0, i32** %2, align 8
  %3 = load i32*, i32** %2, align 8
  ret i32* %3
}

; Function Attrs: noinline nounwind optnone uwtable
define linkonce_odr dso_local void @_ZNSt10unique_ptrI9RectangleSt14default_deleteIS0_EEC2IS2_vEEPS0_(%"class.std::unique_ptr.2"* noundef nonnull align 8 dereferenceable(8) %0, %class.Rectangle* noundef %1) unnamed_addr #2 comdat align 2 personality i8* bitcast (i32 (...)* @__gxx_personality_v0 to i8*) {
  %3 = alloca %"class.std::unique_ptr.2"*, align 8
  %4 = alloca %class.Rectangle*, align 8
  store %"class.std::unique_ptr.2"* %0, %"class.std::unique_ptr.2"** %3, align 8
  store %class.Rectangle* %1, %class.Rectangle** %4, align 8
  %5 = load %"class.std::unique_ptr.2"*, %"class.std::unique_ptr.2"** %3, align 8
  %6 = getelementptr inbounds %"class.std::unique_ptr.2", %"class.std::unique_ptr.2"* %5, i32 0, i32 0
  %7 = load %class.Rectangle*, %class.Rectangle** %4, align 8
  invoke void @_ZNSt15__uniq_ptr_dataI9RectangleSt14default_deleteIS0_ELb1ELb1EECI2St15__uniq_ptr_implIS0_S2_EEPS0_(%"struct.std::__uniq_ptr_data.3"* noundef nonnull align 8 dereferenceable(8) %6, %class.Rectangle* noundef %7)
          to label %8 unwind label %9

8:                                                ; preds = %2
  ret void

9:                                                ; preds = %2
  %10 = landingpad { i8*, i32 }
          catch i8* null
  %11 = extractvalue { i8*, i32 } %10, 0
  call void @__clang_call_terminate(i8* %11) #13
  unreachable
}

; Function Attrs: noinline optnone uwtable
define linkonce_odr dso_local void @_ZNSt15__uniq_ptr_dataI9RectangleSt14default_deleteIS0_ELb1ELb1EECI2St15__uniq_ptr_implIS0_S2_EEPS0_(%"struct.std::__uniq_ptr_data.3"* noundef nonnull align 8 dereferenceable(8) %0, %class.Rectangle* noundef %1) unnamed_addr #8 comdat align 2 {
  %3 = alloca %"struct.std::__uniq_ptr_data.3"*, align 8
  %4 = alloca %class.Rectangle*, align 8
  store %"struct.std::__uniq_ptr_data.3"* %0, %"struct.std::__uniq_ptr_data.3"** %3, align 8
  store %class.Rectangle* %1, %class.Rectangle** %4, align 8
  %5 = load %"struct.std::__uniq_ptr_data.3"*, %"struct.std::__uniq_ptr_data.3"** %3, align 8
  %6 = bitcast %"struct.std::__uniq_ptr_data.3"* %5 to %"class.std::__uniq_ptr_impl.4"*
  %7 = load %class.Rectangle*, %class.Rectangle** %4, align 8
  call void @_ZNSt15__uniq_ptr_implI9RectangleSt14default_deleteIS0_EEC2EPS0_(%"class.std::__uniq_ptr_impl.4"* noundef nonnull align 8 dereferenceable(8) %6, %class.Rectangle* noundef %7)
  ret void
}

; Function Attrs: noinline noreturn nounwind
define linkonce_odr hidden void @__clang_call_terminate(i8* %0) #9 comdat {
  %2 = call i8* @__cxa_begin_catch(i8* %0) #10
  call void @_ZSt9terminatev() #13
  unreachable
}

declare i8* @__cxa_begin_catch(i8*)

declare void @_ZSt9terminatev()

; Function Attrs: noinline optnone uwtable
define linkonce_odr dso_local void @_ZNSt15__uniq_ptr_implI9RectangleSt14default_deleteIS0_EEC2EPS0_(%"class.std::__uniq_ptr_impl.4"* noundef nonnull align 8 dereferenceable(8) %0, %class.Rectangle* noundef %1) unnamed_addr #8 comdat align 2 {
  %3 = alloca %"class.std::__uniq_ptr_impl.4"*, align 8
  %4 = alloca %class.Rectangle*, align 8
  store %"class.std::__uniq_ptr_impl.4"* %0, %"class.std::__uniq_ptr_impl.4"** %3, align 8
  store %class.Rectangle* %1, %class.Rectangle** %4, align 8
  %5 = load %"class.std::__uniq_ptr_impl.4"*, %"class.std::__uniq_ptr_impl.4"** %3, align 8
  %6 = getelementptr inbounds %"class.std::__uniq_ptr_impl.4", %"class.std::__uniq_ptr_impl.4"* %5, i32 0, i32 0
  call void @_ZNSt5tupleIJP9RectangleSt14default_deleteIS0_EEEC2ILb1ELb1EEEv(%"class.std::tuple.5"* noundef nonnull align 8 dereferenceable(8) %6) #10
  %7 = load %class.Rectangle*, %class.Rectangle** %4, align 8
  %8 = call noundef nonnull align 8 dereferenceable(8) %class.Rectangle** @_ZNSt15__uniq_ptr_implI9RectangleSt14default_deleteIS0_EE6_M_ptrEv(%"class.std::__uniq_ptr_impl.4"* noundef nonnull align 8 dereferenceable(8) %5)
  store %class.Rectangle* %7, %class.Rectangle** %8, align 8
  ret void
}

; Function Attrs: noinline nounwind optnone uwtable
define linkonce_odr dso_local void @_ZNSt5tupleIJP9RectangleSt14default_deleteIS0_EEEC2ILb1ELb1EEEv(%"class.std::tuple.5"* noundef nonnull align 8 dereferenceable(8) %0) unnamed_addr #2 comdat align 2 personality i8* bitcast (i32 (...)* @__gxx_personality_v0 to i8*) {
  %2 = alloca %"class.std::tuple.5"*, align 8
  store %"class.std::tuple.5"* %0, %"class.std::tuple.5"** %2, align 8
  %3 = load %"class.std::tuple.5"*, %"class.std::tuple.5"** %2, align 8
  %4 = bitcast %"class.std::tuple.5"* %3 to %"struct.std::_Tuple_impl.6"*
  invoke void @_ZNSt11_Tuple_implILm0EJP9RectangleSt14default_deleteIS0_EEEC2Ev(%"struct.std::_Tuple_impl.6"* noundef nonnull align 8 dereferenceable(8) %4)
          to label %5 unwind label %6

5:                                                ; preds = %1
  ret void

6:                                                ; preds = %1
  %7 = landingpad { i8*, i32 }
          catch i8* null
  %8 = extractvalue { i8*, i32 } %7, 0
  call void @__clang_call_terminate(i8* %8) #13
  unreachable
}

; Function Attrs: mustprogress noinline nounwind optnone uwtable
define linkonce_odr dso_local noundef nonnull align 8 dereferenceable(8) %class.Rectangle** @_ZNSt15__uniq_ptr_implI9RectangleSt14default_deleteIS0_EE6_M_ptrEv(%"class.std::__uniq_ptr_impl.4"* noundef nonnull align 8 dereferenceable(8) %0) #3 comdat align 2 {
  %2 = alloca %"class.std::__uniq_ptr_impl.4"*, align 8
  store %"class.std::__uniq_ptr_impl.4"* %0, %"class.std::__uniq_ptr_impl.4"** %2, align 8
  %3 = load %"class.std::__uniq_ptr_impl.4"*, %"class.std::__uniq_ptr_impl.4"** %2, align 8
  %4 = getelementptr inbounds %"class.std::__uniq_ptr_impl.4", %"class.std::__uniq_ptr_impl.4"* %3, i32 0, i32 0
  %5 = call noundef nonnull align 8 dereferenceable(8) %class.Rectangle** @_ZSt3getILm0EJP9RectangleSt14default_deleteIS0_EEERNSt13tuple_elementIXT_ESt5tupleIJDpT0_EEE4typeERS8_(%"class.std::tuple.5"* noundef nonnull align 8 dereferenceable(8) %4) #10
  ret %class.Rectangle** %5
}

; Function Attrs: noinline optnone uwtable
define linkonce_odr dso_local void @_ZNSt11_Tuple_implILm0EJP9RectangleSt14default_deleteIS0_EEEC2Ev(%"struct.std::_Tuple_impl.6"* noundef nonnull align 8 dereferenceable(8) %0) unnamed_addr #8 comdat align 2 {
  %2 = alloca %"struct.std::_Tuple_impl.6"*, align 8
  store %"struct.std::_Tuple_impl.6"* %0, %"struct.std::_Tuple_impl.6"** %2, align 8
  %3 = load %"struct.std::_Tuple_impl.6"*, %"struct.std::_Tuple_impl.6"** %2, align 8
  %4 = bitcast %"struct.std::_Tuple_impl.6"* %3 to %"struct.std::_Tuple_impl.7"*
  call void @_ZNSt11_Tuple_implILm1EJSt14default_deleteI9RectangleEEEC2Ev(%"struct.std::_Tuple_impl.7"* noundef nonnull align 1 dereferenceable(1) %4)
  %5 = bitcast %"struct.std::_Tuple_impl.6"* %3 to %"struct.std::_Head_base.9"*
  call void @_ZNSt10_Head_baseILm0EP9RectangleLb0EEC2Ev(%"struct.std::_Head_base.9"* noundef nonnull align 8 dereferenceable(8) %5)
  ret void
}

; Function Attrs: noinline optnone uwtable
define linkonce_odr dso_local void @_ZNSt11_Tuple_implILm1EJSt14default_deleteI9RectangleEEEC2Ev(%"struct.std::_Tuple_impl.7"* noundef nonnull align 1 dereferenceable(1) %0) unnamed_addr #8 comdat align 2 {
  %2 = alloca %"struct.std::_Tuple_impl.7"*, align 8
  store %"struct.std::_Tuple_impl.7"* %0, %"struct.std::_Tuple_impl.7"** %2, align 8
  %3 = load %"struct.std::_Tuple_impl.7"*, %"struct.std::_Tuple_impl.7"** %2, align 8
  %4 = bitcast %"struct.std::_Tuple_impl.7"* %3 to %"struct.std::_Head_base.8"*
  call void @_ZNSt10_Head_baseILm1ESt14default_deleteI9RectangleELb1EEC2Ev(%"struct.std::_Head_base.8"* noundef nonnull align 1 dereferenceable(1) %4)
  ret void
}

; Function Attrs: noinline nounwind optnone uwtable
define linkonce_odr dso_local void @_ZNSt10_Head_baseILm0EP9RectangleLb0EEC2Ev(%"struct.std::_Head_base.9"* noundef nonnull align 8 dereferenceable(8) %0) unnamed_addr #2 comdat align 2 {
  %2 = alloca %"struct.std::_Head_base.9"*, align 8
  store %"struct.std::_Head_base.9"* %0, %"struct.std::_Head_base.9"** %2, align 8
  %3 = load %"struct.std::_Head_base.9"*, %"struct.std::_Head_base.9"** %2, align 8
  %4 = getelementptr inbounds %"struct.std::_Head_base.9", %"struct.std::_Head_base.9"* %3, i32 0, i32 0
  store %class.Rectangle* null, %class.Rectangle** %4, align 8
  ret void
}

; Function Attrs: noinline nounwind optnone uwtable
define linkonce_odr dso_local void @_ZNSt10_Head_baseILm1ESt14default_deleteI9RectangleELb1EEC2Ev(%"struct.std::_Head_base.8"* noundef nonnull align 1 dereferenceable(1) %0) unnamed_addr #2 comdat align 2 {
  %2 = alloca %"struct.std::_Head_base.8"*, align 8
  store %"struct.std::_Head_base.8"* %0, %"struct.std::_Head_base.8"** %2, align 8
  %3 = load %"struct.std::_Head_base.8"*, %"struct.std::_Head_base.8"** %2, align 8
  %4 = bitcast %"struct.std::_Head_base.8"* %3 to %"struct.std::default_delete"*
  ret void
}

; Function Attrs: mustprogress noinline nounwind optnone uwtable
define linkonce_odr dso_local noundef nonnull align 8 dereferenceable(8) %class.Rectangle** @_ZSt3getILm0EJP9RectangleSt14default_deleteIS0_EEERNSt13tuple_elementIXT_ESt5tupleIJDpT0_EEE4typeERS8_(%"class.std::tuple.5"* noundef nonnull align 8 dereferenceable(8) %0) #3 comdat {
  %2 = alloca %"class.std::tuple.5"*, align 8
  store %"class.std::tuple.5"* %0, %"class.std::tuple.5"** %2, align 8
  %3 = load %"class.std::tuple.5"*, %"class.std::tuple.5"** %2, align 8
  %4 = bitcast %"class.std::tuple.5"* %3 to %"struct.std::_Tuple_impl.6"*
  %5 = call noundef nonnull align 8 dereferenceable(8) %class.Rectangle** @_ZSt12__get_helperILm0EP9RectangleJSt14default_deleteIS0_EEERT0_RSt11_Tuple_implIXT_EJS4_DpT1_EE(%"struct.std::_Tuple_impl.6"* noundef nonnull align 8 dereferenceable(8) %4) #10
  ret %class.Rectangle** %5
}

; Function Attrs: mustprogress noinline nounwind optnone uwtable
define linkonce_odr dso_local noundef nonnull align 8 dereferenceable(8) %class.Rectangle** @_ZSt12__get_helperILm0EP9RectangleJSt14default_deleteIS0_EEERT0_RSt11_Tuple_implIXT_EJS4_DpT1_EE(%"struct.std::_Tuple_impl.6"* noundef nonnull align 8 dereferenceable(8) %0) #3 comdat {
  %2 = alloca %"struct.std::_Tuple_impl.6"*, align 8
  store %"struct.std::_Tuple_impl.6"* %0, %"struct.std::_Tuple_impl.6"** %2, align 8
  %3 = load %"struct.std::_Tuple_impl.6"*, %"struct.std::_Tuple_impl.6"** %2, align 8
  %4 = call noundef nonnull align 8 dereferenceable(8) %class.Rectangle** @_ZNSt11_Tuple_implILm0EJP9RectangleSt14default_deleteIS0_EEE7_M_headERS4_(%"struct.std::_Tuple_impl.6"* noundef nonnull align 8 dereferenceable(8) %3) #10
  ret %class.Rectangle** %4
}

; Function Attrs: mustprogress noinline nounwind optnone uwtable
define linkonce_odr dso_local noundef nonnull align 8 dereferenceable(8) %class.Rectangle** @_ZNSt11_Tuple_implILm0EJP9RectangleSt14default_deleteIS0_EEE7_M_headERS4_(%"struct.std::_Tuple_impl.6"* noundef nonnull align 8 dereferenceable(8) %0) #3 comdat align 2 {
  %2 = alloca %"struct.std::_Tuple_impl.6"*, align 8
  store %"struct.std::_Tuple_impl.6"* %0, %"struct.std::_Tuple_impl.6"** %2, align 8
  %3 = load %"struct.std::_Tuple_impl.6"*, %"struct.std::_Tuple_impl.6"** %2, align 8
  %4 = bitcast %"struct.std::_Tuple_impl.6"* %3 to %"struct.std::_Head_base.9"*
  %5 = call noundef nonnull align 8 dereferenceable(8) %class.Rectangle** @_ZNSt10_Head_baseILm0EP9RectangleLb0EE7_M_headERS2_(%"struct.std::_Head_base.9"* noundef nonnull align 8 dereferenceable(8) %4) #10
  ret %class.Rectangle** %5
}

; Function Attrs: mustprogress noinline nounwind optnone uwtable
define linkonce_odr dso_local noundef nonnull align 8 dereferenceable(8) %class.Rectangle** @_ZNSt10_Head_baseILm0EP9RectangleLb0EE7_M_headERS2_(%"struct.std::_Head_base.9"* noundef nonnull align 8 dereferenceable(8) %0) #3 comdat align 2 {
  %2 = alloca %"struct.std::_Head_base.9"*, align 8
  store %"struct.std::_Head_base.9"* %0, %"struct.std::_Head_base.9"** %2, align 8
  %3 = load %"struct.std::_Head_base.9"*, %"struct.std::_Head_base.9"** %2, align 8
  %4 = getelementptr inbounds %"struct.std::_Head_base.9", %"struct.std::_Head_base.9"* %3, i32 0, i32 0
  ret %class.Rectangle** %4
}

; Function Attrs: mustprogress noinline nounwind optnone uwtable
define linkonce_odr dso_local noundef nonnull align 1 dereferenceable(1) %"struct.std::default_delete"* @_ZNSt10unique_ptrI9RectangleSt14default_deleteIS0_EE11get_deleterEv(%"class.std::unique_ptr.2"* noundef nonnull align 8 dereferenceable(8) %0) #3 comdat align 2 personality i8* bitcast (i32 (...)* @__gxx_personality_v0 to i8*) {
  %2 = alloca %"class.std::unique_ptr.2"*, align 8
  store %"class.std::unique_ptr.2"* %0, %"class.std::unique_ptr.2"** %2, align 8
  %3 = load %"class.std::unique_ptr.2"*, %"class.std::unique_ptr.2"** %2, align 8
  %4 = getelementptr inbounds %"class.std::unique_ptr.2", %"class.std::unique_ptr.2"* %3, i32 0, i32 0
  %5 = bitcast %"struct.std::__uniq_ptr_data.3"* %4 to %"class.std::__uniq_ptr_impl.4"*
  %6 = invoke noundef nonnull align 1 dereferenceable(1) %"struct.std::default_delete"* @_ZNSt15__uniq_ptr_implI9RectangleSt14default_deleteIS0_EE10_M_deleterEv(%"class.std::__uniq_ptr_impl.4"* noundef nonnull align 8 dereferenceable(8) %5)
          to label %7 unwind label %8

7:                                                ; preds = %1
  ret %"struct.std::default_delete"* %6

8:                                                ; preds = %1
  %9 = landingpad { i8*, i32 }
          catch i8* null
  %10 = extractvalue { i8*, i32 } %9, 0
  call void @__clang_call_terminate(i8* %10) #13
  unreachable
}

; Function Attrs: mustprogress noinline nounwind optnone uwtable
define linkonce_odr dso_local void @_ZNKSt14default_deleteI9RectangleEclEPS0_(%"struct.std::default_delete"* noundef nonnull align 1 dereferenceable(1) %0, %class.Rectangle* noundef %1) #3 comdat align 2 {
  %3 = alloca %"struct.std::default_delete"*, align 8
  %4 = alloca %class.Rectangle*, align 8
  store %"struct.std::default_delete"* %0, %"struct.std::default_delete"** %3, align 8
  store %class.Rectangle* %1, %class.Rectangle** %4, align 8
  %5 = load %"struct.std::default_delete"*, %"struct.std::default_delete"** %3, align 8
  %6 = load %class.Rectangle*, %class.Rectangle** %4, align 8
  %7 = icmp eq %class.Rectangle* %6, null
  br i1 %7, label %10, label %8

8:                                                ; preds = %2
  call void @_ZN9RectangleD2Ev(%class.Rectangle* noundef nonnull align 8 dereferenceable(16) %6) #10
  %9 = bitcast %class.Rectangle* %6 to i8*
  call void @_ZdlPv(i8* noundef %9) #12
  br label %10

10:                                               ; preds = %8, %2
  ret void
}

; Function Attrs: mustprogress noinline nounwind optnone uwtable
define linkonce_odr dso_local noundef nonnull align 8 dereferenceable(8) %class.Rectangle** @_ZSt4moveIRP9RectangleEONSt16remove_referenceIT_E4typeEOS4_(%class.Rectangle** noundef nonnull align 8 dereferenceable(8) %0) #3 comdat {
  %2 = alloca %class.Rectangle**, align 8
  store %class.Rectangle** %0, %class.Rectangle*** %2, align 8
  %3 = load %class.Rectangle**, %class.Rectangle*** %2, align 8
  ret %class.Rectangle** %3
}

; Function Attrs: mustprogress noinline nounwind optnone uwtable
define linkonce_odr dso_local noundef nonnull align 1 dereferenceable(1) %"struct.std::default_delete"* @_ZNSt15__uniq_ptr_implI9RectangleSt14default_deleteIS0_EE10_M_deleterEv(%"class.std::__uniq_ptr_impl.4"* noundef nonnull align 8 dereferenceable(8) %0) #3 comdat align 2 {
  %2 = alloca %"class.std::__uniq_ptr_impl.4"*, align 8
  store %"class.std::__uniq_ptr_impl.4"* %0, %"class.std::__uniq_ptr_impl.4"** %2, align 8
  %3 = load %"class.std::__uniq_ptr_impl.4"*, %"class.std::__uniq_ptr_impl.4"** %2, align 8
  %4 = getelementptr inbounds %"class.std::__uniq_ptr_impl.4", %"class.std::__uniq_ptr_impl.4"* %3, i32 0, i32 0
  %5 = call noundef nonnull align 1 dereferenceable(1) %"struct.std::default_delete"* @_ZSt3getILm1EJP9RectangleSt14default_deleteIS0_EEERNSt13tuple_elementIXT_ESt5tupleIJDpT0_EEE4typeERS8_(%"class.std::tuple.5"* noundef nonnull align 8 dereferenceable(8) %4) #10
  ret %"struct.std::default_delete"* %5
}

; Function Attrs: mustprogress noinline nounwind optnone uwtable
define linkonce_odr dso_local noundef nonnull align 1 dereferenceable(1) %"struct.std::default_delete"* @_ZSt3getILm1EJP9RectangleSt14default_deleteIS0_EEERNSt13tuple_elementIXT_ESt5tupleIJDpT0_EEE4typeERS8_(%"class.std::tuple.5"* noundef nonnull align 8 dereferenceable(8) %0) #3 comdat {
  %2 = alloca %"class.std::tuple.5"*, align 8
  store %"class.std::tuple.5"* %0, %"class.std::tuple.5"** %2, align 8
  %3 = load %"class.std::tuple.5"*, %"class.std::tuple.5"** %2, align 8
  %4 = bitcast %"class.std::tuple.5"* %3 to %"struct.std::_Tuple_impl.7"*
  %5 = call noundef nonnull align 1 dereferenceable(1) %"struct.std::default_delete"* @_ZSt12__get_helperILm1ESt14default_deleteI9RectangleEJEERT0_RSt11_Tuple_implIXT_EJS3_DpT1_EE(%"struct.std::_Tuple_impl.7"* noundef nonnull align 1 dereferenceable(1) %4) #10
  ret %"struct.std::default_delete"* %5
}

; Function Attrs: mustprogress noinline nounwind optnone uwtable
define linkonce_odr dso_local noundef nonnull align 1 dereferenceable(1) %"struct.std::default_delete"* @_ZSt12__get_helperILm1ESt14default_deleteI9RectangleEJEERT0_RSt11_Tuple_implIXT_EJS3_DpT1_EE(%"struct.std::_Tuple_impl.7"* noundef nonnull align 1 dereferenceable(1) %0) #3 comdat {
  %2 = alloca %"struct.std::_Tuple_impl.7"*, align 8
  store %"struct.std::_Tuple_impl.7"* %0, %"struct.std::_Tuple_impl.7"** %2, align 8
  %3 = load %"struct.std::_Tuple_impl.7"*, %"struct.std::_Tuple_impl.7"** %2, align 8
  %4 = call noundef nonnull align 1 dereferenceable(1) %"struct.std::default_delete"* @_ZNSt11_Tuple_implILm1EJSt14default_deleteI9RectangleEEE7_M_headERS3_(%"struct.std::_Tuple_impl.7"* noundef nonnull align 1 dereferenceable(1) %3) #10
  ret %"struct.std::default_delete"* %4
}

; Function Attrs: mustprogress noinline nounwind optnone uwtable
define linkonce_odr dso_local noundef nonnull align 1 dereferenceable(1) %"struct.std::default_delete"* @_ZNSt11_Tuple_implILm1EJSt14default_deleteI9RectangleEEE7_M_headERS3_(%"struct.std::_Tuple_impl.7"* noundef nonnull align 1 dereferenceable(1) %0) #3 comdat align 2 {
  %2 = alloca %"struct.std::_Tuple_impl.7"*, align 8
  store %"struct.std::_Tuple_impl.7"* %0, %"struct.std::_Tuple_impl.7"** %2, align 8
  %3 = load %"struct.std::_Tuple_impl.7"*, %"struct.std::_Tuple_impl.7"** %2, align 8
  %4 = bitcast %"struct.std::_Tuple_impl.7"* %3 to %"struct.std::_Head_base.8"*
  %5 = call noundef nonnull align 1 dereferenceable(1) %"struct.std::default_delete"* @_ZNSt10_Head_baseILm1ESt14default_deleteI9RectangleELb1EE7_M_headERS3_(%"struct.std::_Head_base.8"* noundef nonnull align 1 dereferenceable(1) %4) #10
  ret %"struct.std::default_delete"* %5
}

; Function Attrs: mustprogress noinline nounwind optnone uwtable
define linkonce_odr dso_local noundef nonnull align 1 dereferenceable(1) %"struct.std::default_delete"* @_ZNSt10_Head_baseILm1ESt14default_deleteI9RectangleELb1EE7_M_headERS3_(%"struct.std::_Head_base.8"* noundef nonnull align 1 dereferenceable(1) %0) #3 comdat align 2 {
  %2 = alloca %"struct.std::_Head_base.8"*, align 8
  store %"struct.std::_Head_base.8"* %0, %"struct.std::_Head_base.8"** %2, align 8
  %3 = load %"struct.std::_Head_base.8"*, %"struct.std::_Head_base.8"** %2, align 8
  %4 = bitcast %"struct.std::_Head_base.8"* %3 to %"struct.std::default_delete"*
  ret %"struct.std::default_delete"* %4
}

; Function Attrs: mustprogress noinline nounwind optnone uwtable
define linkonce_odr dso_local noundef %class.Rectangle* @_ZNSt10unique_ptrI9RectangleSt14default_deleteIS0_EE7releaseEv(%"class.std::unique_ptr.2"* noundef nonnull align 8 dereferenceable(8) %0) #3 comdat align 2 {
  %2 = alloca %"class.std::unique_ptr.2"*, align 8
  store %"class.std::unique_ptr.2"* %0, %"class.std::unique_ptr.2"** %2, align 8
  %3 = load %"class.std::unique_ptr.2"*, %"class.std::unique_ptr.2"** %2, align 8
  %4 = getelementptr inbounds %"class.std::unique_ptr.2", %"class.std::unique_ptr.2"* %3, i32 0, i32 0
  %5 = bitcast %"struct.std::__uniq_ptr_data.3"* %4 to %"class.std::__uniq_ptr_impl.4"*
  %6 = call noundef %class.Rectangle* @_ZNSt15__uniq_ptr_implI9RectangleSt14default_deleteIS0_EE7releaseEv(%"class.std::__uniq_ptr_impl.4"* noundef nonnull align 8 dereferenceable(8) %5) #10
  ret %class.Rectangle* %6
}

; Function Attrs: mustprogress noinline nounwind optnone uwtable
define linkonce_odr dso_local noundef nonnull align 1 dereferenceable(1) %"struct.std::default_delete"* @_ZSt7forwardISt14default_deleteI9RectangleEEOT_RNSt16remove_referenceIS3_E4typeE(%"struct.std::default_delete"* noundef nonnull align 1 dereferenceable(1) %0) #3 comdat {
  %2 = alloca %"struct.std::default_delete"*, align 8
  store %"struct.std::default_delete"* %0, %"struct.std::default_delete"** %2, align 8
  %3 = load %"struct.std::default_delete"*, %"struct.std::default_delete"** %2, align 8
  ret %"struct.std::default_delete"* %3
}

; Function Attrs: noinline optnone uwtable
define linkonce_odr dso_local void @_ZNSt15__uniq_ptr_dataI5ShapeSt14default_deleteIS0_ELb1ELb1EECI2St15__uniq_ptr_implIS0_S2_EIS1_I9RectangleEEEPS0_OT_(%"struct.std::__uniq_ptr_data"* noundef nonnull align 8 dereferenceable(8) %0, %class.Shape* noundef %1, %"struct.std::default_delete"* noundef nonnull align 1 dereferenceable(1) %2) unnamed_addr #8 comdat align 2 {
  %4 = alloca %"struct.std::__uniq_ptr_data"*, align 8
  %5 = alloca %class.Shape*, align 8
  %6 = alloca %"struct.std::default_delete"*, align 8
  store %"struct.std::__uniq_ptr_data"* %0, %"struct.std::__uniq_ptr_data"** %4, align 8
  store %class.Shape* %1, %class.Shape** %5, align 8
  store %"struct.std::default_delete"* %2, %"struct.std::default_delete"** %6, align 8
  %7 = load %"struct.std::__uniq_ptr_data"*, %"struct.std::__uniq_ptr_data"** %4, align 8
  %8 = bitcast %"struct.std::__uniq_ptr_data"* %7 to %"class.std::__uniq_ptr_impl"*
  %9 = load %class.Shape*, %class.Shape** %5, align 8
  %10 = load %"struct.std::default_delete"*, %"struct.std::default_delete"** %6, align 8
  call void @_ZNSt15__uniq_ptr_implI5ShapeSt14default_deleteIS0_EEC2IS1_I9RectangleEEEPS0_OT_(%"class.std::__uniq_ptr_impl"* noundef nonnull align 8 dereferenceable(8) %8, %class.Shape* noundef %9, %"struct.std::default_delete"* noundef nonnull align 1 dereferenceable(1) %10)
  ret void
}

; Function Attrs: mustprogress noinline nounwind optnone uwtable
define linkonce_odr dso_local noundef %class.Rectangle* @_ZNSt15__uniq_ptr_implI9RectangleSt14default_deleteIS0_EE7releaseEv(%"class.std::__uniq_ptr_impl.4"* noundef nonnull align 8 dereferenceable(8) %0) #3 comdat align 2 {
  %2 = alloca %"class.std::__uniq_ptr_impl.4"*, align 8
  %3 = alloca %class.Rectangle*, align 8
  store %"class.std::__uniq_ptr_impl.4"* %0, %"class.std::__uniq_ptr_impl.4"** %2, align 8
  %4 = load %"class.std::__uniq_ptr_impl.4"*, %"class.std::__uniq_ptr_impl.4"** %2, align 8
  %5 = call noundef nonnull align 8 dereferenceable(8) %class.Rectangle** @_ZNSt15__uniq_ptr_implI9RectangleSt14default_deleteIS0_EE6_M_ptrEv(%"class.std::__uniq_ptr_impl.4"* noundef nonnull align 8 dereferenceable(8) %4)
  %6 = load %class.Rectangle*, %class.Rectangle** %5, align 8
  store %class.Rectangle* %6, %class.Rectangle** %3, align 8
  %7 = call noundef nonnull align 8 dereferenceable(8) %class.Rectangle** @_ZNSt15__uniq_ptr_implI9RectangleSt14default_deleteIS0_EE6_M_ptrEv(%"class.std::__uniq_ptr_impl.4"* noundef nonnull align 8 dereferenceable(8) %4)
  store %class.Rectangle* null, %class.Rectangle** %7, align 8
  %8 = load %class.Rectangle*, %class.Rectangle** %3, align 8
  ret %class.Rectangle* %8
}

; Function Attrs: noinline nounwind optnone uwtable
define linkonce_odr dso_local void @_ZNSt15__uniq_ptr_implI5ShapeSt14default_deleteIS0_EEC2IS1_I9RectangleEEEPS0_OT_(%"class.std::__uniq_ptr_impl"* noundef nonnull align 8 dereferenceable(8) %0, %class.Shape* noundef %1, %"struct.std::default_delete"* noundef nonnull align 1 dereferenceable(1) %2) unnamed_addr #2 comdat align 2 {
  %4 = alloca %"class.std::__uniq_ptr_impl"*, align 8
  %5 = alloca %class.Shape*, align 8
  %6 = alloca %"struct.std::default_delete"*, align 8
  store %"class.std::__uniq_ptr_impl"* %0, %"class.std::__uniq_ptr_impl"** %4, align 8
  store %class.Shape* %1, %class.Shape** %5, align 8
  store %"struct.std::default_delete"* %2, %"struct.std::default_delete"** %6, align 8
  %7 = load %"class.std::__uniq_ptr_impl"*, %"class.std::__uniq_ptr_impl"** %4, align 8
  %8 = getelementptr inbounds %"class.std::__uniq_ptr_impl", %"class.std::__uniq_ptr_impl"* %7, i32 0, i32 0
  %9 = load %"struct.std::default_delete"*, %"struct.std::default_delete"** %6, align 8
  %10 = call noundef nonnull align 1 dereferenceable(1) %"struct.std::default_delete"* @_ZSt7forwardISt14default_deleteI9RectangleEEOT_RNSt16remove_referenceIS3_E4typeE(%"struct.std::default_delete"* noundef nonnull align 1 dereferenceable(1) %9) #10
  call void @_ZNSt5tupleIJP5ShapeSt14default_deleteIS0_EEEC2IRS1_S2_I9RectangleELb1EEEOT_OT0_(%"class.std::tuple"* noundef nonnull align 8 dereferenceable(8) %8, %class.Shape** noundef nonnull align 8 dereferenceable(8) %5, %"struct.std::default_delete"* noundef nonnull align 1 dereferenceable(1) %10) #10
  ret void
}

; Function Attrs: noinline nounwind optnone uwtable
define linkonce_odr dso_local void @_ZNSt5tupleIJP5ShapeSt14default_deleteIS0_EEEC2IRS1_S2_I9RectangleELb1EEEOT_OT0_(%"class.std::tuple"* noundef nonnull align 8 dereferenceable(8) %0, %class.Shape** noundef nonnull align 8 dereferenceable(8) %1, %"struct.std::default_delete"* noundef nonnull align 1 dereferenceable(1) %2) unnamed_addr #2 comdat align 2 personality i8* bitcast (i32 (...)* @__gxx_personality_v0 to i8*) {
  %4 = alloca %"class.std::tuple"*, align 8
  %5 = alloca %class.Shape**, align 8
  %6 = alloca %"struct.std::default_delete"*, align 8
  store %"class.std::tuple"* %0, %"class.std::tuple"** %4, align 8
  store %class.Shape** %1, %class.Shape*** %5, align 8
  store %"struct.std::default_delete"* %2, %"struct.std::default_delete"** %6, align 8
  %7 = load %"class.std::tuple"*, %"class.std::tuple"** %4, align 8
  %8 = bitcast %"class.std::tuple"* %7 to %"struct.std::_Tuple_impl"*
  %9 = load %class.Shape**, %class.Shape*** %5, align 8
  %10 = call noundef nonnull align 8 dereferenceable(8) %class.Shape** @_ZSt7forwardIRP5ShapeEOT_RNSt16remove_referenceIS3_E4typeE(%class.Shape** noundef nonnull align 8 dereferenceable(8) %9) #10
  %11 = load %"struct.std::default_delete"*, %"struct.std::default_delete"** %6, align 8
  %12 = call noundef nonnull align 1 dereferenceable(1) %"struct.std::default_delete"* @_ZSt7forwardISt14default_deleteI9RectangleEEOT_RNSt16remove_referenceIS3_E4typeE(%"struct.std::default_delete"* noundef nonnull align 1 dereferenceable(1) %11) #10
  invoke void @_ZNSt11_Tuple_implILm0EJP5ShapeSt14default_deleteIS0_EEEC2IRS1_JS2_I9RectangleEEvEEOT_DpOT0_(%"struct.std::_Tuple_impl"* noundef nonnull align 8 dereferenceable(8) %8, %class.Shape** noundef nonnull align 8 dereferenceable(8) %10, %"struct.std::default_delete"* noundef nonnull align 1 dereferenceable(1) %12)
          to label %13 unwind label %14

13:                                               ; preds = %3
  ret void

14:                                               ; preds = %3
  %15 = landingpad { i8*, i32 }
          catch i8* null
  %16 = extractvalue { i8*, i32 } %15, 0
  call void @__clang_call_terminate(i8* %16) #13
  unreachable
}

; Function Attrs: mustprogress noinline nounwind optnone uwtable
define linkonce_odr dso_local noundef nonnull align 8 dereferenceable(8) %class.Shape** @_ZSt7forwardIRP5ShapeEOT_RNSt16remove_referenceIS3_E4typeE(%class.Shape** noundef nonnull align 8 dereferenceable(8) %0) #3 comdat {
  %2 = alloca %class.Shape**, align 8
  store %class.Shape** %0, %class.Shape*** %2, align 8
  %3 = load %class.Shape**, %class.Shape*** %2, align 8
  ret %class.Shape** %3
}

; Function Attrs: noinline optnone uwtable
define linkonce_odr dso_local void @_ZNSt11_Tuple_implILm0EJP5ShapeSt14default_deleteIS0_EEEC2IRS1_JS2_I9RectangleEEvEEOT_DpOT0_(%"struct.std::_Tuple_impl"* noundef nonnull align 8 dereferenceable(8) %0, %class.Shape** noundef nonnull align 8 dereferenceable(8) %1, %"struct.std::default_delete"* noundef nonnull align 1 dereferenceable(1) %2) unnamed_addr #8 comdat align 2 {
  %4 = alloca %"struct.std::_Tuple_impl"*, align 8
  %5 = alloca %class.Shape**, align 8
  %6 = alloca %"struct.std::default_delete"*, align 8
  store %"struct.std::_Tuple_impl"* %0, %"struct.std::_Tuple_impl"** %4, align 8
  store %class.Shape** %1, %class.Shape*** %5, align 8
  store %"struct.std::default_delete"* %2, %"struct.std::default_delete"** %6, align 8
  %7 = load %"struct.std::_Tuple_impl"*, %"struct.std::_Tuple_impl"** %4, align 8
  %8 = bitcast %"struct.std::_Tuple_impl"* %7 to %"struct.std::_Tuple_impl.0"*
  %9 = load %"struct.std::default_delete"*, %"struct.std::default_delete"** %6, align 8
  %10 = call noundef nonnull align 1 dereferenceable(1) %"struct.std::default_delete"* @_ZSt7forwardISt14default_deleteI9RectangleEEOT_RNSt16remove_referenceIS3_E4typeE(%"struct.std::default_delete"* noundef nonnull align 1 dereferenceable(1) %9) #10
  call void @_ZNSt11_Tuple_implILm1EJSt14default_deleteI5ShapeEEEC2IS0_I9RectangleEEEOT_(%"struct.std::_Tuple_impl.0"* noundef nonnull align 1 dereferenceable(1) %8, %"struct.std::default_delete"* noundef nonnull align 1 dereferenceable(1) %10)
  %11 = bitcast %"struct.std::_Tuple_impl"* %7 to %"struct.std::_Head_base.1"*
  %12 = load %class.Shape**, %class.Shape*** %5, align 8
  %13 = call noundef nonnull align 8 dereferenceable(8) %class.Shape** @_ZSt7forwardIRP5ShapeEOT_RNSt16remove_referenceIS3_E4typeE(%class.Shape** noundef nonnull align 8 dereferenceable(8) %12) #10
  call void @_ZNSt10_Head_baseILm0EP5ShapeLb0EEC2IRS1_EEOT_(%"struct.std::_Head_base.1"* noundef nonnull align 8 dereferenceable(8) %11, %class.Shape** noundef nonnull align 8 dereferenceable(8) %13)
  ret void
}

; Function Attrs: noinline optnone uwtable
define linkonce_odr dso_local void @_ZNSt11_Tuple_implILm1EJSt14default_deleteI5ShapeEEEC2IS0_I9RectangleEEEOT_(%"struct.std::_Tuple_impl.0"* noundef nonnull align 1 dereferenceable(1) %0, %"struct.std::default_delete"* noundef nonnull align 1 dereferenceable(1) %1) unnamed_addr #8 comdat align 2 {
  %3 = alloca %"struct.std::_Tuple_impl.0"*, align 8
  %4 = alloca %"struct.std::default_delete"*, align 8
  store %"struct.std::_Tuple_impl.0"* %0, %"struct.std::_Tuple_impl.0"** %3, align 8
  store %"struct.std::default_delete"* %1, %"struct.std::default_delete"** %4, align 8
  %5 = load %"struct.std::_Tuple_impl.0"*, %"struct.std::_Tuple_impl.0"** %3, align 8
  %6 = bitcast %"struct.std::_Tuple_impl.0"* %5 to %"struct.std::_Head_base"*
  %7 = load %"struct.std::default_delete"*, %"struct.std::default_delete"** %4, align 8
  %8 = call noundef nonnull align 1 dereferenceable(1) %"struct.std::default_delete"* @_ZSt7forwardISt14default_deleteI9RectangleEEOT_RNSt16remove_referenceIS3_E4typeE(%"struct.std::default_delete"* noundef nonnull align 1 dereferenceable(1) %7) #10
  call void @_ZNSt10_Head_baseILm1ESt14default_deleteI5ShapeELb1EEC2IS0_I9RectangleEEEOT_(%"struct.std::_Head_base"* noundef nonnull align 1 dereferenceable(1) %6, %"struct.std::default_delete"* noundef nonnull align 1 dereferenceable(1) %8)
  ret void
}

; Function Attrs: noinline nounwind optnone uwtable
define linkonce_odr dso_local void @_ZNSt10_Head_baseILm0EP5ShapeLb0EEC2IRS1_EEOT_(%"struct.std::_Head_base.1"* noundef nonnull align 8 dereferenceable(8) %0, %class.Shape** noundef nonnull align 8 dereferenceable(8) %1) unnamed_addr #2 comdat align 2 {
  %3 = alloca %"struct.std::_Head_base.1"*, align 8
  %4 = alloca %class.Shape**, align 8
  store %"struct.std::_Head_base.1"* %0, %"struct.std::_Head_base.1"** %3, align 8
  store %class.Shape** %1, %class.Shape*** %4, align 8
  %5 = load %"struct.std::_Head_base.1"*, %"struct.std::_Head_base.1"** %3, align 8
  %6 = getelementptr inbounds %"struct.std::_Head_base.1", %"struct.std::_Head_base.1"* %5, i32 0, i32 0
  %7 = load %class.Shape**, %class.Shape*** %4, align 8
  %8 = call noundef nonnull align 8 dereferenceable(8) %class.Shape** @_ZSt7forwardIRP5ShapeEOT_RNSt16remove_referenceIS3_E4typeE(%class.Shape** noundef nonnull align 8 dereferenceable(8) %7) #10
  %9 = load %class.Shape*, %class.Shape** %8, align 8
  store %class.Shape* %9, %class.Shape** %6, align 8
  ret void
}

; Function Attrs: noinline nounwind optnone uwtable
define linkonce_odr dso_local void @_ZNSt10_Head_baseILm1ESt14default_deleteI5ShapeELb1EEC2IS0_I9RectangleEEEOT_(%"struct.std::_Head_base"* noundef nonnull align 1 dereferenceable(1) %0, %"struct.std::default_delete"* noundef nonnull align 1 dereferenceable(1) %1) unnamed_addr #2 comdat align 2 {
  %3 = alloca %"struct.std::_Head_base"*, align 8
  %4 = alloca %"struct.std::default_delete"*, align 8
  store %"struct.std::_Head_base"* %0, %"struct.std::_Head_base"** %3, align 8
  store %"struct.std::default_delete"* %1, %"struct.std::default_delete"** %4, align 8
  %5 = load %"struct.std::_Head_base"*, %"struct.std::_Head_base"** %3, align 8
  %6 = bitcast %"struct.std::_Head_base"* %5 to %"struct.std::default_delete.10"*
  %7 = load %"struct.std::default_delete"*, %"struct.std::default_delete"** %4, align 8
  %8 = call noundef nonnull align 1 dereferenceable(1) %"struct.std::default_delete"* @_ZSt7forwardISt14default_deleteI9RectangleEEOT_RNSt16remove_referenceIS3_E4typeE(%"struct.std::default_delete"* noundef nonnull align 1 dereferenceable(1) %7) #10
  call void @_ZNSt14default_deleteI5ShapeEC2I9RectanglevEERKS_IT_E(%"struct.std::default_delete.10"* noundef nonnull align 1 dereferenceable(1) %6, %"struct.std::default_delete"* noundef nonnull align 1 dereferenceable(1) %8) #10
  ret void
}

; Function Attrs: noinline nounwind optnone uwtable
define linkonce_odr dso_local void @_ZNSt14default_deleteI5ShapeEC2I9RectanglevEERKS_IT_E(%"struct.std::default_delete.10"* noundef nonnull align 1 dereferenceable(1) %0, %"struct.std::default_delete"* noundef nonnull align 1 dereferenceable(1) %1) unnamed_addr #2 comdat align 2 {
  %3 = alloca %"struct.std::default_delete.10"*, align 8
  %4 = alloca %"struct.std::default_delete"*, align 8
  store %"struct.std::default_delete.10"* %0, %"struct.std::default_delete.10"** %3, align 8
  store %"struct.std::default_delete"* %1, %"struct.std::default_delete"** %4, align 8
  %5 = load %"struct.std::default_delete.10"*, %"struct.std::default_delete.10"** %3, align 8
  ret void
}

; Function Attrs: mustprogress noinline nounwind optnone uwtable
define linkonce_odr dso_local noundef nonnull align 8 dereferenceable(8) %class.Shape** @_ZNSt15__uniq_ptr_implI5ShapeSt14default_deleteIS0_EE6_M_ptrEv(%"class.std::__uniq_ptr_impl"* noundef nonnull align 8 dereferenceable(8) %0) #3 comdat align 2 {
  %2 = alloca %"class.std::__uniq_ptr_impl"*, align 8
  store %"class.std::__uniq_ptr_impl"* %0, %"class.std::__uniq_ptr_impl"** %2, align 8
  %3 = load %"class.std::__uniq_ptr_impl"*, %"class.std::__uniq_ptr_impl"** %2, align 8
  %4 = getelementptr inbounds %"class.std::__uniq_ptr_impl", %"class.std::__uniq_ptr_impl"* %3, i32 0, i32 0
  %5 = call noundef nonnull align 8 dereferenceable(8) %class.Shape** @_ZSt3getILm0EJP5ShapeSt14default_deleteIS0_EEERNSt13tuple_elementIXT_ESt5tupleIJDpT0_EEE4typeERS8_(%"class.std::tuple"* noundef nonnull align 8 dereferenceable(8) %4) #10
  ret %class.Shape** %5
}

; Function Attrs: mustprogress noinline nounwind optnone uwtable
define linkonce_odr dso_local noundef nonnull align 1 dereferenceable(1) %"struct.std::default_delete.10"* @_ZNSt10unique_ptrI5ShapeSt14default_deleteIS0_EE11get_deleterEv(%"class.std::unique_ptr"* noundef nonnull align 8 dereferenceable(8) %0) #3 comdat align 2 personality i8* bitcast (i32 (...)* @__gxx_personality_v0 to i8*) {
  %2 = alloca %"class.std::unique_ptr"*, align 8
  store %"class.std::unique_ptr"* %0, %"class.std::unique_ptr"** %2, align 8
  %3 = load %"class.std::unique_ptr"*, %"class.std::unique_ptr"** %2, align 8
  %4 = getelementptr inbounds %"class.std::unique_ptr", %"class.std::unique_ptr"* %3, i32 0, i32 0
  %5 = bitcast %"struct.std::__uniq_ptr_data"* %4 to %"class.std::__uniq_ptr_impl"*
  %6 = invoke noundef nonnull align 1 dereferenceable(1) %"struct.std::default_delete.10"* @_ZNSt15__uniq_ptr_implI5ShapeSt14default_deleteIS0_EE10_M_deleterEv(%"class.std::__uniq_ptr_impl"* noundef nonnull align 8 dereferenceable(8) %5)
          to label %7 unwind label %8

7:                                                ; preds = %1
  ret %"struct.std::default_delete.10"* %6

8:                                                ; preds = %1
  %9 = landingpad { i8*, i32 }
          catch i8* null
  %10 = extractvalue { i8*, i32 } %9, 0
  call void @__clang_call_terminate(i8* %10) #13
  unreachable
}

; Function Attrs: mustprogress noinline nounwind optnone uwtable
define linkonce_odr dso_local void @_ZNKSt14default_deleteI5ShapeEclEPS0_(%"struct.std::default_delete.10"* noundef nonnull align 1 dereferenceable(1) %0, %class.Shape* noundef %1) #3 comdat align 2 {
  %3 = alloca %"struct.std::default_delete.10"*, align 8
  %4 = alloca %class.Shape*, align 8
  store %"struct.std::default_delete.10"* %0, %"struct.std::default_delete.10"** %3, align 8
  store %class.Shape* %1, %class.Shape** %4, align 8
  %5 = load %"struct.std::default_delete.10"*, %"struct.std::default_delete.10"** %3, align 8
  %6 = load %class.Shape*, %class.Shape** %4, align 8
  %7 = icmp eq %class.Shape* %6, null
  br i1 %7, label %13, label %8

8:                                                ; preds = %2
  %9 = bitcast %class.Shape* %6 to void (%class.Shape*)***
  %10 = load void (%class.Shape*)**, void (%class.Shape*)*** %9, align 8
  %11 = getelementptr inbounds void (%class.Shape*)*, void (%class.Shape*)** %10, i64 1
  %12 = load void (%class.Shape*)*, void (%class.Shape*)** %11, align 8
  call void %12(%class.Shape* noundef nonnull align 8 dereferenceable(8) %6) #10
  br label %13

13:                                               ; preds = %8, %2
  ret void
}

; Function Attrs: mustprogress noinline nounwind optnone uwtable
define linkonce_odr dso_local noundef nonnull align 8 dereferenceable(8) %class.Shape** @_ZSt4moveIRP5ShapeEONSt16remove_referenceIT_E4typeEOS4_(%class.Shape** noundef nonnull align 8 dereferenceable(8) %0) #3 comdat {
  %2 = alloca %class.Shape**, align 8
  store %class.Shape** %0, %class.Shape*** %2, align 8
  %3 = load %class.Shape**, %class.Shape*** %2, align 8
  ret %class.Shape** %3
}

; Function Attrs: mustprogress noinline nounwind optnone uwtable
define linkonce_odr dso_local noundef nonnull align 8 dereferenceable(8) %class.Shape** @_ZSt3getILm0EJP5ShapeSt14default_deleteIS0_EEERNSt13tuple_elementIXT_ESt5tupleIJDpT0_EEE4typeERS8_(%"class.std::tuple"* noundef nonnull align 8 dereferenceable(8) %0) #3 comdat {
  %2 = alloca %"class.std::tuple"*, align 8
  store %"class.std::tuple"* %0, %"class.std::tuple"** %2, align 8
  %3 = load %"class.std::tuple"*, %"class.std::tuple"** %2, align 8
  %4 = bitcast %"class.std::tuple"* %3 to %"struct.std::_Tuple_impl"*
  %5 = call noundef nonnull align 8 dereferenceable(8) %class.Shape** @_ZSt12__get_helperILm0EP5ShapeJSt14default_deleteIS0_EEERT0_RSt11_Tuple_implIXT_EJS4_DpT1_EE(%"struct.std::_Tuple_impl"* noundef nonnull align 8 dereferenceable(8) %4) #10
  ret %class.Shape** %5
}

; Function Attrs: mustprogress noinline nounwind optnone uwtable
define linkonce_odr dso_local noundef nonnull align 8 dereferenceable(8) %class.Shape** @_ZSt12__get_helperILm0EP5ShapeJSt14default_deleteIS0_EEERT0_RSt11_Tuple_implIXT_EJS4_DpT1_EE(%"struct.std::_Tuple_impl"* noundef nonnull align 8 dereferenceable(8) %0) #3 comdat {
  %2 = alloca %"struct.std::_Tuple_impl"*, align 8
  store %"struct.std::_Tuple_impl"* %0, %"struct.std::_Tuple_impl"** %2, align 8
  %3 = load %"struct.std::_Tuple_impl"*, %"struct.std::_Tuple_impl"** %2, align 8
  %4 = call noundef nonnull align 8 dereferenceable(8) %class.Shape** @_ZNSt11_Tuple_implILm0EJP5ShapeSt14default_deleteIS0_EEE7_M_headERS4_(%"struct.std::_Tuple_impl"* noundef nonnull align 8 dereferenceable(8) %3) #10
  ret %class.Shape** %4
}

; Function Attrs: mustprogress noinline nounwind optnone uwtable
define linkonce_odr dso_local noundef nonnull align 8 dereferenceable(8) %class.Shape** @_ZNSt11_Tuple_implILm0EJP5ShapeSt14default_deleteIS0_EEE7_M_headERS4_(%"struct.std::_Tuple_impl"* noundef nonnull align 8 dereferenceable(8) %0) #3 comdat align 2 {
  %2 = alloca %"struct.std::_Tuple_impl"*, align 8
  store %"struct.std::_Tuple_impl"* %0, %"struct.std::_Tuple_impl"** %2, align 8
  %3 = load %"struct.std::_Tuple_impl"*, %"struct.std::_Tuple_impl"** %2, align 8
  %4 = bitcast %"struct.std::_Tuple_impl"* %3 to %"struct.std::_Head_base.1"*
  %5 = call noundef nonnull align 8 dereferenceable(8) %class.Shape** @_ZNSt10_Head_baseILm0EP5ShapeLb0EE7_M_headERS2_(%"struct.std::_Head_base.1"* noundef nonnull align 8 dereferenceable(8) %4) #10
  ret %class.Shape** %5
}

; Function Attrs: mustprogress noinline nounwind optnone uwtable
define linkonce_odr dso_local noundef nonnull align 8 dereferenceable(8) %class.Shape** @_ZNSt10_Head_baseILm0EP5ShapeLb0EE7_M_headERS2_(%"struct.std::_Head_base.1"* noundef nonnull align 8 dereferenceable(8) %0) #3 comdat align 2 {
  %2 = alloca %"struct.std::_Head_base.1"*, align 8
  store %"struct.std::_Head_base.1"* %0, %"struct.std::_Head_base.1"** %2, align 8
  %3 = load %"struct.std::_Head_base.1"*, %"struct.std::_Head_base.1"** %2, align 8
  %4 = getelementptr inbounds %"struct.std::_Head_base.1", %"struct.std::_Head_base.1"* %3, i32 0, i32 0
  ret %class.Shape** %4
}

; Function Attrs: mustprogress noinline nounwind optnone uwtable
define linkonce_odr dso_local noundef nonnull align 1 dereferenceable(1) %"struct.std::default_delete.10"* @_ZNSt15__uniq_ptr_implI5ShapeSt14default_deleteIS0_EE10_M_deleterEv(%"class.std::__uniq_ptr_impl"* noundef nonnull align 8 dereferenceable(8) %0) #3 comdat align 2 {
  %2 = alloca %"class.std::__uniq_ptr_impl"*, align 8
  store %"class.std::__uniq_ptr_impl"* %0, %"class.std::__uniq_ptr_impl"** %2, align 8
  %3 = load %"class.std::__uniq_ptr_impl"*, %"class.std::__uniq_ptr_impl"** %2, align 8
  %4 = getelementptr inbounds %"class.std::__uniq_ptr_impl", %"class.std::__uniq_ptr_impl"* %3, i32 0, i32 0
  %5 = call noundef nonnull align 1 dereferenceable(1) %"struct.std::default_delete.10"* @_ZSt3getILm1EJP5ShapeSt14default_deleteIS0_EEERNSt13tuple_elementIXT_ESt5tupleIJDpT0_EEE4typeERS8_(%"class.std::tuple"* noundef nonnull align 8 dereferenceable(8) %4) #10
  ret %"struct.std::default_delete.10"* %5
}

; Function Attrs: mustprogress noinline nounwind optnone uwtable
define linkonce_odr dso_local noundef nonnull align 1 dereferenceable(1) %"struct.std::default_delete.10"* @_ZSt3getILm1EJP5ShapeSt14default_deleteIS0_EEERNSt13tuple_elementIXT_ESt5tupleIJDpT0_EEE4typeERS8_(%"class.std::tuple"* noundef nonnull align 8 dereferenceable(8) %0) #3 comdat {
  %2 = alloca %"class.std::tuple"*, align 8
  store %"class.std::tuple"* %0, %"class.std::tuple"** %2, align 8
  %3 = load %"class.std::tuple"*, %"class.std::tuple"** %2, align 8
  %4 = bitcast %"class.std::tuple"* %3 to %"struct.std::_Tuple_impl.0"*
  %5 = call noundef nonnull align 1 dereferenceable(1) %"struct.std::default_delete.10"* @_ZSt12__get_helperILm1ESt14default_deleteI5ShapeEJEERT0_RSt11_Tuple_implIXT_EJS3_DpT1_EE(%"struct.std::_Tuple_impl.0"* noundef nonnull align 1 dereferenceable(1) %4) #10
  ret %"struct.std::default_delete.10"* %5
}

; Function Attrs: mustprogress noinline nounwind optnone uwtable
define linkonce_odr dso_local noundef nonnull align 1 dereferenceable(1) %"struct.std::default_delete.10"* @_ZSt12__get_helperILm1ESt14default_deleteI5ShapeEJEERT0_RSt11_Tuple_implIXT_EJS3_DpT1_EE(%"struct.std::_Tuple_impl.0"* noundef nonnull align 1 dereferenceable(1) %0) #3 comdat {
  %2 = alloca %"struct.std::_Tuple_impl.0"*, align 8
  store %"struct.std::_Tuple_impl.0"* %0, %"struct.std::_Tuple_impl.0"** %2, align 8
  %3 = load %"struct.std::_Tuple_impl.0"*, %"struct.std::_Tuple_impl.0"** %2, align 8
  %4 = call noundef nonnull align 1 dereferenceable(1) %"struct.std::default_delete.10"* @_ZNSt11_Tuple_implILm1EJSt14default_deleteI5ShapeEEE7_M_headERS3_(%"struct.std::_Tuple_impl.0"* noundef nonnull align 1 dereferenceable(1) %3) #10
  ret %"struct.std::default_delete.10"* %4
}

; Function Attrs: mustprogress noinline nounwind optnone uwtable
define linkonce_odr dso_local noundef nonnull align 1 dereferenceable(1) %"struct.std::default_delete.10"* @_ZNSt11_Tuple_implILm1EJSt14default_deleteI5ShapeEEE7_M_headERS3_(%"struct.std::_Tuple_impl.0"* noundef nonnull align 1 dereferenceable(1) %0) #3 comdat align 2 {
  %2 = alloca %"struct.std::_Tuple_impl.0"*, align 8
  store %"struct.std::_Tuple_impl.0"* %0, %"struct.std::_Tuple_impl.0"** %2, align 8
  %3 = load %"struct.std::_Tuple_impl.0"*, %"struct.std::_Tuple_impl.0"** %2, align 8
  %4 = bitcast %"struct.std::_Tuple_impl.0"* %3 to %"struct.std::_Head_base"*
  %5 = call noundef nonnull align 1 dereferenceable(1) %"struct.std::default_delete.10"* @_ZNSt10_Head_baseILm1ESt14default_deleteI5ShapeELb1EE7_M_headERS3_(%"struct.std::_Head_base"* noundef nonnull align 1 dereferenceable(1) %4) #10
  ret %"struct.std::default_delete.10"* %5
}

; Function Attrs: mustprogress noinline nounwind optnone uwtable
define linkonce_odr dso_local noundef nonnull align 1 dereferenceable(1) %"struct.std::default_delete.10"* @_ZNSt10_Head_baseILm1ESt14default_deleteI5ShapeELb1EE7_M_headERS3_(%"struct.std::_Head_base"* noundef nonnull align 1 dereferenceable(1) %0) #3 comdat align 2 {
  %2 = alloca %"struct.std::_Head_base"*, align 8
  store %"struct.std::_Head_base"* %0, %"struct.std::_Head_base"** %2, align 8
  %3 = load %"struct.std::_Head_base"*, %"struct.std::_Head_base"** %2, align 8
  %4 = bitcast %"struct.std::_Head_base"* %3 to %"struct.std::default_delete.10"*
  ret %"struct.std::default_delete.10"* %4
}

; Function Attrs: mustprogress noinline nounwind optnone uwtable
define linkonce_odr dso_local noundef %class.Shape* @_ZNKSt10unique_ptrI5ShapeSt14default_deleteIS0_EE3getEv(%"class.std::unique_ptr"* noundef nonnull align 8 dereferenceable(8) %0) #3 comdat align 2 personality i8* bitcast (i32 (...)* @__gxx_personality_v0 to i8*) {
  %2 = alloca %"class.std::unique_ptr"*, align 8
  store %"class.std::unique_ptr"* %0, %"class.std::unique_ptr"** %2, align 8
  %3 = load %"class.std::unique_ptr"*, %"class.std::unique_ptr"** %2, align 8
  %4 = getelementptr inbounds %"class.std::unique_ptr", %"class.std::unique_ptr"* %3, i32 0, i32 0
  %5 = bitcast %"struct.std::__uniq_ptr_data"* %4 to %"class.std::__uniq_ptr_impl"*
  %6 = invoke noundef %class.Shape* @_ZNKSt15__uniq_ptr_implI5ShapeSt14default_deleteIS0_EE6_M_ptrEv(%"class.std::__uniq_ptr_impl"* noundef nonnull align 8 dereferenceable(8) %5)
          to label %7 unwind label %8

7:                                                ; preds = %1
  ret %class.Shape* %6

8:                                                ; preds = %1
  %9 = landingpad { i8*, i32 }
          catch i8* null
  %10 = extractvalue { i8*, i32 } %9, 0
  call void @__clang_call_terminate(i8* %10) #13
  unreachable
}

; Function Attrs: mustprogress noinline nounwind optnone uwtable
define linkonce_odr dso_local noundef %class.Shape* @_ZNKSt15__uniq_ptr_implI5ShapeSt14default_deleteIS0_EE6_M_ptrEv(%"class.std::__uniq_ptr_impl"* noundef nonnull align 8 dereferenceable(8) %0) #3 comdat align 2 {
  %2 = alloca %"class.std::__uniq_ptr_impl"*, align 8
  store %"class.std::__uniq_ptr_impl"* %0, %"class.std::__uniq_ptr_impl"** %2, align 8
  %3 = load %"class.std::__uniq_ptr_impl"*, %"class.std::__uniq_ptr_impl"** %2, align 8
  %4 = getelementptr inbounds %"class.std::__uniq_ptr_impl", %"class.std::__uniq_ptr_impl"* %3, i32 0, i32 0
  %5 = call noundef nonnull align 8 dereferenceable(8) %class.Shape** @_ZSt3getILm0EJP5ShapeSt14default_deleteIS0_EEERKNSt13tuple_elementIXT_ESt5tupleIJDpT0_EEE4typeERKS8_(%"class.std::tuple"* noundef nonnull align 8 dereferenceable(8) %4) #10
  %6 = load %class.Shape*, %class.Shape** %5, align 8
  ret %class.Shape* %6
}

; Function Attrs: mustprogress noinline nounwind optnone uwtable
define linkonce_odr dso_local noundef nonnull align 8 dereferenceable(8) %class.Shape** @_ZSt3getILm0EJP5ShapeSt14default_deleteIS0_EEERKNSt13tuple_elementIXT_ESt5tupleIJDpT0_EEE4typeERKS8_(%"class.std::tuple"* noundef nonnull align 8 dereferenceable(8) %0) #3 comdat {
  %2 = alloca %"class.std::tuple"*, align 8
  store %"class.std::tuple"* %0, %"class.std::tuple"** %2, align 8
  %3 = load %"class.std::tuple"*, %"class.std::tuple"** %2, align 8
  %4 = bitcast %"class.std::tuple"* %3 to %"struct.std::_Tuple_impl"*
  %5 = call noundef nonnull align 8 dereferenceable(8) %class.Shape** @_ZSt12__get_helperILm0EP5ShapeJSt14default_deleteIS0_EEERKT0_RKSt11_Tuple_implIXT_EJS4_DpT1_EE(%"struct.std::_Tuple_impl"* noundef nonnull align 8 dereferenceable(8) %4) #10
  ret %class.Shape** %5
}

; Function Attrs: mustprogress noinline nounwind optnone uwtable
define linkonce_odr dso_local noundef nonnull align 8 dereferenceable(8) %class.Shape** @_ZSt12__get_helperILm0EP5ShapeJSt14default_deleteIS0_EEERKT0_RKSt11_Tuple_implIXT_EJS4_DpT1_EE(%"struct.std::_Tuple_impl"* noundef nonnull align 8 dereferenceable(8) %0) #3 comdat {
  %2 = alloca %"struct.std::_Tuple_impl"*, align 8
  store %"struct.std::_Tuple_impl"* %0, %"struct.std::_Tuple_impl"** %2, align 8
  %3 = load %"struct.std::_Tuple_impl"*, %"struct.std::_Tuple_impl"** %2, align 8
  %4 = call noundef nonnull align 8 dereferenceable(8) %class.Shape** @_ZNSt11_Tuple_implILm0EJP5ShapeSt14default_deleteIS0_EEE7_M_headERKS4_(%"struct.std::_Tuple_impl"* noundef nonnull align 8 dereferenceable(8) %3) #10
  ret %class.Shape** %4
}

; Function Attrs: mustprogress noinline nounwind optnone uwtable
define linkonce_odr dso_local noundef nonnull align 8 dereferenceable(8) %class.Shape** @_ZNSt11_Tuple_implILm0EJP5ShapeSt14default_deleteIS0_EEE7_M_headERKS4_(%"struct.std::_Tuple_impl"* noundef nonnull align 8 dereferenceable(8) %0) #3 comdat align 2 {
  %2 = alloca %"struct.std::_Tuple_impl"*, align 8
  store %"struct.std::_Tuple_impl"* %0, %"struct.std::_Tuple_impl"** %2, align 8
  %3 = load %"struct.std::_Tuple_impl"*, %"struct.std::_Tuple_impl"** %2, align 8
  %4 = bitcast %"struct.std::_Tuple_impl"* %3 to %"struct.std::_Head_base.1"*
  %5 = call noundef nonnull align 8 dereferenceable(8) %class.Shape** @_ZNSt10_Head_baseILm0EP5ShapeLb0EE7_M_headERKS2_(%"struct.std::_Head_base.1"* noundef nonnull align 8 dereferenceable(8) %4) #10
  ret %class.Shape** %5
}

; Function Attrs: mustprogress noinline nounwind optnone uwtable
define linkonce_odr dso_local noundef nonnull align 8 dereferenceable(8) %class.Shape** @_ZNSt10_Head_baseILm0EP5ShapeLb0EE7_M_headERKS2_(%"struct.std::_Head_base.1"* noundef nonnull align 8 dereferenceable(8) %0) #3 comdat align 2 {
  %2 = alloca %"struct.std::_Head_base.1"*, align 8
  store %"struct.std::_Head_base.1"* %0, %"struct.std::_Head_base.1"** %2, align 8
  %3 = load %"struct.std::_Head_base.1"*, %"struct.std::_Head_base.1"** %2, align 8
  %4 = getelementptr inbounds %"struct.std::_Head_base.1", %"struct.std::_Head_base.1"* %3, i32 0, i32 0
  ret %class.Shape** %4
}

attributes #0 = { mustprogress noinline optnone uwtable "frame-pointer"="all" "min-legal-vector-width"="0" "no-trapping-math"="true" "stack-protector-buffer-size"="8" "target-cpu"="x86-64" "target-features"="+cx8,+fxsr,+mmx,+sse,+sse2,+x87" "tune-cpu"="generic" }
attributes #1 = { mustprogress noinline norecurse optnone uwtable "frame-pointer"="all" "min-legal-vector-width"="0" "no-trapping-math"="true" "stack-protector-buffer-size"="8" "target-cpu"="x86-64" "target-features"="+cx8,+fxsr,+mmx,+sse,+sse2,+x87" "tune-cpu"="generic" }
attributes #2 = { noinline nounwind optnone uwtable "frame-pointer"="all" "min-legal-vector-width"="0" "no-trapping-math"="true" "stack-protector-buffer-size"="8" "target-cpu"="x86-64" "target-features"="+cx8,+fxsr,+mmx,+sse,+sse2,+x87" "tune-cpu"="generic" }
attributes #3 = { mustprogress noinline nounwind optnone uwtable "frame-pointer"="all" "min-legal-vector-width"="0" "no-trapping-math"="true" "stack-protector-buffer-size"="8" "target-cpu"="x86-64" "target-features"="+cx8,+fxsr,+mmx,+sse,+sse2,+x87" "tune-cpu"="generic" }
attributes #4 = { "frame-pointer"="all" "no-trapping-math"="true" "stack-protector-buffer-size"="8" "target-cpu"="x86-64" "target-features"="+cx8,+fxsr,+mmx,+sse,+sse2,+x87" "tune-cpu"="generic" }
attributes #5 = { cold noreturn nounwind }
attributes #6 = { nobuiltin nounwind "frame-pointer"="all" "no-trapping-math"="true" "stack-protector-buffer-size"="8" "target-cpu"="x86-64" "target-features"="+cx8,+fxsr,+mmx,+sse,+sse2,+x87" "tune-cpu"="generic" }
attributes #7 = { nobuiltin allocsize(0) "frame-pointer"="all" "no-trapping-math"="true" "stack-protector-buffer-size"="8" "target-cpu"="x86-64" "target-features"="+cx8,+fxsr,+mmx,+sse,+sse2,+x87" "tune-cpu"="generic" }
attributes #8 = { noinline optnone uwtable "frame-pointer"="all" "min-legal-vector-width"="0" "no-trapping-math"="true" "stack-protector-buffer-size"="8" "target-cpu"="x86-64" "target-features"="+cx8,+fxsr,+mmx,+sse,+sse2,+x87" "tune-cpu"="generic" }
attributes #9 = { noinline noreturn nounwind }
attributes #10 = { nounwind }
attributes #11 = { builtin allocsize(0) }
attributes #12 = { builtin nounwind }
attributes #13 = { noreturn nounwind }

!llvm.module.flags = !{!0, !1, !2, !3, !4}
!llvm.ident = !{!5}

!0 = !{i32 1, !"wchar_size", i32 4}
!1 = !{i32 7, !"PIC Level", i32 2}
!2 = !{i32 7, !"PIE Level", i32 2}
!3 = !{i32 7, !"uwtable", i32 1}
!4 = !{i32 7, !"frame-pointer", i32 2}
!5 = !{!"Ubuntu clang version 14.0.0-1ubuntu1.1"}
