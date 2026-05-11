; ModuleID = '/home/terencem/Desktop/llv-practice/exercises/02_branches_loops_phi.cpp'
source_filename = "/home/terencem/Desktop/llv-practice/exercises/02_branches_loops_phi.cpp"
target datalayout = "e-m:e-p270:32:32-p271:32:32-p272:64:64-i64:64-f80:128-n8:16:32:64-S128"
target triple = "x86_64-pc-linux-gnu"

@branch_sink = dso_local global i32 0, align 4
@.str = private unnamed_addr constant [17 x i8] c"branch total=%d\0A\00", align 1
@switch.table._Z12switch_scorec = private unnamed_addr constant [4 x i32] [i32 100, i32 85, i32 70, i32 60], align 4

; Function Attrs: mustprogress nofree noinline norecurse nosync nounwind readnone uwtable willreturn
define dso_local noundef i32 @_Z8classifyi(i32 noundef %0) local_unnamed_addr #0 {
  %2 = icmp slt i32 %0, 0
  br i1 %2, label %8, label %3

3:                                                ; preds = %1
  %4 = icmp eq i32 %0, 0
  br i1 %4, label %8, label %5

5:                                                ; preds = %3
  %6 = icmp ult i32 %0, 10
  %7 = select i1 %6, i32 1, i32 2
  br label %8

8:                                                ; preds = %3, %1, %5
  %9 = phi i32 [ %7, %5 ], [ -1, %1 ], [ 0, %3 ]
  ret i32 %9
}

; Function Attrs: mustprogress nofree noinline norecurse nosync nounwind readnone uwtable willreturn
define dso_local noundef i32 @_Z13collatz_stepsi(i32 noundef %0) local_unnamed_addr #0 {
  %2 = icmp sgt i32 %0, 1
  br i1 %2, label %3, label %14

3:                                                ; preds = %1, %3
  %4 = phi i32 [ %12, %3 ], [ 0, %1 ]
  %5 = phi i32 [ %11, %3 ], [ %0, %1 ]
  %6 = and i32 %5, 1
  %7 = icmp eq i32 %6, 0
  %8 = lshr i32 %5, 1
  %9 = mul nsw i32 %5, 3
  %10 = add nsw i32 %9, 1
  %11 = select i1 %7, i32 %8, i32 %10
  %12 = add nuw nsw i32 %4, 1
  %13 = icmp sgt i32 %11, 1
  br i1 %13, label %3, label %14, !llvm.loop !5

14:                                               ; preds = %3, %1
  %15 = phi i32 [ 0, %1 ], [ %12, %3 ]
  ret i32 %15
}

; Function Attrs: mustprogress nofree noinline norecurse nosync nounwind readnone uwtable willreturn
define dso_local noundef i32 @_Z12switch_scorec(i8 noundef signext %0) local_unnamed_addr #0 {
  %2 = sext i8 %0 to i32
  %3 = add nsw i32 %2, -65
  %4 = icmp ult i32 %3, 4
  br i1 %4, label %5, label %9

5:                                                ; preds = %1
  %6 = sext i32 %3 to i64
  %7 = getelementptr inbounds [4 x i32], [4 x i32]* @switch.table._Z12switch_scorec, i64 0, i64 %6
  %8 = load i32, i32* %7, align 4
  br label %9

9:                                                ; preds = %1, %5
  %10 = phi i32 [ %8, %5 ], [ 0, %1 ]
  ret i32 %10
}

; Function Attrs: mustprogress nofree norecurse nounwind uwtable
define dso_local noundef i32 @main() local_unnamed_addr #1 {
  %1 = tail call noundef i32 @_Z8classifyi(i32 noundef -2), !range !7
  %2 = tail call noundef i32 @_Z13collatz_stepsi(i32 noundef 11)
  %3 = add nsw i32 %1, %2
  %4 = tail call noundef i32 @_Z8classifyi(i32 noundef 0), !range !7
  %5 = add nsw i32 %4, %3
  %6 = tail call noundef i32 @_Z13collatz_stepsi(i32 noundef 13)
  %7 = add nsw i32 %5, %6
  %8 = tail call noundef i32 @_Z8classifyi(i32 noundef 2), !range !7
  %9 = add nsw i32 %8, %7
  %10 = tail call noundef i32 @_Z13collatz_stepsi(i32 noundef 15)
  %11 = add nsw i32 %9, %10
  %12 = tail call noundef i32 @_Z8classifyi(i32 noundef 4), !range !7
  %13 = add nsw i32 %12, %11
  %14 = tail call noundef i32 @_Z13collatz_stepsi(i32 noundef 17)
  %15 = add nsw i32 %13, %14
  %16 = tail call noundef i32 @_Z8classifyi(i32 noundef 6), !range !7
  %17 = add nsw i32 %16, %15
  %18 = tail call noundef i32 @_Z13collatz_stepsi(i32 noundef 19)
  %19 = add nsw i32 %17, %18
  %20 = tail call noundef i32 @_Z8classifyi(i32 noundef 8), !range !7
  %21 = add nsw i32 %20, %19
  %22 = tail call noundef i32 @_Z13collatz_stepsi(i32 noundef 21)
  %23 = add nsw i32 %21, %22
  %24 = tail call noundef i32 @_Z8classifyi(i32 noundef 10), !range !7
  %25 = add nsw i32 %24, %23
  %26 = tail call noundef i32 @_Z13collatz_stepsi(i32 noundef 23)
  %27 = add nsw i32 %25, %26
  %28 = tail call noundef i32 @_Z8classifyi(i32 noundef 12), !range !7
  %29 = add nsw i32 %28, %27
  %30 = tail call noundef i32 @_Z13collatz_stepsi(i32 noundef 25)
  %31 = add nsw i32 %29, %30
  %32 = tail call noundef i32 @_Z12switch_scorec(i8 noundef signext 66), !range !8
  %33 = add nsw i32 %32, %31
  store volatile i32 %33, i32* @branch_sink, align 4, !tbaa !9
  %34 = tail call i32 (i8*, ...) @printf(i8* noundef nonnull dereferenceable(1) getelementptr inbounds ([17 x i8], [17 x i8]* @.str, i64 0, i64 0), i32 noundef %33)
  ret i32 0
}

; Function Attrs: nofree nounwind
declare noundef i32 @printf(i8* nocapture noundef readonly, ...) local_unnamed_addr #2

attributes #0 = { mustprogress nofree noinline norecurse nosync nounwind readnone uwtable willreturn "frame-pointer"="none" "min-legal-vector-width"="0" "no-trapping-math"="true" "stack-protector-buffer-size"="8" "target-cpu"="x86-64" "target-features"="+cx8,+fxsr,+mmx,+sse,+sse2,+x87" "tune-cpu"="generic" }
attributes #1 = { mustprogress nofree norecurse nounwind uwtable "frame-pointer"="none" "min-legal-vector-width"="0" "no-trapping-math"="true" "stack-protector-buffer-size"="8" "target-cpu"="x86-64" "target-features"="+cx8,+fxsr,+mmx,+sse,+sse2,+x87" "tune-cpu"="generic" }
attributes #2 = { nofree nounwind "frame-pointer"="none" "no-trapping-math"="true" "stack-protector-buffer-size"="8" "target-cpu"="x86-64" "target-features"="+cx8,+fxsr,+mmx,+sse,+sse2,+x87" "tune-cpu"="generic" }

!llvm.module.flags = !{!0, !1, !2, !3}
!llvm.ident = !{!4}

!0 = !{i32 1, !"wchar_size", i32 4}
!1 = !{i32 7, !"PIC Level", i32 2}
!2 = !{i32 7, !"PIE Level", i32 2}
!3 = !{i32 7, !"uwtable", i32 1}
!4 = !{!"Ubuntu clang version 14.0.0-1ubuntu1.1"}
!5 = distinct !{!5, !6}
!6 = !{!"llvm.loop.mustprogress"}
!7 = !{i32 -1, i32 3}
!8 = !{i32 0, i32 101}
!9 = !{!10, !10, i64 0}
!10 = !{!"int", !11, i64 0}
!11 = !{!"omnipotent char", !12, i64 0}
!12 = !{!"Simple C++ TBAA"}
