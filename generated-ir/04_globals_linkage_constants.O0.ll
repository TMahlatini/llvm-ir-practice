; ModuleID = '/home/terencem/Desktop/llv-practice/exercises/04_globals_linkage_constants.cpp'
source_filename = "/home/terencem/Desktop/llv-practice/exercises/04_globals_linkage_constants.cpp"
target datalayout = "e-m:e-p270:32:32-p271:32:32-p272:64:64-i64:64-f80:128-n8:16:32:64-S128"
target triple = "x86_64-pc-linux-gnu"

@exported_counter = dso_local global i32 7, align 4
@_ZN12_GLOBAL__N_112lookup_tableE = internal constant [4 x i32] [i32 3, i32 5, i32 8, i32 13], align 16
@_ZN12_GLOBAL__N_116internal_counterE = internal global i32 11, align 4
@_ZN12_GLOBAL__N_114thread_counterE = internal thread_local global i32 19, align 4
@.str = private unnamed_addr constant [29 x i8] c"global total=%d exported=%d\0A\00", align 1

; Function Attrs: mustprogress noinline optnone uwtable
define weak dso_local noundef i32 @_Z20weak_extension_pointi(i32 noundef %0) #0 {
  %2 = alloca i32, align 4
  store i32 %0, i32* %2, align 4
  %3 = load i32, i32* %2, align 4
  %4 = add nsw i32 %3, 1
  ret i32 %4
}

; Function Attrs: mustprogress noinline optnone uwtable
define dso_local i32 @read_global_state(i32 noundef %0) #0 {
  %2 = alloca i32, align 4
  %3 = alloca i32, align 4
  store i32 %0, i32* %2, align 4
  %4 = load i32, i32* %2, align 4
  %5 = srem i32 %4, 4
  store i32 %5, i32* %3, align 4
  %6 = load i32, i32* %3, align 4
  %7 = icmp slt i32 %6, 0
  br i1 %7, label %8, label %11

8:                                                ; preds = %1
  %9 = load i32, i32* %3, align 4
  %10 = add nsw i32 %9, 4
  store i32 %10, i32* %3, align 4
  br label %11

11:                                               ; preds = %8, %1
  %12 = load i32, i32* %3, align 4
  %13 = sext i32 %12 to i64
  %14 = getelementptr inbounds [4 x i32], [4 x i32]* @_ZN12_GLOBAL__N_112lookup_tableE, i64 0, i64 %13
  %15 = load i32, i32* %14, align 4
  %16 = load i32, i32* @_ZN12_GLOBAL__N_116internal_counterE, align 4
  %17 = add nsw i32 %16, %15
  store i32 %17, i32* @_ZN12_GLOBAL__N_116internal_counterE, align 4
  %18 = load i32, i32* %3, align 4
  %19 = load i32, i32* @_ZN12_GLOBAL__N_114thread_counterE, align 4
  %20 = add nsw i32 %19, %18
  store i32 %20, i32* @_ZN12_GLOBAL__N_114thread_counterE, align 4
  %21 = load i32, i32* %3, align 4
  %22 = call noundef i32 @_Z20weak_extension_pointi(i32 noundef %21)
  %23 = load i32, i32* @exported_counter, align 4
  %24 = add nsw i32 %23, %22
  store i32 %24, i32* @exported_counter, align 4
  %25 = load i32, i32* @exported_counter, align 4
  %26 = load i32, i32* @_ZN12_GLOBAL__N_116internal_counterE, align 4
  %27 = add nsw i32 %25, %26
  %28 = load i32, i32* @_ZN12_GLOBAL__N_114thread_counterE, align 4
  %29 = add nsw i32 %27, %28
  ret i32 %29
}

; Function Attrs: mustprogress noinline norecurse optnone uwtable
define dso_local noundef i32 @main() #1 {
  %1 = alloca i32, align 4
  %2 = alloca i32, align 4
  %3 = alloca i32, align 4
  store i32 0, i32* %1, align 4
  store i32 0, i32* %2, align 4
  store i32 -3, i32* %3, align 4
  br label %4

4:                                                ; preds = %12, %0
  %5 = load i32, i32* %3, align 4
  %6 = icmp sle i32 %5, 3
  br i1 %6, label %7, label %15

7:                                                ; preds = %4
  %8 = load i32, i32* %3, align 4
  %9 = call i32 @read_global_state(i32 noundef %8)
  %10 = load i32, i32* %2, align 4
  %11 = add nsw i32 %10, %9
  store i32 %11, i32* %2, align 4
  br label %12

12:                                               ; preds = %7
  %13 = load i32, i32* %3, align 4
  %14 = add nsw i32 %13, 1
  store i32 %14, i32* %3, align 4
  br label %4, !llvm.loop !6

15:                                               ; preds = %4
  %16 = load i32, i32* %2, align 4
  %17 = load i32, i32* @exported_counter, align 4
  %18 = call i32 (i8*, ...) @printf(i8* noundef getelementptr inbounds ([29 x i8], [29 x i8]* @.str, i64 0, i64 0), i32 noundef %16, i32 noundef %17)
  %19 = load i32, i32* %1, align 4
  ret i32 %19
}

declare i32 @printf(i8* noundef, ...) #2

attributes #0 = { mustprogress noinline optnone uwtable "frame-pointer"="all" "min-legal-vector-width"="0" "no-trapping-math"="true" "stack-protector-buffer-size"="8" "target-cpu"="x86-64" "target-features"="+cx8,+fxsr,+mmx,+sse,+sse2,+x87" "tune-cpu"="generic" }
attributes #1 = { mustprogress noinline norecurse optnone uwtable "frame-pointer"="all" "min-legal-vector-width"="0" "no-trapping-math"="true" "stack-protector-buffer-size"="8" "target-cpu"="x86-64" "target-features"="+cx8,+fxsr,+mmx,+sse,+sse2,+x87" "tune-cpu"="generic" }
attributes #2 = { "frame-pointer"="all" "no-trapping-math"="true" "stack-protector-buffer-size"="8" "target-cpu"="x86-64" "target-features"="+cx8,+fxsr,+mmx,+sse,+sse2,+x87" "tune-cpu"="generic" }

!llvm.module.flags = !{!0, !1, !2, !3, !4}
!llvm.ident = !{!5}

!0 = !{i32 1, !"wchar_size", i32 4}
!1 = !{i32 7, !"PIC Level", i32 2}
!2 = !{i32 7, !"PIE Level", i32 2}
!3 = !{i32 7, !"uwtable", i32 1}
!4 = !{i32 7, !"frame-pointer", i32 2}
!5 = !{!"Ubuntu clang version 14.0.0-1ubuntu1.1"}
!6 = distinct !{!6, !7}
!7 = !{!"llvm.loop.mustprogress"}
