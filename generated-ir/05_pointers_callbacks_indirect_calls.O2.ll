; ModuleID = '/home/terencem/Desktop/llv-practice/exercises/05_pointers_callbacks_indirect_calls.cpp'
source_filename = "/home/terencem/Desktop/llv-practice/exercises/05_pointers_callbacks_indirect_calls.cpp"
target datalayout = "e-m:e-p270:32:32-p271:32:32-p272:64:64-i64:64-f80:128-n8:16:32:64-S128"
target triple = "x86_64-pc-linux-gnu"

@callback_sink = dso_local global i32 0, align 4
@__const._Z8dispatchiii.operations = private unnamed_addr constant [3 x i32 (i32, i32)*] [i32 (i32, i32)* @_Z3addii, i32 (i32, i32)* @_Z8multiplyii, i32 (i32, i32)* @_Z7maximumii], align 16
@.str = private unnamed_addr constant [19 x i8] c"callback total=%d\0A\00", align 1

; Function Attrs: mustprogress nofree norecurse nosync nounwind readnone uwtable willreturn
define dso_local noundef i32 @_Z3addii(i32 noundef %0, i32 noundef %1) #0 {
  %3 = add nsw i32 %1, %0
  ret i32 %3
}

; Function Attrs: mustprogress nofree norecurse nosync nounwind readnone uwtable willreturn
define dso_local noundef i32 @_Z8multiplyii(i32 noundef %0, i32 noundef %1) #0 {
  %3 = mul nsw i32 %1, %0
  ret i32 %3
}

; Function Attrs: mustprogress nofree norecurse nosync nounwind readnone uwtable willreturn
define dso_local noundef i32 @_Z7maximumii(i32 noundef %0, i32 noundef %1) #0 {
  %3 = icmp sgt i32 %0, %1
  %4 = select i1 %3, i32 %0, i32 %1
  ret i32 %4
}

; Function Attrs: mustprogress noinline uwtable
define dso_local noundef i32 @_Z5applyPFiiiEii(i32 (i32, i32)* nocapture noundef readonly %0, i32 noundef %1, i32 noundef %2) local_unnamed_addr #1 {
  %4 = tail call noundef i32 %0(i32 noundef %1, i32 noundef %2)
  ret i32 %4
}

; Function Attrs: mustprogress noinline uwtable
define dso_local noundef i32 @_Z8dispatchiii(i32 noundef %0, i32 noundef %1, i32 noundef %2) local_unnamed_addr #1 {
  %4 = srem i32 %0, 3
  %5 = icmp slt i32 %4, 0
  %6 = add nsw i32 %4, 3
  %7 = select i1 %5, i32 %6, i32 %4
  %8 = zext i32 %7 to i64
  %9 = getelementptr inbounds [3 x i32 (i32, i32)*], [3 x i32 (i32, i32)*]* @__const._Z8dispatchiii.operations, i64 0, i64 %8
  %10 = load i32 (i32, i32)*, i32 (i32, i32)** %9, align 8, !tbaa !5
  %11 = tail call noundef i32 @_Z5applyPFiiiEii(i32 (i32, i32)* noundef %10, i32 noundef %1, i32 noundef %2)
  ret i32 %11
}

; Function Attrs: mustprogress norecurse uwtable
define dso_local noundef i32 @main() local_unnamed_addr #2 {
  %1 = tail call noundef i32 @_Z8dispatchiii(i32 noundef 0, i32 noundef 2, i32 noundef 4)
  %2 = tail call noundef i32 @_Z8dispatchiii(i32 noundef 1, i32 noundef 3, i32 noundef 5)
  %3 = add nsw i32 %2, %1
  %4 = tail call noundef i32 @_Z8dispatchiii(i32 noundef 2, i32 noundef 4, i32 noundef 6)
  %5 = add nsw i32 %4, %3
  %6 = tail call noundef i32 @_Z8dispatchiii(i32 noundef 3, i32 noundef 5, i32 noundef 7)
  %7 = add nsw i32 %6, %5
  %8 = tail call noundef i32 @_Z8dispatchiii(i32 noundef 4, i32 noundef 6, i32 noundef 8)
  %9 = add nsw i32 %8, %7
  %10 = tail call noundef i32 @_Z8dispatchiii(i32 noundef 5, i32 noundef 7, i32 noundef 9)
  %11 = add nsw i32 %10, %9
  store volatile i32 %11, i32* @callback_sink, align 4, !tbaa !9
  %12 = tail call i32 (i8*, ...) @printf(i8* noundef nonnull dereferenceable(1) getelementptr inbounds ([19 x i8], [19 x i8]* @.str, i64 0, i64 0), i32 noundef %11)
  ret i32 0
}

; Function Attrs: nofree nounwind
declare noundef i32 @printf(i8* nocapture noundef readonly, ...) local_unnamed_addr #3

attributes #0 = { mustprogress nofree norecurse nosync nounwind readnone uwtable willreturn "frame-pointer"="none" "min-legal-vector-width"="0" "no-trapping-math"="true" "stack-protector-buffer-size"="8" "target-cpu"="x86-64" "target-features"="+cx8,+fxsr,+mmx,+sse,+sse2,+x87" "tune-cpu"="generic" }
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
!6 = !{!"any pointer", !7, i64 0}
!7 = !{!"omnipotent char", !8, i64 0}
!8 = !{!"Simple C++ TBAA"}
!9 = !{!10, !10, i64 0}
!10 = !{!"int", !7, i64 0}
