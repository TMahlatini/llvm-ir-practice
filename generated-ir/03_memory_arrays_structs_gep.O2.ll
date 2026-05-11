; ModuleID = '/home/terencem/Desktop/llv-practice/exercises/03_memory_arrays_structs_gep.cpp'
source_filename = "/home/terencem/Desktop/llv-practice/exercises/03_memory_arrays_structs_gep.cpp"
target datalayout = "e-m:e-p270:32:32-p271:32:32-p272:64:64-i64:64-f80:128-n8:16:32:64-S128"
target triple = "x86_64-pc-linux-gnu"

%struct.Rectangle = type { %struct.Point, i32, i32 }
%struct.Point = type { i32, i32 }
%"struct.std::array" = type { [5 x i32] }

@memory_sink = dso_local global i32 0, align 4
@__const.main.rectangle = private unnamed_addr constant %struct.Rectangle { %struct.Point { i32 3, i32 4 }, i32 10, i32 6 }, align 4
@__const.main.values = private unnamed_addr constant %"struct.std::array" { [5 x i32] [i32 1, i32 2, i32 3, i32 4, i32 5] }, align 4
@.str = private unnamed_addr constant [25 x i8] c"memory total=%d sink=%d\0A\00", align 1

; Function Attrs: mustprogress nofree noinline norecurse nosync nounwind uwtable willreturn
define dso_local void @_Z9translateR5Pointii(%struct.Point* nocapture noundef nonnull align 4 dereferenceable(8) %0, i32 noundef %1, i32 noundef %2) local_unnamed_addr #0 {
  %4 = getelementptr inbounds %struct.Point, %struct.Point* %0, i64 0, i32 0
  %5 = load i32, i32* %4, align 4, !tbaa !5
  %6 = add nsw i32 %5, %1
  store i32 %6, i32* %4, align 4, !tbaa !5
  %7 = getelementptr inbounds %struct.Point, %struct.Point* %0, i64 0, i32 1
  %8 = load i32, i32* %7, align 4, !tbaa !10
  %9 = add nsw i32 %8, %2
  store i32 %9, i32* %7, align 4, !tbaa !10
  ret void
}

; Function Attrs: mustprogress nofree noinline norecurse nosync nounwind readonly uwtable willreturn
define dso_local noundef i32 @_Z14rectangle_areaRK9Rectangle(%struct.Rectangle* nocapture noundef nonnull readonly align 4 dereferenceable(16) %0) local_unnamed_addr #1 {
  %2 = getelementptr inbounds %struct.Rectangle, %struct.Rectangle* %0, i64 0, i32 1
  %3 = load i32, i32* %2, align 4, !tbaa !11
  %4 = getelementptr inbounds %struct.Rectangle, %struct.Rectangle* %0, i64 0, i32 2
  %5 = load i32, i32* %4, align 4, !tbaa !13
  %6 = mul nsw i32 %5, %3
  ret i32 %6
}

; Function Attrs: mustprogress nofree noinline norecurse nosync nounwind readonly uwtable willreturn
define dso_local noundef i32 @_Z12weighted_sumPKii(i32* nocapture noundef readonly %0, i32 noundef %1) local_unnamed_addr #1 {
  %3 = icmp sgt i32 %1, 0
  br i1 %3, label %4, label %88

4:                                                ; preds = %2
  %5 = zext i32 %1 to i64
  %6 = icmp ult i32 %1, 8
  br i1 %6, label %85, label %7

7:                                                ; preds = %4
  %8 = and i64 %5, 4294967288
  %9 = add nsw i64 %8, -8
  %10 = lshr exact i64 %9, 3
  %11 = add nuw nsw i64 %10, 1
  %12 = and i64 %11, 1
  %13 = icmp eq i64 %9, 0
  br i1 %13, label %58, label %14

14:                                               ; preds = %7
  %15 = and i64 %11, 4611686018427387902
  br label %16

16:                                               ; preds = %16, %14
  %17 = phi i64 [ 0, %14 ], [ %52, %16 ]
  %18 = phi <4 x i64> [ <i64 0, i64 1, i64 2, i64 3>, %14 ], [ %53, %16 ]
  %19 = phi <4 x i32> [ zeroinitializer, %14 ], [ %50, %16 ]
  %20 = phi <4 x i32> [ zeroinitializer, %14 ], [ %51, %16 ]
  %21 = phi i64 [ 0, %14 ], [ %54, %16 ]
  %22 = getelementptr inbounds i32, i32* %0, i64 %17
  %23 = bitcast i32* %22 to <4 x i32>*
  %24 = load <4 x i32>, <4 x i32>* %23, align 4, !tbaa !14
  %25 = getelementptr inbounds i32, i32* %22, i64 4
  %26 = bitcast i32* %25 to <4 x i32>*
  %27 = load <4 x i32>, <4 x i32>* %26, align 4, !tbaa !14
  %28 = trunc <4 x i64> %18 to <4 x i32>
  %29 = add <4 x i32> %28, <i32 1, i32 1, i32 1, i32 1>
  %30 = trunc <4 x i64> %18 to <4 x i32>
  %31 = add <4 x i32> %30, <i32 5, i32 5, i32 5, i32 5>
  %32 = mul nsw <4 x i32> %24, %29
  %33 = mul nsw <4 x i32> %27, %31
  %34 = add <4 x i32> %32, %19
  %35 = add <4 x i32> %33, %20
  %36 = or i64 %17, 8
  %37 = add <4 x i64> %18, <i64 8, i64 8, i64 8, i64 8>
  %38 = getelementptr inbounds i32, i32* %0, i64 %36
  %39 = bitcast i32* %38 to <4 x i32>*
  %40 = load <4 x i32>, <4 x i32>* %39, align 4, !tbaa !14
  %41 = getelementptr inbounds i32, i32* %38, i64 4
  %42 = bitcast i32* %41 to <4 x i32>*
  %43 = load <4 x i32>, <4 x i32>* %42, align 4, !tbaa !14
  %44 = trunc <4 x i64> %37 to <4 x i32>
  %45 = add <4 x i32> %44, <i32 1, i32 1, i32 1, i32 1>
  %46 = trunc <4 x i64> %37 to <4 x i32>
  %47 = add <4 x i32> %46, <i32 5, i32 5, i32 5, i32 5>
  %48 = mul nsw <4 x i32> %40, %45
  %49 = mul nsw <4 x i32> %43, %47
  %50 = add <4 x i32> %48, %34
  %51 = add <4 x i32> %49, %35
  %52 = add nuw i64 %17, 16
  %53 = add <4 x i64> %18, <i64 16, i64 16, i64 16, i64 16>
  %54 = add i64 %21, 2
  %55 = icmp eq i64 %54, %15
  br i1 %55, label %56, label %16, !llvm.loop !15

56:                                               ; preds = %16
  %57 = trunc <4 x i64> %53 to <4 x i32>
  br label %58

58:                                               ; preds = %56, %7
  %59 = phi <4 x i32> [ undef, %7 ], [ %50, %56 ]
  %60 = phi <4 x i32> [ undef, %7 ], [ %51, %56 ]
  %61 = phi i64 [ 0, %7 ], [ %52, %56 ]
  %62 = phi <4 x i32> [ <i32 0, i32 1, i32 2, i32 3>, %7 ], [ %57, %56 ]
  %63 = phi <4 x i32> [ zeroinitializer, %7 ], [ %50, %56 ]
  %64 = phi <4 x i32> [ zeroinitializer, %7 ], [ %51, %56 ]
  %65 = icmp eq i64 %12, 0
  br i1 %65, label %79, label %66

66:                                               ; preds = %58
  %67 = getelementptr inbounds i32, i32* %0, i64 %61
  %68 = bitcast i32* %67 to <4 x i32>*
  %69 = load <4 x i32>, <4 x i32>* %68, align 4, !tbaa !14
  %70 = getelementptr inbounds i32, i32* %67, i64 4
  %71 = bitcast i32* %70 to <4 x i32>*
  %72 = load <4 x i32>, <4 x i32>* %71, align 4, !tbaa !14
  %73 = add <4 x i32> %62, <i32 1, i32 1, i32 1, i32 1>
  %74 = add <4 x i32> %62, <i32 5, i32 5, i32 5, i32 5>
  %75 = mul nsw <4 x i32> %69, %73
  %76 = mul nsw <4 x i32> %72, %74
  %77 = add <4 x i32> %75, %63
  %78 = add <4 x i32> %76, %64
  br label %79

79:                                               ; preds = %58, %66
  %80 = phi <4 x i32> [ %59, %58 ], [ %77, %66 ]
  %81 = phi <4 x i32> [ %60, %58 ], [ %78, %66 ]
  %82 = add <4 x i32> %81, %80
  %83 = call i32 @llvm.vector.reduce.add.v4i32(<4 x i32> %82)
  %84 = icmp eq i64 %8, %5
  br i1 %84, label %88, label %85

85:                                               ; preds = %4, %79
  %86 = phi i64 [ 0, %4 ], [ %8, %79 ]
  %87 = phi i32 [ 0, %4 ], [ %83, %79 ]
  br label %90

88:                                               ; preds = %90, %79, %2
  %89 = phi i32 [ 0, %2 ], [ %83, %79 ], [ %98, %90 ]
  ret i32 %89

90:                                               ; preds = %85, %90
  %91 = phi i64 [ %95, %90 ], [ %86, %85 ]
  %92 = phi i32 [ %98, %90 ], [ %87, %85 ]
  %93 = getelementptr inbounds i32, i32* %0, i64 %91
  %94 = load i32, i32* %93, align 4, !tbaa !14
  %95 = add nuw nsw i64 %91, 1
  %96 = trunc i64 %95 to i32
  %97 = mul nsw i32 %94, %96
  %98 = add nsw i32 %97, %92
  %99 = icmp eq i64 %95, %5
  br i1 %99, label %88, label %90, !llvm.loop !18
}

; Function Attrs: argmemonly mustprogress nofree nosync nounwind willreturn
declare void @llvm.lifetime.start.p0i8(i64 immarg, i8* nocapture) #2

; Function Attrs: argmemonly mustprogress nofree nosync nounwind willreturn
declare void @llvm.lifetime.end.p0i8(i64 immarg, i8* nocapture) #2

; Function Attrs: mustprogress nofree norecurse nounwind uwtable
define dso_local noundef i32 @main() local_unnamed_addr #3 {
  %1 = alloca %struct.Rectangle, align 4
  %2 = bitcast %struct.Rectangle* %1 to i8*
  call void @llvm.lifetime.start.p0i8(i64 16, i8* nonnull %2) #7
  call void @llvm.memcpy.p0i8.p0i8.i64(i8* noundef nonnull align 4 dereferenceable(16) %2, i8* noundef nonnull align 4 dereferenceable(16) bitcast (%struct.Rectangle* @__const.main.rectangle to i8*), i64 16, i1 false)
  %3 = getelementptr inbounds %struct.Rectangle, %struct.Rectangle* %1, i64 0, i32 0
  call void @_Z9translateR5Pointii(%struct.Point* noundef nonnull align 4 dereferenceable(8) %3, i32 noundef 2, i32 noundef -1)
  %4 = call noundef i32 @_Z14rectangle_areaRK9Rectangle(%struct.Rectangle* noundef nonnull align 4 dereferenceable(16) %1)
  %5 = tail call noundef i32 @_Z12weighted_sumPKii(i32* noundef nonnull getelementptr inbounds (%"struct.std::array", %"struct.std::array"* @__const.main.values, i64 0, i32 0, i64 0), i32 noundef 5)
  %6 = add nsw i32 %5, %4
  %7 = getelementptr inbounds %struct.Rectangle, %struct.Rectangle* %1, i64 0, i32 0, i32 0
  %8 = load i32, i32* %7, align 4, !tbaa !20
  %9 = add nsw i32 %6, %8
  %10 = getelementptr inbounds %struct.Rectangle, %struct.Rectangle* %1, i64 0, i32 0, i32 1
  %11 = load i32, i32* %10, align 4, !tbaa !21
  %12 = add nsw i32 %9, %11
  store volatile i32 %12, i32* @memory_sink, align 4, !tbaa !14
  %13 = load volatile i32, i32* @memory_sink, align 4, !tbaa !14
  %14 = tail call i32 (i8*, ...) @printf(i8* noundef nonnull dereferenceable(1) getelementptr inbounds ([25 x i8], [25 x i8]* @.str, i64 0, i64 0), i32 noundef %6, i32 noundef %13)
  call void @llvm.lifetime.end.p0i8(i64 16, i8* nonnull %2) #7
  ret i32 0
}

; Function Attrs: argmemonly mustprogress nofree nounwind willreturn
declare void @llvm.memcpy.p0i8.p0i8.i64(i8* noalias nocapture writeonly, i8* noalias nocapture readonly, i64, i1 immarg) #4

; Function Attrs: nofree nounwind
declare noundef i32 @printf(i8* nocapture noundef readonly, ...) local_unnamed_addr #5

; Function Attrs: nofree nosync nounwind readnone willreturn
declare i32 @llvm.vector.reduce.add.v4i32(<4 x i32>) #6

attributes #0 = { mustprogress nofree noinline norecurse nosync nounwind uwtable willreturn "frame-pointer"="none" "min-legal-vector-width"="0" "no-trapping-math"="true" "stack-protector-buffer-size"="8" "target-cpu"="x86-64" "target-features"="+cx8,+fxsr,+mmx,+sse,+sse2,+x87" "tune-cpu"="generic" }
attributes #1 = { mustprogress nofree noinline norecurse nosync nounwind readonly uwtable willreturn "frame-pointer"="none" "min-legal-vector-width"="0" "no-trapping-math"="true" "stack-protector-buffer-size"="8" "target-cpu"="x86-64" "target-features"="+cx8,+fxsr,+mmx,+sse,+sse2,+x87" "tune-cpu"="generic" }
attributes #2 = { argmemonly mustprogress nofree nosync nounwind willreturn }
attributes #3 = { mustprogress nofree norecurse nounwind uwtable "frame-pointer"="none" "min-legal-vector-width"="0" "no-trapping-math"="true" "stack-protector-buffer-size"="8" "target-cpu"="x86-64" "target-features"="+cx8,+fxsr,+mmx,+sse,+sse2,+x87" "tune-cpu"="generic" }
attributes #4 = { argmemonly mustprogress nofree nounwind willreturn }
attributes #5 = { nofree nounwind "frame-pointer"="none" "no-trapping-math"="true" "stack-protector-buffer-size"="8" "target-cpu"="x86-64" "target-features"="+cx8,+fxsr,+mmx,+sse,+sse2,+x87" "tune-cpu"="generic" }
attributes #6 = { nofree nosync nounwind readnone willreturn }
attributes #7 = { nounwind }

!llvm.module.flags = !{!0, !1, !2, !3}
!llvm.ident = !{!4}

!0 = !{i32 1, !"wchar_size", i32 4}
!1 = !{i32 7, !"PIC Level", i32 2}
!2 = !{i32 7, !"PIE Level", i32 2}
!3 = !{i32 7, !"uwtable", i32 1}
!4 = !{!"Ubuntu clang version 14.0.0-1ubuntu1.1"}
!5 = !{!6, !7, i64 0}
!6 = !{!"_ZTS5Point", !7, i64 0, !7, i64 4}
!7 = !{!"int", !8, i64 0}
!8 = !{!"omnipotent char", !9, i64 0}
!9 = !{!"Simple C++ TBAA"}
!10 = !{!6, !7, i64 4}
!11 = !{!12, !7, i64 8}
!12 = !{!"_ZTS9Rectangle", !6, i64 0, !7, i64 8, !7, i64 12}
!13 = !{!12, !7, i64 12}
!14 = !{!7, !7, i64 0}
!15 = distinct !{!15, !16, !17}
!16 = !{!"llvm.loop.mustprogress"}
!17 = !{!"llvm.loop.isvectorized", i32 1}
!18 = distinct !{!18, !16, !19, !17}
!19 = !{!"llvm.loop.unroll.runtime.disable"}
!20 = !{!12, !7, i64 0}
!21 = !{!12, !7, i64 4}
