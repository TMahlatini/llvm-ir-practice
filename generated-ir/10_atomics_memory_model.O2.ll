; ModuleID = '/home/terencem/Desktop/llv-practice/exercises/10_atomics_memory_model.cpp'
source_filename = "/home/terencem/Desktop/llv-practice/exercises/10_atomics_memory_model.cpp"
target datalayout = "e-m:e-p270:32:32-p271:32:32-p272:64:64-i64:64-f80:128-n8:16:32:64-S128"
target triple = "x86_64-pc-linux-gnu"

@ready = dso_local local_unnamed_addr global { i32 } zeroinitializer, align 4
@shared_value = dso_local global { i32 } zeroinitializer, align 4
@.str = private unnamed_addr constant [31 x i8] c"atomic observed=%d updated=%d\0A\00", align 1

; Function Attrs: mustprogress nofree noinline norecurse nounwind uwtable willreturn
define dso_local void @_Z7publishi(i32 noundef %0) local_unnamed_addr #0 personality i32 (...)* @__gxx_personality_v0 {
  store atomic i32 %0, i32* getelementptr inbounds ({ i32 }, { i32 }* @shared_value, i64 0, i32 0) monotonic, align 4
  store atomic i32 1, i32* getelementptr inbounds ({ i32 }, { i32 }* @ready, i64 0, i32 0) release, align 4
  ret void
}

; Function Attrs: mustprogress nofree noinline norecurse nounwind uwtable willreturn
define dso_local noundef i32 @_Z7consumev() local_unnamed_addr #0 {
  %1 = load atomic i32, i32* getelementptr inbounds ({ i32 }, { i32 }* @ready, i64 0, i32 0) acquire, align 4
  %2 = icmp eq i32 %1, 0
  br i1 %2, label %5, label %3

3:                                                ; preds = %0
  %4 = load atomic i32, i32* getelementptr inbounds ({ i32 }, { i32 }* @shared_value, i64 0, i32 0) monotonic, align 4
  br label %5

5:                                                ; preds = %0, %3
  %6 = phi i32 [ %4, %3 ], [ -1, %0 ]
  ret i32 %6
}

; Function Attrs: mustprogress nofree noinline nounwind uwtable
define dso_local noundef i32 @_Z17increment_if_evenv() local_unnamed_addr #1 {
  %1 = load atomic i32, i32* getelementptr inbounds ({ i32 }, { i32 }* @shared_value, i64 0, i32 0) monotonic, align 4
  %2 = and i32 %1, 1
  %3 = icmp eq i32 %2, 0
  br i1 %3, label %4, label %15

4:                                                ; preds = %0, %9
  %5 = phi i32 [ %10, %9 ], [ %1, %0 ]
  %6 = add nuw nsw i32 %5, 1
  %7 = cmpxchg weak i32* getelementptr inbounds ({ i32 }, { i32 }* @shared_value, i64 0, i32 0), i32 %5, i32 %6 acq_rel monotonic, align 4
  %8 = extractvalue { i32, i1 } %7, 1
  br i1 %8, label %15, label %9

9:                                                ; preds = %4
  %10 = extractvalue { i32, i1 } %7, 0
  %11 = and i32 %10, 1
  %12 = icmp eq i32 %11, 0
  br i1 %12, label %4, label %13, !llvm.loop !5

13:                                               ; preds = %9
  %14 = extractvalue { i32, i1 } %7, 0
  br label %15

15:                                               ; preds = %4, %13, %0
  %16 = phi i32 [ %1, %0 ], [ %14, %13 ], [ %6, %4 ]
  ret i32 %16
}

; Function Attrs: mustprogress nofree norecurse nounwind uwtable
define dso_local noundef i32 @main() local_unnamed_addr #2 {
  tail call void @_Z7publishi(i32 noundef 40)
  %1 = tail call noundef i32 @_Z7consumev()
  %2 = tail call noundef i32 @_Z17increment_if_evenv()
  %3 = tail call i32 (i8*, ...) @printf(i8* noundef nonnull dereferenceable(1) getelementptr inbounds ([31 x i8], [31 x i8]* @.str, i64 0, i64 0), i32 noundef %1, i32 noundef %2)
  ret i32 0
}

; Function Attrs: nofree nounwind
declare noundef i32 @printf(i8* nocapture noundef readonly, ...) local_unnamed_addr #3

declare i32 @__gxx_personality_v0(...)

attributes #0 = { mustprogress nofree noinline norecurse nounwind uwtable willreturn "frame-pointer"="none" "min-legal-vector-width"="0" "no-trapping-math"="true" "stack-protector-buffer-size"="8" "target-cpu"="x86-64" "target-features"="+cx8,+fxsr,+mmx,+sse,+sse2,+x87" "tune-cpu"="generic" }
attributes #1 = { mustprogress nofree noinline nounwind uwtable "frame-pointer"="none" "min-legal-vector-width"="0" "no-trapping-math"="true" "stack-protector-buffer-size"="8" "target-cpu"="x86-64" "target-features"="+cx8,+fxsr,+mmx,+sse,+sse2,+x87" "tune-cpu"="generic" }
attributes #2 = { mustprogress nofree norecurse nounwind uwtable "frame-pointer"="none" "min-legal-vector-width"="0" "no-trapping-math"="true" "stack-protector-buffer-size"="8" "target-cpu"="x86-64" "target-features"="+cx8,+fxsr,+mmx,+sse,+sse2,+x87" "tune-cpu"="generic" }
attributes #3 = { nofree nounwind "frame-pointer"="none" "no-trapping-math"="true" "stack-protector-buffer-size"="8" "target-cpu"="x86-64" "target-features"="+cx8,+fxsr,+mmx,+sse,+sse2,+x87" "tune-cpu"="generic" }

!llvm.module.flags = !{!0, !1, !2, !3}
!llvm.ident = !{!4}

!0 = !{i32 1, !"wchar_size", i32 4}
!1 = !{i32 7, !"PIC Level", i32 2}
!2 = !{i32 7, !"PIE Level", i32 2}
!3 = !{i32 7, !"uwtable", i32 1}
!4 = !{!"Ubuntu clang version 14.0.0-1ubuntu1.1"}
!5 = distinct !{!5, !6}
!6 = !{!"llvm.loop.mustprogress"}
