; ModuleID = '/home/terencem/Desktop/llv-practice/exercises/08_raii_exceptions_cleanup.cpp'
source_filename = "/home/terencem/Desktop/llv-practice/exercises/08_raii_exceptions_cleanup.cpp"
target datalayout = "e-m:e-p270:32:32-p271:32:32-p272:64:64-i64:64-f80:128-n8:16:32:64-S128"
target triple = "x86_64-pc-linux-gnu"

%"class.std::runtime_error" = type { %"class.std::exception", %"struct.std::__cow_string" }
%"class.std::exception" = type { i32 (...)** }
%"struct.std::__cow_string" = type { %union.anon }
%union.anon = type { i8* }

@cleanup_sink = dso_local global i32 0, align 4
@.str = private unnamed_addr constant [17 x i8] c"division by zero\00", align 1
@_ZTISt13runtime_error = external constant i8*
@.str.1 = private unnamed_addr constant [12 x i8] c"caught: %s\0A\00", align 1
@.str.2 = private unnamed_addr constant [36 x i8] c"exceptions ok=%d failed=%d sink=%d\0A\00", align 1

; Function Attrs: noinline uwtable
define dso_local noundef i32 @_Z12risky_divideii(i32 noundef %0, i32 noundef %1) local_unnamed_addr #0 personality i8* bitcast (i32 (...)* @__gxx_personality_v0 to i8*) {
  %3 = load volatile i32, i32* @cleanup_sink, align 4, !tbaa !5
  %4 = add nsw i32 %3, %0
  store volatile i32 %4, i32* @cleanup_sink, align 4, !tbaa !5
  %5 = icmp eq i32 %1, 0
  br i1 %5, label %6, label %14

6:                                                ; preds = %2
  %7 = tail call i8* @__cxa_allocate_exception(i64 16) #7
  %8 = bitcast i8* %7 to %"class.std::runtime_error"*
  invoke void @_ZNSt13runtime_errorC1EPKc(%"class.std::runtime_error"* noundef nonnull align 8 dereferenceable(16) %8, i8* noundef getelementptr inbounds ([17 x i8], [17 x i8]* @.str, i64 0, i64 0))
          to label %9 unwind label %10

9:                                                ; preds = %6
  invoke void @__cxa_throw(i8* %7, i8* bitcast (i8** @_ZTISt13runtime_error to i8*), i8* bitcast (void (%"class.std::runtime_error"*)* @_ZNSt13runtime_errorD1Ev to i8*)) #8
          to label %22 unwind label %12

10:                                               ; preds = %6
  %11 = landingpad { i8*, i32 }
          cleanup
  tail call void @__cxa_free_exception(i8* %7) #7
  br label %18

12:                                               ; preds = %9
  %13 = landingpad { i8*, i32 }
          cleanup
  br label %18

14:                                               ; preds = %2
  %15 = sdiv i32 %0, %1
  %16 = load volatile i32, i32* @cleanup_sink, align 4, !tbaa !5
  %17 = sub nsw i32 %16, %0
  store volatile i32 %17, i32* @cleanup_sink, align 4, !tbaa !5
  ret i32 %15

18:                                               ; preds = %12, %10
  %19 = phi { i8*, i32 } [ %13, %12 ], [ %11, %10 ]
  %20 = load volatile i32, i32* @cleanup_sink, align 4, !tbaa !5
  %21 = sub nsw i32 %20, %0
  store volatile i32 %21, i32* @cleanup_sink, align 4, !tbaa !5
  resume { i8*, i32 } %19

22:                                               ; preds = %9
  unreachable
}

declare i8* @__cxa_allocate_exception(i64) local_unnamed_addr

declare void @_ZNSt13runtime_errorC1EPKc(%"class.std::runtime_error"* noundef nonnull align 8 dereferenceable(16), i8* noundef) unnamed_addr #1

declare i32 @__gxx_personality_v0(...)

declare void @__cxa_free_exception(i8*) local_unnamed_addr

; Function Attrs: nounwind
declare void @_ZNSt13runtime_errorD1Ev(%"class.std::runtime_error"* noundef nonnull align 8 dereferenceable(16)) unnamed_addr #2

declare void @__cxa_throw(i8*, i8*, i8*) local_unnamed_addr

; Function Attrs: mustprogress noinline uwtable
define dso_local noundef i32 @_Z12guarded_callii(i32 noundef %0, i32 noundef %1) local_unnamed_addr #3 personality i8* bitcast (i32 (...)* @__gxx_personality_v0 to i8*) {
  %3 = invoke noundef i32 @_Z12risky_divideii(i32 noundef %0, i32 noundef %1)
          to label %19 unwind label %4

4:                                                ; preds = %2
  %5 = landingpad { i8*, i32 }
          catch i8* bitcast (i8** @_ZTISt13runtime_error to i8*)
  %6 = extractvalue { i8*, i32 } %5, 1
  %7 = tail call i32 @llvm.eh.typeid.for(i8* bitcast (i8** @_ZTISt13runtime_error to i8*)) #7
  %8 = icmp eq i32 %6, %7
  br i1 %8, label %9, label %21

9:                                                ; preds = %4
  %10 = extractvalue { i8*, i32 } %5, 0
  %11 = tail call i8* @__cxa_begin_catch(i8* %10) #7
  %12 = bitcast i8* %11 to %"class.std::runtime_error"*
  %13 = bitcast i8* %11 to i8* (%"class.std::runtime_error"*)***
  %14 = load i8* (%"class.std::runtime_error"*)**, i8* (%"class.std::runtime_error"*)*** %13, align 8, !tbaa !9
  %15 = getelementptr inbounds i8* (%"class.std::runtime_error"*)*, i8* (%"class.std::runtime_error"*)** %14, i64 2
  %16 = load i8* (%"class.std::runtime_error"*)*, i8* (%"class.std::runtime_error"*)** %15, align 8
  %17 = tail call noundef i8* %16(%"class.std::runtime_error"* noundef nonnull align 8 dereferenceable(16) %12) #7
  %18 = tail call i32 (i8*, ...) @printf(i8* noundef nonnull dereferenceable(1) getelementptr inbounds ([12 x i8], [12 x i8]* @.str.1, i64 0, i64 0), i8* noundef %17)
  tail call void @__cxa_end_catch()
  br label %19

19:                                               ; preds = %2, %9
  %20 = phi i32 [ -1, %9 ], [ %3, %2 ]
  ret i32 %20

21:                                               ; preds = %4
  resume { i8*, i32 } %5
}

; Function Attrs: nofree nosync nounwind readnone
declare i32 @llvm.eh.typeid.for(i8*) #4

declare i8* @__cxa_begin_catch(i8*) local_unnamed_addr

; Function Attrs: nofree nounwind
declare noundef i32 @printf(i8* nocapture noundef readonly, ...) local_unnamed_addr #5

declare void @__cxa_end_catch() local_unnamed_addr

; Function Attrs: mustprogress norecurse uwtable
define dso_local noundef i32 @main() local_unnamed_addr #6 {
  %1 = tail call noundef i32 @_Z12guarded_callii(i32 noundef 84, i32 noundef 7)
  %2 = tail call noundef i32 @_Z12guarded_callii(i32 noundef 10, i32 noundef 0)
  %3 = load volatile i32, i32* @cleanup_sink, align 4, !tbaa !5
  %4 = tail call i32 (i8*, ...) @printf(i8* noundef nonnull dereferenceable(1) getelementptr inbounds ([36 x i8], [36 x i8]* @.str.2, i64 0, i64 0), i32 noundef %1, i32 noundef %2, i32 noundef %3)
  ret i32 0
}

attributes #0 = { noinline uwtable "frame-pointer"="none" "min-legal-vector-width"="0" "no-trapping-math"="true" "stack-protector-buffer-size"="8" "target-cpu"="x86-64" "target-features"="+cx8,+fxsr,+mmx,+sse,+sse2,+x87" "tune-cpu"="generic" }
attributes #1 = { "frame-pointer"="none" "no-trapping-math"="true" "stack-protector-buffer-size"="8" "target-cpu"="x86-64" "target-features"="+cx8,+fxsr,+mmx,+sse,+sse2,+x87" "tune-cpu"="generic" }
attributes #2 = { nounwind "frame-pointer"="none" "no-trapping-math"="true" "stack-protector-buffer-size"="8" "target-cpu"="x86-64" "target-features"="+cx8,+fxsr,+mmx,+sse,+sse2,+x87" "tune-cpu"="generic" }
attributes #3 = { mustprogress noinline uwtable "frame-pointer"="none" "min-legal-vector-width"="0" "no-trapping-math"="true" "stack-protector-buffer-size"="8" "target-cpu"="x86-64" "target-features"="+cx8,+fxsr,+mmx,+sse,+sse2,+x87" "tune-cpu"="generic" }
attributes #4 = { nofree nosync nounwind readnone }
attributes #5 = { nofree nounwind "frame-pointer"="none" "no-trapping-math"="true" "stack-protector-buffer-size"="8" "target-cpu"="x86-64" "target-features"="+cx8,+fxsr,+mmx,+sse,+sse2,+x87" "tune-cpu"="generic" }
attributes #6 = { mustprogress norecurse uwtable "frame-pointer"="none" "min-legal-vector-width"="0" "no-trapping-math"="true" "stack-protector-buffer-size"="8" "target-cpu"="x86-64" "target-features"="+cx8,+fxsr,+mmx,+sse,+sse2,+x87" "tune-cpu"="generic" }
attributes #7 = { nounwind }
attributes #8 = { noreturn }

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
!9 = !{!10, !10, i64 0}
!10 = !{!"vtable pointer", !8, i64 0}
