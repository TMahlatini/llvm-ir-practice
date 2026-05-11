; ModuleID = '/home/terencem/Desktop/llv-practice/exercises/08_raii_exceptions_cleanup.cpp'
source_filename = "/home/terencem/Desktop/llv-practice/exercises/08_raii_exceptions_cleanup.cpp"
target datalayout = "e-m:e-p270:32:32-p271:32:32-p272:64:64-i64:64-f80:128-n8:16:32:64-S128"
target triple = "x86_64-pc-linux-gnu"

%class.ScopeCounter = type { i32 }
%"class.std::runtime_error" = type { %"class.std::exception", %"struct.std::__cow_string" }
%"class.std::exception" = type { i32 (...)** }
%"struct.std::__cow_string" = type { %union.anon }
%union.anon = type { i8* }

$_ZN12ScopeCounterC2Ei = comdat any

$_ZNK12ScopeCounter5valueEv = comdat any

$_ZN12ScopeCounterD2Ev = comdat any

$__clang_call_terminate = comdat any

@cleanup_sink = dso_local global i32 0, align 4
@.str = private unnamed_addr constant [17 x i8] c"division by zero\00", align 1
@_ZTISt13runtime_error = external constant i8*
@.str.1 = private unnamed_addr constant [12 x i8] c"caught: %s\0A\00", align 1
@.str.2 = private unnamed_addr constant [36 x i8] c"exceptions ok=%d failed=%d sink=%d\0A\00", align 1

; Function Attrs: mustprogress noinline optnone uwtable
define dso_local noundef i32 @_Z12risky_divideii(i32 noundef %0, i32 noundef %1) #0 personality i8* bitcast (i32 (...)* @__gxx_personality_v0 to i8*) {
  %3 = alloca i32, align 4
  %4 = alloca i32, align 4
  %5 = alloca %class.ScopeCounter, align 4
  %6 = alloca i8*, align 8
  %7 = alloca i32, align 4
  store i32 %0, i32* %3, align 4
  store i32 %1, i32* %4, align 4
  %8 = load i32, i32* %3, align 4
  call void @_ZN12ScopeCounterC2Ei(%class.ScopeCounter* noundef nonnull align 4 dereferenceable(4) %5, i32 noundef %8)
  %9 = load i32, i32* %4, align 4
  %10 = icmp eq i32 %9, 0
  br i1 %10, label %11, label %23

11:                                               ; preds = %2
  %12 = call i8* @__cxa_allocate_exception(i64 16) #9
  %13 = bitcast i8* %12 to %"class.std::runtime_error"*
  invoke void @_ZNSt13runtime_errorC1EPKc(%"class.std::runtime_error"* noundef nonnull align 8 dereferenceable(16) %13, i8* noundef getelementptr inbounds ([17 x i8], [17 x i8]* @.str, i64 0, i64 0))
          to label %14 unwind label %15

14:                                               ; preds = %11
  invoke void @__cxa_throw(i8* %12, i8* bitcast (i8** @_ZTISt13runtime_error to i8*), i8* bitcast (void (%"class.std::runtime_error"*)* @_ZNSt13runtime_errorD1Ev to i8*)) #10
          to label %34 unwind label %19

15:                                               ; preds = %11
  %16 = landingpad { i8*, i32 }
          cleanup
  %17 = extractvalue { i8*, i32 } %16, 0
  store i8* %17, i8** %6, align 8
  %18 = extractvalue { i8*, i32 } %16, 1
  store i32 %18, i32* %7, align 4
  call void @__cxa_free_exception(i8* %12) #9
  br label %28

19:                                               ; preds = %23, %14
  %20 = landingpad { i8*, i32 }
          cleanup
  %21 = extractvalue { i8*, i32 } %20, 0
  store i8* %21, i8** %6, align 8
  %22 = extractvalue { i8*, i32 } %20, 1
  store i32 %22, i32* %7, align 4
  br label %28

23:                                               ; preds = %2
  %24 = invoke noundef i32 @_ZNK12ScopeCounter5valueEv(%class.ScopeCounter* noundef nonnull align 4 dereferenceable(4) %5)
          to label %25 unwind label %19

25:                                               ; preds = %23
  %26 = load i32, i32* %4, align 4
  %27 = sdiv i32 %24, %26
  call void @_ZN12ScopeCounterD2Ev(%class.ScopeCounter* noundef nonnull align 4 dereferenceable(4) %5) #9
  ret i32 %27

28:                                               ; preds = %19, %15
  call void @_ZN12ScopeCounterD2Ev(%class.ScopeCounter* noundef nonnull align 4 dereferenceable(4) %5) #9
  br label %29

29:                                               ; preds = %28
  %30 = load i8*, i8** %6, align 8
  %31 = load i32, i32* %7, align 4
  %32 = insertvalue { i8*, i32 } undef, i8* %30, 0
  %33 = insertvalue { i8*, i32 } %32, i32 %31, 1
  resume { i8*, i32 } %33

34:                                               ; preds = %14
  unreachable
}

; Function Attrs: noinline nounwind optnone uwtable
define linkonce_odr dso_local void @_ZN12ScopeCounterC2Ei(%class.ScopeCounter* noundef nonnull align 4 dereferenceable(4) %0, i32 noundef %1) unnamed_addr #1 comdat align 2 {
  %3 = alloca %class.ScopeCounter*, align 8
  %4 = alloca i32, align 4
  store %class.ScopeCounter* %0, %class.ScopeCounter** %3, align 8
  store i32 %1, i32* %4, align 4
  %5 = load %class.ScopeCounter*, %class.ScopeCounter** %3, align 8
  %6 = getelementptr inbounds %class.ScopeCounter, %class.ScopeCounter* %5, i32 0, i32 0
  %7 = load i32, i32* %4, align 4
  store i32 %7, i32* %6, align 4
  %8 = getelementptr inbounds %class.ScopeCounter, %class.ScopeCounter* %5, i32 0, i32 0
  %9 = load i32, i32* %8, align 4
  %10 = load volatile i32, i32* @cleanup_sink, align 4
  %11 = add nsw i32 %10, %9
  store volatile i32 %11, i32* @cleanup_sink, align 4
  ret void
}

declare i8* @__cxa_allocate_exception(i64)

declare void @_ZNSt13runtime_errorC1EPKc(%"class.std::runtime_error"* noundef nonnull align 8 dereferenceable(16), i8* noundef) unnamed_addr #2

declare i32 @__gxx_personality_v0(...)

declare void @__cxa_free_exception(i8*)

; Function Attrs: nounwind
declare void @_ZNSt13runtime_errorD1Ev(%"class.std::runtime_error"* noundef nonnull align 8 dereferenceable(16)) unnamed_addr #3

declare void @__cxa_throw(i8*, i8*, i8*)

; Function Attrs: mustprogress noinline nounwind optnone uwtable
define linkonce_odr dso_local noundef i32 @_ZNK12ScopeCounter5valueEv(%class.ScopeCounter* noundef nonnull align 4 dereferenceable(4) %0) #4 comdat align 2 {
  %2 = alloca %class.ScopeCounter*, align 8
  store %class.ScopeCounter* %0, %class.ScopeCounter** %2, align 8
  %3 = load %class.ScopeCounter*, %class.ScopeCounter** %2, align 8
  %4 = getelementptr inbounds %class.ScopeCounter, %class.ScopeCounter* %3, i32 0, i32 0
  %5 = load i32, i32* %4, align 4
  ret i32 %5
}

; Function Attrs: noinline nounwind optnone uwtable
define linkonce_odr dso_local void @_ZN12ScopeCounterD2Ev(%class.ScopeCounter* noundef nonnull align 4 dereferenceable(4) %0) unnamed_addr #1 comdat align 2 {
  %2 = alloca %class.ScopeCounter*, align 8
  store %class.ScopeCounter* %0, %class.ScopeCounter** %2, align 8
  %3 = load %class.ScopeCounter*, %class.ScopeCounter** %2, align 8
  %4 = getelementptr inbounds %class.ScopeCounter, %class.ScopeCounter* %3, i32 0, i32 0
  %5 = load i32, i32* %4, align 4
  %6 = load volatile i32, i32* @cleanup_sink, align 4
  %7 = sub nsw i32 %6, %5
  store volatile i32 %7, i32* @cleanup_sink, align 4
  ret void
}

; Function Attrs: mustprogress noinline optnone uwtable
define dso_local noundef i32 @_Z12guarded_callii(i32 noundef %0, i32 noundef %1) #0 personality i8* bitcast (i32 (...)* @__gxx_personality_v0 to i8*) {
  %3 = alloca i32, align 4
  %4 = alloca i32, align 4
  %5 = alloca i32, align 4
  %6 = alloca i8*, align 8
  %7 = alloca i32, align 4
  %8 = alloca %"class.std::runtime_error"*, align 8
  store i32 %0, i32* %4, align 4
  store i32 %1, i32* %5, align 4
  %9 = load i32, i32* %4, align 4
  %10 = load i32, i32* %5, align 4
  %11 = invoke noundef i32 @_Z12risky_divideii(i32 noundef %9, i32 noundef %10)
          to label %12 unwind label %13

12:                                               ; preds = %2
  store i32 %11, i32* %3, align 4
  br label %39

13:                                               ; preds = %2
  %14 = landingpad { i8*, i32 }
          catch i8* bitcast (i8** @_ZTISt13runtime_error to i8*)
  %15 = extractvalue { i8*, i32 } %14, 0
  store i8* %15, i8** %6, align 8
  %16 = extractvalue { i8*, i32 } %14, 1
  store i32 %16, i32* %7, align 4
  br label %17

17:                                               ; preds = %13
  %18 = load i32, i32* %7, align 4
  %19 = call i32 @llvm.eh.typeid.for(i8* bitcast (i8** @_ZTISt13runtime_error to i8*)) #9
  %20 = icmp eq i32 %18, %19
  br i1 %20, label %21, label %41

21:                                               ; preds = %17
  %22 = load i8*, i8** %6, align 8
  %23 = call i8* @__cxa_begin_catch(i8* %22) #9
  %24 = bitcast i8* %23 to %"class.std::runtime_error"*
  store %"class.std::runtime_error"* %24, %"class.std::runtime_error"** %8, align 8
  %25 = load %"class.std::runtime_error"*, %"class.std::runtime_error"** %8, align 8
  %26 = bitcast %"class.std::runtime_error"* %25 to i8* (%"class.std::runtime_error"*)***
  %27 = load i8* (%"class.std::runtime_error"*)**, i8* (%"class.std::runtime_error"*)*** %26, align 8
  %28 = getelementptr inbounds i8* (%"class.std::runtime_error"*)*, i8* (%"class.std::runtime_error"*)** %27, i64 2
  %29 = load i8* (%"class.std::runtime_error"*)*, i8* (%"class.std::runtime_error"*)** %28, align 8
  %30 = call noundef i8* %29(%"class.std::runtime_error"* noundef nonnull align 8 dereferenceable(16) %25) #9
  %31 = invoke i32 (i8*, ...) @printf(i8* noundef getelementptr inbounds ([12 x i8], [12 x i8]* @.str.1, i64 0, i64 0), i8* noundef %30)
          to label %32 unwind label %33

32:                                               ; preds = %21
  store i32 -1, i32* %3, align 4
  call void @__cxa_end_catch()
  br label %39

33:                                               ; preds = %21
  %34 = landingpad { i8*, i32 }
          cleanup
  %35 = extractvalue { i8*, i32 } %34, 0
  store i8* %35, i8** %6, align 8
  %36 = extractvalue { i8*, i32 } %34, 1
  store i32 %36, i32* %7, align 4
  invoke void @__cxa_end_catch()
          to label %37 unwind label %46

37:                                               ; preds = %33
  br label %41

38:                                               ; No predecessors!
  call void @llvm.trap()
  unreachable

39:                                               ; preds = %32, %12
  %40 = load i32, i32* %3, align 4
  ret i32 %40

41:                                               ; preds = %37, %17
  %42 = load i8*, i8** %6, align 8
  %43 = load i32, i32* %7, align 4
  %44 = insertvalue { i8*, i32 } undef, i8* %42, 0
  %45 = insertvalue { i8*, i32 } %44, i32 %43, 1
  resume { i8*, i32 } %45

46:                                               ; preds = %33
  %47 = landingpad { i8*, i32 }
          catch i8* null
  %48 = extractvalue { i8*, i32 } %47, 0
  call void @__clang_call_terminate(i8* %48) #11
  unreachable
}

; Function Attrs: nounwind readnone
declare i32 @llvm.eh.typeid.for(i8*) #5

declare i8* @__cxa_begin_catch(i8*)

declare i32 @printf(i8* noundef, ...) #2

declare void @__cxa_end_catch()

; Function Attrs: noinline noreturn nounwind
define linkonce_odr hidden void @__clang_call_terminate(i8* %0) #6 comdat {
  %2 = call i8* @__cxa_begin_catch(i8* %0) #9
  call void @_ZSt9terminatev() #11
  unreachable
}

declare void @_ZSt9terminatev()

; Function Attrs: cold noreturn nounwind
declare void @llvm.trap() #7

; Function Attrs: mustprogress noinline norecurse optnone uwtable
define dso_local noundef i32 @main() #8 {
  %1 = alloca i32, align 4
  %2 = alloca i32, align 4
  %3 = call noundef i32 @_Z12guarded_callii(i32 noundef 84, i32 noundef 7)
  store i32 %3, i32* %1, align 4
  %4 = call noundef i32 @_Z12guarded_callii(i32 noundef 10, i32 noundef 0)
  store i32 %4, i32* %2, align 4
  %5 = load i32, i32* %1, align 4
  %6 = load i32, i32* %2, align 4
  %7 = load volatile i32, i32* @cleanup_sink, align 4
  %8 = call i32 (i8*, ...) @printf(i8* noundef getelementptr inbounds ([36 x i8], [36 x i8]* @.str.2, i64 0, i64 0), i32 noundef %5, i32 noundef %6, i32 noundef %7)
  ret i32 0
}

attributes #0 = { mustprogress noinline optnone uwtable "frame-pointer"="all" "min-legal-vector-width"="0" "no-trapping-math"="true" "stack-protector-buffer-size"="8" "target-cpu"="x86-64" "target-features"="+cx8,+fxsr,+mmx,+sse,+sse2,+x87" "tune-cpu"="generic" }
attributes #1 = { noinline nounwind optnone uwtable "frame-pointer"="all" "min-legal-vector-width"="0" "no-trapping-math"="true" "stack-protector-buffer-size"="8" "target-cpu"="x86-64" "target-features"="+cx8,+fxsr,+mmx,+sse,+sse2,+x87" "tune-cpu"="generic" }
attributes #2 = { "frame-pointer"="all" "no-trapping-math"="true" "stack-protector-buffer-size"="8" "target-cpu"="x86-64" "target-features"="+cx8,+fxsr,+mmx,+sse,+sse2,+x87" "tune-cpu"="generic" }
attributes #3 = { nounwind "frame-pointer"="all" "no-trapping-math"="true" "stack-protector-buffer-size"="8" "target-cpu"="x86-64" "target-features"="+cx8,+fxsr,+mmx,+sse,+sse2,+x87" "tune-cpu"="generic" }
attributes #4 = { mustprogress noinline nounwind optnone uwtable "frame-pointer"="all" "min-legal-vector-width"="0" "no-trapping-math"="true" "stack-protector-buffer-size"="8" "target-cpu"="x86-64" "target-features"="+cx8,+fxsr,+mmx,+sse,+sse2,+x87" "tune-cpu"="generic" }
attributes #5 = { nounwind readnone }
attributes #6 = { noinline noreturn nounwind }
attributes #7 = { cold noreturn nounwind }
attributes #8 = { mustprogress noinline norecurse optnone uwtable "frame-pointer"="all" "min-legal-vector-width"="0" "no-trapping-math"="true" "stack-protector-buffer-size"="8" "target-cpu"="x86-64" "target-features"="+cx8,+fxsr,+mmx,+sse,+sse2,+x87" "tune-cpu"="generic" }
attributes #9 = { nounwind }
attributes #10 = { noreturn }
attributes #11 = { noreturn nounwind }

!llvm.module.flags = !{!0, !1, !2, !3, !4}
!llvm.ident = !{!5}

!0 = !{i32 1, !"wchar_size", i32 4}
!1 = !{i32 7, !"PIC Level", i32 2}
!2 = !{i32 7, !"PIE Level", i32 2}
!3 = !{i32 7, !"uwtable", i32 1}
!4 = !{i32 7, !"frame-pointer", i32 2}
!5 = !{!"Ubuntu clang version 14.0.0-1ubuntu1.1"}
