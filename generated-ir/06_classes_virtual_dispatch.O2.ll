; ModuleID = '/home/terencem/Desktop/llv-practice/exercises/06_classes_virtual_dispatch.cpp'
source_filename = "/home/terencem/Desktop/llv-practice/exercises/06_classes_virtual_dispatch.cpp"
target datalayout = "e-m:e-p270:32:32-p271:32:32-p272:64:64-i64:64-f80:128-n8:16:32:64-S128"
target triple = "x86_64-pc-linux-gnu"

%class.Shape = type { i32 (...)** }
%class.Rectangle = type { %class.Shape, i32, i32 }
%class.Square = type <{ %class.Shape, i32, [4 x i8] }>

$_ZN5ShapeD2Ev = comdat any

$_ZN9RectangleD0Ev = comdat any

$_ZNK9Rectangle4areaEv = comdat any

$_ZNK9Rectangle9perimeterEv = comdat any

$_ZN6SquareD0Ev = comdat any

$_ZNK6Square4areaEv = comdat any

$_ZNK6Square9perimeterEv = comdat any

$_ZTV9Rectangle = comdat any

$_ZTS9Rectangle = comdat any

$_ZTS5Shape = comdat any

$_ZTI5Shape = comdat any

$_ZTI9Rectangle = comdat any

$_ZTV6Square = comdat any

$_ZTS6Square = comdat any

$_ZTI6Square = comdat any

@.str = private unnamed_addr constant [18 x i8] c"virtual total=%d\0A\00", align 1
@_ZTV9Rectangle = linkonce_odr dso_local unnamed_addr constant { [6 x i8*] } { [6 x i8*] [i8* null, i8* bitcast ({ i8*, i8*, i8* }* @_ZTI9Rectangle to i8*), i8* bitcast (void (%class.Shape*)* @_ZN5ShapeD2Ev to i8*), i8* bitcast (void (%class.Rectangle*)* @_ZN9RectangleD0Ev to i8*), i8* bitcast (i32 (%class.Rectangle*)* @_ZNK9Rectangle4areaEv to i8*), i8* bitcast (i32 (%class.Rectangle*)* @_ZNK9Rectangle9perimeterEv to i8*)] }, comdat, align 8
@_ZTVN10__cxxabiv120__si_class_type_infoE = external global i8*
@_ZTS9Rectangle = linkonce_odr dso_local constant [11 x i8] c"9Rectangle\00", comdat, align 1
@_ZTVN10__cxxabiv117__class_type_infoE = external global i8*
@_ZTS5Shape = linkonce_odr dso_local constant [7 x i8] c"5Shape\00", comdat, align 1
@_ZTI5Shape = linkonce_odr dso_local constant { i8*, i8* } { i8* bitcast (i8** getelementptr inbounds (i8*, i8** @_ZTVN10__cxxabiv117__class_type_infoE, i64 2) to i8*), i8* getelementptr inbounds ([7 x i8], [7 x i8]* @_ZTS5Shape, i32 0, i32 0) }, comdat, align 8
@_ZTI9Rectangle = linkonce_odr dso_local constant { i8*, i8*, i8* } { i8* bitcast (i8** getelementptr inbounds (i8*, i8** @_ZTVN10__cxxabiv120__si_class_type_infoE, i64 2) to i8*), i8* getelementptr inbounds ([11 x i8], [11 x i8]* @_ZTS9Rectangle, i32 0, i32 0), i8* bitcast ({ i8*, i8* }* @_ZTI5Shape to i8*) }, comdat, align 8
@_ZTV6Square = linkonce_odr dso_local unnamed_addr constant { [6 x i8*] } { [6 x i8*] [i8* null, i8* bitcast ({ i8*, i8*, i8* }* @_ZTI6Square to i8*), i8* bitcast (void (%class.Shape*)* @_ZN5ShapeD2Ev to i8*), i8* bitcast (void (%class.Square*)* @_ZN6SquareD0Ev to i8*), i8* bitcast (i32 (%class.Square*)* @_ZNK6Square4areaEv to i8*), i8* bitcast (i32 (%class.Square*)* @_ZNK6Square9perimeterEv to i8*)] }, comdat, align 8
@_ZTS6Square = linkonce_odr dso_local constant [8 x i8] c"6Square\00", comdat, align 1
@_ZTI6Square = linkonce_odr dso_local constant { i8*, i8*, i8* } { i8* bitcast (i8** getelementptr inbounds (i8*, i8** @_ZTVN10__cxxabiv120__si_class_type_infoE, i64 2) to i8*), i8* getelementptr inbounds ([8 x i8], [8 x i8]* @_ZTS6Square, i32 0, i32 0), i8* bitcast ({ i8*, i8* }* @_ZTI5Shape to i8*) }, comdat, align 8

; Function Attrs: mustprogress noinline uwtable
define dso_local noundef i32 @_Z7measureRK5Shape(%class.Shape* noundef nonnull align 8 dereferenceable(8) %0) local_unnamed_addr #0 {
  %2 = bitcast %class.Shape* %0 to i32 (%class.Shape*)***
  %3 = load i32 (%class.Shape*)**, i32 (%class.Shape*)*** %2, align 8, !tbaa !5
  %4 = getelementptr inbounds i32 (%class.Shape*)*, i32 (%class.Shape*)** %3, i64 2
  %5 = load i32 (%class.Shape*)*, i32 (%class.Shape*)** %4, align 8
  %6 = tail call noundef i32 %5(%class.Shape* noundef nonnull align 8 dereferenceable(8) %0)
  %7 = load i32 (%class.Shape*)**, i32 (%class.Shape*)*** %2, align 8, !tbaa !5
  %8 = getelementptr inbounds i32 (%class.Shape*)*, i32 (%class.Shape*)** %7, i64 3
  %9 = load i32 (%class.Shape*)*, i32 (%class.Shape*)** %8, align 8
  %10 = tail call noundef i32 %9(%class.Shape* noundef nonnull align 8 dereferenceable(8) %0)
  %11 = add nsw i32 %10, %6
  ret i32 %11
}

; Function Attrs: norecurse uwtable
define dso_local noundef i32 @main() local_unnamed_addr #1 personality i8* bitcast (i32 (...)* @__gxx_personality_v0 to i8*) {
  %1 = alloca %class.Rectangle, align 8
  %2 = alloca %class.Square, align 8
  %3 = bitcast %class.Rectangle* %1 to i8*
  call void @llvm.lifetime.start.p0i8(i64 16, i8* nonnull %3) #9
  %4 = getelementptr inbounds %class.Rectangle, %class.Rectangle* %1, i64 0, i32 0, i32 0
  store i32 (...)** bitcast (i8** getelementptr inbounds ({ [6 x i8*] }, { [6 x i8*] }* @_ZTV9Rectangle, i64 0, inrange i32 0, i64 2) to i32 (...)**), i32 (...)*** %4, align 8, !tbaa !5
  %5 = getelementptr inbounds %class.Rectangle, %class.Rectangle* %1, i64 0, i32 1
  store i32 8, i32* %5, align 8, !tbaa !8
  %6 = getelementptr inbounds %class.Rectangle, %class.Rectangle* %1, i64 0, i32 2
  store i32 5, i32* %6, align 4, !tbaa !12
  %7 = bitcast %class.Square* %2 to i8*
  call void @llvm.lifetime.start.p0i8(i64 16, i8* nonnull %7) #9
  %8 = getelementptr inbounds %class.Square, %class.Square* %2, i64 0, i32 0, i32 0
  store i32 (...)** bitcast (i8** getelementptr inbounds ({ [6 x i8*] }, { [6 x i8*] }* @_ZTV6Square, i64 0, inrange i32 0, i64 2) to i32 (...)**), i32 (...)*** %8, align 8, !tbaa !5
  %9 = getelementptr inbounds %class.Square, %class.Square* %2, i64 0, i32 1
  store i32 6, i32* %9, align 8, !tbaa !13
  %10 = tail call noalias noundef nonnull dereferenceable(16) i8* @_Znwm(i64 noundef 16) #10
  %11 = bitcast i8* %10 to %class.Rectangle*
  %12 = getelementptr inbounds %class.Rectangle, %class.Rectangle* %11, i64 0, i32 0, i32 0
  store i32 (...)** bitcast (i8** getelementptr inbounds ({ [6 x i8*] }, { [6 x i8*] }* @_ZTV9Rectangle, i64 0, inrange i32 0, i64 2) to i32 (...)**), i32 (...)*** %12, align 8, !tbaa !5, !noalias !15
  %13 = getelementptr inbounds %class.Rectangle, %class.Rectangle* %11, i64 0, i32 1
  store i32 3, i32* %13, align 8, !tbaa !8, !noalias !15
  %14 = getelementptr inbounds %class.Rectangle, %class.Rectangle* %11, i64 0, i32 2
  store i32 7, i32* %14, align 4, !tbaa !12, !noalias !15
  %15 = getelementptr %class.Rectangle, %class.Rectangle* %11, i64 0, i32 0
  %16 = getelementptr inbounds %class.Rectangle, %class.Rectangle* %1, i64 0, i32 0
  %17 = invoke noundef i32 @_Z7measureRK5Shape(%class.Shape* noundef nonnull align 8 dereferenceable(8) %16)
          to label %18 unwind label %31

18:                                               ; preds = %0
  %19 = getelementptr inbounds %class.Square, %class.Square* %2, i64 0, i32 0
  %20 = invoke noundef i32 @_Z7measureRK5Shape(%class.Shape* noundef nonnull align 8 dereferenceable(8) %19)
          to label %21 unwind label %31

21:                                               ; preds = %18
  %22 = invoke noundef i32 @_Z7measureRK5Shape(%class.Shape* noundef nonnull align 8 dereferenceable(8) %15)
          to label %23 unwind label %31

23:                                               ; preds = %21
  %24 = add nsw i32 %20, %17
  %25 = add nsw i32 %24, %22
  %26 = call i32 (i8*, ...) @printf(i8* noundef nonnull dereferenceable(1) getelementptr inbounds ([18 x i8], [18 x i8]* @.str, i64 0, i64 0), i32 noundef %25)
  %27 = bitcast i8* %10 to void (%class.Shape*)***
  %28 = load void (%class.Shape*)**, void (%class.Shape*)*** %27, align 8, !tbaa !5
  %29 = getelementptr inbounds void (%class.Shape*)*, void (%class.Shape*)** %28, i64 1
  %30 = load void (%class.Shape*)*, void (%class.Shape*)** %29, align 8
  call void %30(%class.Shape* noundef nonnull align 8 dereferenceable(8) %15) #9
  call void @llvm.lifetime.end.p0i8(i64 16, i8* nonnull %7) #9
  call void @llvm.lifetime.end.p0i8(i64 16, i8* nonnull %3) #9
  ret i32 0

31:                                               ; preds = %21, %18, %0
  %32 = landingpad { i8*, i32 }
          cleanup
  %33 = bitcast i8* %10 to void (%class.Shape*)***
  %34 = load void (%class.Shape*)**, void (%class.Shape*)*** %33, align 8, !tbaa !5
  %35 = getelementptr inbounds void (%class.Shape*)*, void (%class.Shape*)** %34, i64 1
  %36 = load void (%class.Shape*)*, void (%class.Shape*)** %35, align 8
  call void %36(%class.Shape* noundef nonnull align 8 dereferenceable(8) %15) #9
  call void @llvm.lifetime.end.p0i8(i64 16, i8* nonnull %7) #9
  call void @llvm.lifetime.end.p0i8(i64 16, i8* nonnull %3) #9
  resume { i8*, i32 } %32
}

; Function Attrs: argmemonly mustprogress nofree nosync nounwind willreturn
declare void @llvm.lifetime.start.p0i8(i64 immarg, i8* nocapture) #2

declare i32 @__gxx_personality_v0(...)

; Function Attrs: argmemonly mustprogress nofree nosync nounwind willreturn
declare void @llvm.lifetime.end.p0i8(i64 immarg, i8* nocapture) #2

; Function Attrs: nofree nounwind
declare noundef i32 @printf(i8* nocapture noundef readonly, ...) local_unnamed_addr #3

; Function Attrs: nounwind uwtable
define linkonce_odr dso_local void @_ZN5ShapeD2Ev(%class.Shape* noundef nonnull align 8 dereferenceable(8) %0) unnamed_addr #4 comdat align 2 {
  ret void
}

; Function Attrs: inlinehint nounwind uwtable
define linkonce_odr dso_local void @_ZN9RectangleD0Ev(%class.Rectangle* noundef nonnull align 8 dereferenceable(16) %0) unnamed_addr #5 comdat align 2 {
  %2 = bitcast %class.Rectangle* %0 to i8*
  tail call void @_ZdlPv(i8* noundef nonnull %2) #11
  ret void
}

; Function Attrs: mustprogress nounwind uwtable
define linkonce_odr dso_local noundef i32 @_ZNK9Rectangle4areaEv(%class.Rectangle* noundef nonnull align 8 dereferenceable(16) %0) unnamed_addr #6 comdat align 2 {
  %2 = getelementptr inbounds %class.Rectangle, %class.Rectangle* %0, i64 0, i32 1
  %3 = load i32, i32* %2, align 8, !tbaa !8
  %4 = getelementptr inbounds %class.Rectangle, %class.Rectangle* %0, i64 0, i32 2
  %5 = load i32, i32* %4, align 4, !tbaa !12
  %6 = mul nsw i32 %5, %3
  ret i32 %6
}

; Function Attrs: mustprogress nounwind uwtable
define linkonce_odr dso_local noundef i32 @_ZNK9Rectangle9perimeterEv(%class.Rectangle* noundef nonnull align 8 dereferenceable(16) %0) unnamed_addr #6 comdat align 2 {
  %2 = getelementptr inbounds %class.Rectangle, %class.Rectangle* %0, i64 0, i32 1
  %3 = load i32, i32* %2, align 8, !tbaa !8
  %4 = getelementptr inbounds %class.Rectangle, %class.Rectangle* %0, i64 0, i32 2
  %5 = load i32, i32* %4, align 4, !tbaa !12
  %6 = add nsw i32 %5, %3
  %7 = shl nsw i32 %6, 1
  ret i32 %7
}

; Function Attrs: nobuiltin nounwind
declare void @_ZdlPv(i8* noundef) local_unnamed_addr #7

; Function Attrs: inlinehint nounwind uwtable
define linkonce_odr dso_local void @_ZN6SquareD0Ev(%class.Square* noundef nonnull align 8 dereferenceable(16) %0) unnamed_addr #5 comdat align 2 {
  %2 = bitcast %class.Square* %0 to i8*
  tail call void @_ZdlPv(i8* noundef nonnull %2) #11
  ret void
}

; Function Attrs: mustprogress nounwind uwtable
define linkonce_odr dso_local noundef i32 @_ZNK6Square4areaEv(%class.Square* noundef nonnull align 8 dereferenceable(16) %0) unnamed_addr #6 comdat align 2 {
  %2 = getelementptr inbounds %class.Square, %class.Square* %0, i64 0, i32 1
  %3 = load i32, i32* %2, align 8, !tbaa !13
  %4 = mul nsw i32 %3, %3
  ret i32 %4
}

; Function Attrs: mustprogress nounwind uwtable
define linkonce_odr dso_local noundef i32 @_ZNK6Square9perimeterEv(%class.Square* noundef nonnull align 8 dereferenceable(16) %0) unnamed_addr #6 comdat align 2 {
  %2 = getelementptr inbounds %class.Square, %class.Square* %0, i64 0, i32 1
  %3 = load i32, i32* %2, align 8, !tbaa !13
  %4 = shl nsw i32 %3, 2
  ret i32 %4
}

; Function Attrs: nobuiltin allocsize(0)
declare noundef nonnull i8* @_Znwm(i64 noundef) local_unnamed_addr #8

attributes #0 = { mustprogress noinline uwtable "frame-pointer"="none" "min-legal-vector-width"="0" "no-trapping-math"="true" "stack-protector-buffer-size"="8" "target-cpu"="x86-64" "target-features"="+cx8,+fxsr,+mmx,+sse,+sse2,+x87" "tune-cpu"="generic" }
attributes #1 = { norecurse uwtable "frame-pointer"="none" "min-legal-vector-width"="0" "no-trapping-math"="true" "stack-protector-buffer-size"="8" "target-cpu"="x86-64" "target-features"="+cx8,+fxsr,+mmx,+sse,+sse2,+x87" "tune-cpu"="generic" }
attributes #2 = { argmemonly mustprogress nofree nosync nounwind willreturn }
attributes #3 = { nofree nounwind "frame-pointer"="none" "no-trapping-math"="true" "stack-protector-buffer-size"="8" "target-cpu"="x86-64" "target-features"="+cx8,+fxsr,+mmx,+sse,+sse2,+x87" "tune-cpu"="generic" }
attributes #4 = { nounwind uwtable "frame-pointer"="none" "min-legal-vector-width"="0" "no-trapping-math"="true" "stack-protector-buffer-size"="8" "target-cpu"="x86-64" "target-features"="+cx8,+fxsr,+mmx,+sse,+sse2,+x87" "tune-cpu"="generic" }
attributes #5 = { inlinehint nounwind uwtable "frame-pointer"="none" "min-legal-vector-width"="0" "no-trapping-math"="true" "stack-protector-buffer-size"="8" "target-cpu"="x86-64" "target-features"="+cx8,+fxsr,+mmx,+sse,+sse2,+x87" "tune-cpu"="generic" }
attributes #6 = { mustprogress nounwind uwtable "frame-pointer"="none" "min-legal-vector-width"="0" "no-trapping-math"="true" "stack-protector-buffer-size"="8" "target-cpu"="x86-64" "target-features"="+cx8,+fxsr,+mmx,+sse,+sse2,+x87" "tune-cpu"="generic" }
attributes #7 = { nobuiltin nounwind "frame-pointer"="none" "no-trapping-math"="true" "stack-protector-buffer-size"="8" "target-cpu"="x86-64" "target-features"="+cx8,+fxsr,+mmx,+sse,+sse2,+x87" "tune-cpu"="generic" }
attributes #8 = { nobuiltin allocsize(0) "frame-pointer"="none" "no-trapping-math"="true" "stack-protector-buffer-size"="8" "target-cpu"="x86-64" "target-features"="+cx8,+fxsr,+mmx,+sse,+sse2,+x87" "tune-cpu"="generic" }
attributes #9 = { nounwind }
attributes #10 = { builtin allocsize(0) }
attributes #11 = { builtin nounwind }

!llvm.module.flags = !{!0, !1, !2, !3}
!llvm.ident = !{!4}

!0 = !{i32 1, !"wchar_size", i32 4}
!1 = !{i32 7, !"PIC Level", i32 2}
!2 = !{i32 7, !"PIE Level", i32 2}
!3 = !{i32 7, !"uwtable", i32 1}
!4 = !{!"Ubuntu clang version 14.0.0-1ubuntu1.1"}
!5 = !{!6, !6, i64 0}
!6 = !{!"vtable pointer", !7, i64 0}
!7 = !{!"Simple C++ TBAA"}
!8 = !{!9, !10, i64 8}
!9 = !{!"_ZTS9Rectangle", !10, i64 8, !10, i64 12}
!10 = !{!"int", !11, i64 0}
!11 = !{!"omnipotent char", !7, i64 0}
!12 = !{!9, !10, i64 12}
!13 = !{!14, !10, i64 8}
!14 = !{!"_ZTS6Square", !10, i64 8}
!15 = !{!16}
!16 = distinct !{!16, !17, !"_ZSt11make_uniqueI9RectangleJiiEENSt9_MakeUniqIT_E15__single_objectEDpOT0_: argument 0"}
!17 = distinct !{!17, !"_ZSt11make_uniqueI9RectangleJiiEENSt9_MakeUniqIT_E15__single_objectEDpOT0_"}
