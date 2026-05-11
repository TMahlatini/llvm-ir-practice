; ModuleID = 'exercises/01_scalars_and_calls.cpp'
source_filename = "exercises/01_scalars_and_calls.cpp"
target datalayout = "e-m:e-p270:32:32-p271:32:32-p272:64:64-i64:64-f80:128-n8:16:32:64-S128"
target triple = "x86_64-pc-linux-gnu"

@global_sink = dso_local global i32 0, align 4
@.str = private unnamed_addr constant [41 x i8] c"sum=%d mixed=%lld floating=%.2f sink=%d\0A\00", align 1

; Function Attrs: mustprogress noinline nounwind optnone uwtable
define dso_local i32 @add_i32(i32 noundef %0, i32 noundef %1) #0 {
  %3 = alloca i32, align 4
  %4 = alloca i32, align 4
  store i32 %0, i32* %3, align 4
  store i32 %1, i32* %4, align 4
  %5 = load i32, i32* %3, align 4
  %6 = load i32, i32* %4, align 4
  %7 = add nsw i32 %5, %6
  ret i32 %7
}

; Function Attrs: mustprogress noinline nounwind optnone uwtable
define dso_local noundef i64 @_Z9widen_mixih(i32 noundef %0, i8 noundef zeroext %1) #0 {
  %3 = alloca i32, align 4
  %4 = alloca i8, align 1
  %5 = alloca i64, align 8
  %6 = alloca i64, align 8
  store i32 %0, i32* %3, align 4
  store i8 %1, i8* %4, align 1
  %7 = load i32, i32* %3, align 4
  %8 = sext i32 %7 to i64
  store i64 %8, i64* %5, align 8
  %9 = load i8, i8* %4, align 1
  %10 = zext i8 %9 to i64
  %11 = mul nsw i64 %10, 17
  store i64 %11, i64* %6, align 8
  %12 = load i64, i64* %5, align 8
  %13 = shl i64 %12, 2
  %14 = load i64, i64* %6, align 8
  %15 = add nsw i64 %13, %14
  ret i64 %15
}

; Function Attrs: mustprogress noinline nounwind optnone uwtable
define dso_local noundef double @_Z16arithmetic_chaindd(double noundef %0, double noundef %1) #0 {
  %3 = alloca double, align 8
  %4 = alloca double, align 8
  %5 = alloca double, align 8
  %6 = alloca double, align 8
  store double %0, double* %3, align 8
  store double %1, double* %4, align 8
  %7 = load double, double* %3, align 8
  %8 = load double, double* %4, align 8
  %9 = fmul double %7, %8
  store double %9, double* %5, align 8
  %10 = load double, double* %5, align 8
  %11 = fdiv double %10, 3.000000e+00
  store double %11, double* %6, align 8
  %12 = load double, double* %6, align 8
  %13 = fadd double %12, 1.500000e+00
  ret double %13
}

; Function Attrs: mustprogress noinline norecurse optnone uwtable
define dso_local noundef i32 @main() #1 {
  %1 = alloca i32, align 4
  %2 = alloca i64, align 8
  %3 = alloca double, align 8
  %4 = call i32 @add_i32(i32 noundef 20, i32 noundef 22)
  store i32 %4, i32* %1, align 4
  %5 = load i32, i32* %1, align 4
  %6 = call noundef i64 @_Z9widen_mixih(i32 noundef %5, i8 noundef zeroext 3)
  store i64 %6, i64* %2, align 8
  %7 = call noundef double @_Z16arithmetic_chaindd(double noundef 2.000000e+00, double noundef 9.000000e+00)
  store double %7, double* %3, align 8
  %8 = load i64, i64* %2, align 8
  %9 = load double, double* %3, align 8
  %10 = fptosi double %9 to i32
  %11 = sext i32 %10 to i64
  %12 = add nsw i64 %8, %11
  %13 = trunc i64 %12 to i32
  store volatile i32 %13, i32* @global_sink, align 4
  %14 = load i32, i32* %1, align 4
  %15 = load i64, i64* %2, align 8
  %16 = load double, double* %3, align 8
  %17 = load volatile i32, i32* @global_sink, align 4
  %18 = call i32 (i8*, ...) @printf(i8* noundef getelementptr inbounds ([41 x i8], [41 x i8]* @.str, i64 0, i64 0), i32 noundef %14, i64 noundef %15, double noundef %16, i32 noundef %17)
  ret i32 0
}

declare i32 @printf(i8* noundef, ...) #2

attributes #0 = { mustprogress noinline nounwind optnone uwtable "frame-pointer"="all" "min-legal-vector-width"="0" "no-trapping-math"="true" "stack-protector-buffer-size"="8" "target-cpu"="x86-64" "target-features"="+cx8,+fxsr,+mmx,+sse,+sse2,+x87" "tune-cpu"="generic" }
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
