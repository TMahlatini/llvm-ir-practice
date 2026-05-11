; ModuleID = '/home/terencem/Desktop/llv-practice/exercises/01_scalars_and_calls.cpp'
source_filename = "/home/terencem/Desktop/llv-practice/exercises/01_scalars_and_calls.cpp"
target datalayout = "e-m:e-p270:32:32-p271:32:32-p272:64:64-i64:64-f80:128-n8:16:32:64-S128"
target triple = "x86_64-pc-linux-gnu"

@global_sink = dso_local global i32 0, align 4
@.str = private unnamed_addr constant [41 x i8] c"sum=%d mixed=%lld floating=%.2f sink=%d\0A\00", align 1

; Function Attrs: mustprogress nofree norecurse nosync nounwind readnone uwtable willreturn
define dso_local i32 @add_i32(i32 noundef %0, i32 noundef %1) local_unnamed_addr #0 {
  %3 = add nsw i32 %1, %0
  ret i32 %3
}

; Function Attrs: mustprogress nofree noinline norecurse nosync nounwind readnone uwtable willreturn
define dso_local noundef i64 @_Z9widen_mixih(i32 noundef %0, i8 noundef zeroext %1) local_unnamed_addr #1 {
  %3 = sext i32 %0 to i64
  %4 = zext i8 %1 to i64
  %5 = mul nuw nsw i64 %4, 17
  %6 = shl nsw i64 %3, 2
  %7 = add nsw i64 %5, %6
  ret i64 %7
}

; Function Attrs: mustprogress nofree noinline norecurse nosync nounwind readnone uwtable willreturn
define dso_local noundef double @_Z16arithmetic_chaindd(double noundef %0, double noundef %1) local_unnamed_addr #1 {
  %3 = fmul double %0, %1
  %4 = fdiv double %3, 3.000000e+00
  %5 = fadd double %4, 1.500000e+00
  ret double %5
}

; Function Attrs: mustprogress nofree norecurse nounwind uwtable
define dso_local noundef i32 @main() local_unnamed_addr #2 {
  %1 = tail call noundef i64 @_Z9widen_mixih(i32 noundef 42, i8 noundef zeroext 3)
  %2 = tail call noundef double @_Z16arithmetic_chaindd(double noundef 2.000000e+00, double noundef 9.000000e+00)
  %3 = fptosi double %2 to i32
  %4 = trunc i64 %1 to i32
  %5 = add i32 %3, %4
  store volatile i32 %5, i32* @global_sink, align 4, !tbaa !5
  %6 = load volatile i32, i32* @global_sink, align 4, !tbaa !5
  %7 = tail call i32 (i8*, ...) @printf(i8* noundef nonnull dereferenceable(1) getelementptr inbounds ([41 x i8], [41 x i8]* @.str, i64 0, i64 0), i32 noundef 42, i64 noundef %1, double noundef %2, i32 noundef %6)
  ret i32 0
}

; Function Attrs: nofree nounwind
declare noundef i32 @printf(i8* nocapture noundef readonly, ...) local_unnamed_addr #3

attributes #0 = { mustprogress nofree norecurse nosync nounwind readnone uwtable willreturn "frame-pointer"="none" "min-legal-vector-width"="0" "no-trapping-math"="true" "stack-protector-buffer-size"="8" "target-cpu"="x86-64" "target-features"="+cx8,+fxsr,+mmx,+sse,+sse2,+x87" "tune-cpu"="generic" }
attributes #1 = { mustprogress nofree noinline norecurse nosync nounwind readnone uwtable willreturn "frame-pointer"="none" "min-legal-vector-width"="0" "no-trapping-math"="true" "stack-protector-buffer-size"="8" "target-cpu"="x86-64" "target-features"="+cx8,+fxsr,+mmx,+sse,+sse2,+x87" "tune-cpu"="generic" }
attributes #2 = { mustprogress nofree norecurse nounwind uwtable "frame-pointer"="none" "min-legal-vector-width"="0" "no-trapping-math"="true" "stack-protector-buffer-size"="8" "target-cpu"="x86-64" "target-features"="+cx8,+fxsr,+mmx,+sse,+sse2,+x87" "tune-cpu"="generic" }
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
