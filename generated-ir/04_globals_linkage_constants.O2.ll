; ModuleID = '/home/terencem/Desktop/llv-practice/exercises/04_globals_linkage_constants.cpp'
source_filename = "/home/terencem/Desktop/llv-practice/exercises/04_globals_linkage_constants.cpp"
target datalayout = "e-m:e-p270:32:32-p271:32:32-p272:64:64-i64:64-f80:128-n8:16:32:64-S128"
target triple = "x86_64-pc-linux-gnu"

@exported_counter = dso_local local_unnamed_addr global i32 7, align 4
@_ZN12_GLOBAL__N_112lookup_tableE = internal unnamed_addr constant [4 x i32] [i32 3, i32 5, i32 8, i32 13], align 16
@_ZN12_GLOBAL__N_116internal_counterE = internal unnamed_addr global i32 11, align 4
@_ZN12_GLOBAL__N_114thread_counterE = internal thread_local unnamed_addr global i32 19, align 4
@.str = private unnamed_addr constant [29 x i8] c"global total=%d exported=%d\0A\00", align 1

; Function Attrs: mustprogress uwtable
define weak dso_local noundef i32 @_Z20weak_extension_pointi(i32 noundef %0) local_unnamed_addr #0 {
  %2 = add nsw i32 %0, 1
  ret i32 %2
}

; Function Attrs: mustprogress noinline uwtable
define dso_local i32 @read_global_state(i32 noundef %0) local_unnamed_addr #1 {
  %2 = srem i32 %0, 4
  %3 = icmp slt i32 %2, 0
  %4 = add nsw i32 %2, 4
  %5 = select i1 %3, i32 %4, i32 %2
  %6 = zext i32 %5 to i64
  %7 = getelementptr inbounds [4 x i32], [4 x i32]* @_ZN12_GLOBAL__N_112lookup_tableE, i64 0, i64 %6
  %8 = load i32, i32* %7, align 4, !tbaa !5
  %9 = load i32, i32* @_ZN12_GLOBAL__N_116internal_counterE, align 4, !tbaa !5
  %10 = add nsw i32 %9, %8
  store i32 %10, i32* @_ZN12_GLOBAL__N_116internal_counterE, align 4, !tbaa !5
  %11 = load i32, i32* @_ZN12_GLOBAL__N_114thread_counterE, align 4, !tbaa !5
  %12 = add nsw i32 %11, %5
  store i32 %12, i32* @_ZN12_GLOBAL__N_114thread_counterE, align 4, !tbaa !5
  %13 = tail call noundef i32 @_Z20weak_extension_pointi(i32 noundef %5)
  %14 = load i32, i32* @exported_counter, align 4, !tbaa !5
  %15 = add nsw i32 %14, %13
  store i32 %15, i32* @exported_counter, align 4, !tbaa !5
  %16 = load i32, i32* @_ZN12_GLOBAL__N_116internal_counterE, align 4, !tbaa !5
  %17 = add nsw i32 %16, %15
  %18 = load i32, i32* @_ZN12_GLOBAL__N_114thread_counterE, align 4, !tbaa !5
  %19 = add nsw i32 %17, %18
  ret i32 %19
}

; Function Attrs: mustprogress norecurse uwtable
define dso_local noundef i32 @main() local_unnamed_addr #2 {
  %1 = tail call i32 @read_global_state(i32 noundef -3)
  %2 = tail call i32 @read_global_state(i32 noundef -2)
  %3 = add nsw i32 %2, %1
  %4 = tail call i32 @read_global_state(i32 noundef -1)
  %5 = add nsw i32 %4, %3
  %6 = tail call i32 @read_global_state(i32 noundef 0)
  %7 = add nsw i32 %6, %5
  %8 = tail call i32 @read_global_state(i32 noundef 1)
  %9 = add nsw i32 %8, %7
  %10 = tail call i32 @read_global_state(i32 noundef 2)
  %11 = add nsw i32 %10, %9
  %12 = tail call i32 @read_global_state(i32 noundef 3)
  %13 = add nsw i32 %12, %11
  %14 = load i32, i32* @exported_counter, align 4, !tbaa !5
  %15 = tail call i32 (i8*, ...) @printf(i8* noundef nonnull dereferenceable(1) getelementptr inbounds ([29 x i8], [29 x i8]* @.str, i64 0, i64 0), i32 noundef %13, i32 noundef %14)
  ret i32 0
}

; Function Attrs: nofree nounwind
declare noundef i32 @printf(i8* nocapture noundef readonly, ...) local_unnamed_addr #3

attributes #0 = { mustprogress uwtable "frame-pointer"="none" "min-legal-vector-width"="0" "no-trapping-math"="true" "stack-protector-buffer-size"="8" "target-cpu"="x86-64" "target-features"="+cx8,+fxsr,+mmx,+sse,+sse2,+x87" "tune-cpu"="generic" }
attributes #1 = { mustprogress noinline uwtable "frame-pointer"="none" "min-legal-vector-width"="0" "no-trapping-math"="true" "stack-protector-buffer-size"="8" "target-cpu"="x86-64" "target-features"="+cx8,+fxsr,+mmx,+sse,+sse2,+x87" "tune-cpu"="generic" }
attributes #2 = { mustprogress norecurse uwtable "frame-pointer"="none" "min-legal-vector-width"="0" "no-trapping-math"="true" "stack-protector-buffer-size"="8" "target-cpu"="x86-64" "target-features"="+cx8,+fxsr,+mmx,+sse,+sse2,+x87" "tune-cpu"="generic" }
attributes #3 = { nofree nounwind "frame-pointer"="none" "no-trapping-math"="true" "stack-protector-buffer-size"="8" "target-cpu"="x86-64" "target-features"="+cx8,+fxsr,+mmx,+sse,+sse2,+x87" "tune-cpu"="generic" }

!llvm.module.flags = !{!0, !1, !2, !3}
!llvm.ident = !{!4}

!0 = !{i32 1, !"wchar_size", i32 4}
!1 = !{i32 7, !"PIC Level", i32 2}
!2 = !{i32 7, !"PIE Level", i32 2}
!3 = !{i32 7, !"uwtable", i32 1}
!4 = !{!"Ubuntu clang version 14.0.0-1ubuntu1.1"}
!5 = !{!6, !6, i64 0}
!6 = !{!"int", !7, i64 0}
!7 = !{!"omnipotent char", !8, i64 0}
!8 = !{!"Simple C++ TBAA"}
