; ModuleID = '/home/terencem/Desktop/llv-practice/exercises/07_templates_lambdas_comdat.cpp'
source_filename = "/home/terencem/Desktop/llv-practice/exercises/07_templates_lambdas_comdat.cpp"
target datalayout = "e-m:e-p270:32:32-p271:32:32-p272:64:64-i64:64-f80:128-n8:16:32:64-S128"
target triple = "x86_64-pc-linux-gnu"

%class.Accumulator = type { i32 }
%class.Accumulator.0 = type { double }
%class.anon = type { i32 }

$_ZN11AccumulatorIiEC2Ei = comdat any

$_ZN11AccumulatorIdEC2Ed = comdat any

$_ZN11AccumulatorIiE3addEi = comdat any

$_Z11clamp_valueIiET_S0_S0_S0_ = comdat any

$_ZN11AccumulatorIdE3addEd = comdat any

$_Z11clamp_valueIdET_S0_S0_S0_ = comdat any

$_ZNK11AccumulatorIiE5totalEv = comdat any

$_ZNK11AccumulatorIdE5totalEv = comdat any

@.str = private unnamed_addr constant [41 x i8] c"template ints=%d doubles=%.2f lambda=%d\0A\00", align 1

; Function Attrs: mustprogress noinline norecurse optnone uwtable
define dso_local noundef i32 @main() #0 {
  %1 = alloca i32, align 4
  %2 = alloca %class.Accumulator, align 4
  %3 = alloca %class.Accumulator.0, align 8
  %4 = alloca i32, align 4
  %5 = alloca i32, align 4
  %6 = alloca i32, align 4
  %7 = alloca %class.anon, align 4
  store i32 0, i32* %1, align 4
  call void @_ZN11AccumulatorIiEC2Ei(%class.Accumulator* noundef nonnull align 4 dereferenceable(4) %2, i32 noundef 0)
  call void @_ZN11AccumulatorIdEC2Ed(%class.Accumulator.0* noundef nonnull align 8 dereferenceable(8) %3, double noundef 5.000000e-01)
  store i32 -2, i32* %4, align 4
  br label %8

8:                                                ; preds = %18, %0
  %9 = load i32, i32* %4, align 4
  %10 = icmp sle i32 %9, 12
  br i1 %10, label %11, label %21

11:                                               ; preds = %8
  %12 = load i32, i32* %4, align 4
  %13 = call noundef i32 @_Z11clamp_valueIiET_S0_S0_S0_(i32 noundef %12, i32 noundef 0, i32 noundef 10)
  call void @_ZN11AccumulatorIiE3addEi(%class.Accumulator* noundef nonnull align 4 dereferenceable(4) %2, i32 noundef %13)
  %14 = load i32, i32* %4, align 4
  %15 = sitofp i32 %14 to double
  %16 = fdiv double %15, 2.000000e+00
  %17 = call noundef double @_Z11clamp_valueIdET_S0_S0_S0_(double noundef %16, double noundef 0.000000e+00, double noundef 5.000000e+00)
  call void @_ZN11AccumulatorIdE3addEd(%class.Accumulator.0* noundef nonnull align 8 dereferenceable(8) %3, double noundef %17)
  br label %18

18:                                               ; preds = %11
  %19 = load i32, i32* %4, align 4
  %20 = add nsw i32 %19, 3
  store i32 %20, i32* %4, align 4
  br label %8, !llvm.loop !6

21:                                               ; preds = %8
  store i32 4, i32* %5, align 4
  %22 = getelementptr inbounds %class.anon, %class.anon* %7, i32 0, i32 0
  %23 = load i32, i32* %5, align 4
  store i32 %23, i32* %22, align 4
  %24 = getelementptr inbounds %class.anon, %class.anon* %7, i32 0, i32 0
  %25 = load i32, i32* %24, align 4
  %26 = call noundef i32 @"_Z6repeatIZ4mainE3$_0EiiT_"(i32 noundef 5, i32 %25)
  store i32 %26, i32* %6, align 4
  %27 = call noundef i32 @_ZNK11AccumulatorIiE5totalEv(%class.Accumulator* noundef nonnull align 4 dereferenceable(4) %2)
  %28 = call noundef double @_ZNK11AccumulatorIdE5totalEv(%class.Accumulator.0* noundef nonnull align 8 dereferenceable(8) %3)
  %29 = load i32, i32* %6, align 4
  %30 = call i32 (i8*, ...) @printf(i8* noundef getelementptr inbounds ([41 x i8], [41 x i8]* @.str, i64 0, i64 0), i32 noundef %27, double noundef %28, i32 noundef %29)
  %31 = load i32, i32* %1, align 4
  ret i32 %31
}

; Function Attrs: noinline nounwind optnone uwtable
define linkonce_odr dso_local void @_ZN11AccumulatorIiEC2Ei(%class.Accumulator* noundef nonnull align 4 dereferenceable(4) %0, i32 noundef %1) unnamed_addr #1 comdat align 2 {
  %3 = alloca %class.Accumulator*, align 8
  %4 = alloca i32, align 4
  store %class.Accumulator* %0, %class.Accumulator** %3, align 8
  store i32 %1, i32* %4, align 4
  %5 = load %class.Accumulator*, %class.Accumulator** %3, align 8
  %6 = getelementptr inbounds %class.Accumulator, %class.Accumulator* %5, i32 0, i32 0
  %7 = load i32, i32* %4, align 4
  store i32 %7, i32* %6, align 4
  ret void
}

; Function Attrs: noinline nounwind optnone uwtable
define linkonce_odr dso_local void @_ZN11AccumulatorIdEC2Ed(%class.Accumulator.0* noundef nonnull align 8 dereferenceable(8) %0, double noundef %1) unnamed_addr #1 comdat align 2 {
  %3 = alloca %class.Accumulator.0*, align 8
  %4 = alloca double, align 8
  store %class.Accumulator.0* %0, %class.Accumulator.0** %3, align 8
  store double %1, double* %4, align 8
  %5 = load %class.Accumulator.0*, %class.Accumulator.0** %3, align 8
  %6 = getelementptr inbounds %class.Accumulator.0, %class.Accumulator.0* %5, i32 0, i32 0
  %7 = load double, double* %4, align 8
  store double %7, double* %6, align 8
  ret void
}

; Function Attrs: mustprogress noinline nounwind optnone uwtable
define linkonce_odr dso_local void @_ZN11AccumulatorIiE3addEi(%class.Accumulator* noundef nonnull align 4 dereferenceable(4) %0, i32 noundef %1) #2 comdat align 2 {
  %3 = alloca %class.Accumulator*, align 8
  %4 = alloca i32, align 4
  store %class.Accumulator* %0, %class.Accumulator** %3, align 8
  store i32 %1, i32* %4, align 4
  %5 = load %class.Accumulator*, %class.Accumulator** %3, align 8
  %6 = load i32, i32* %4, align 4
  %7 = getelementptr inbounds %class.Accumulator, %class.Accumulator* %5, i32 0, i32 0
  %8 = load i32, i32* %7, align 4
  %9 = add nsw i32 %8, %6
  store i32 %9, i32* %7, align 4
  ret void
}

; Function Attrs: mustprogress noinline nounwind optnone uwtable
define linkonce_odr dso_local noundef i32 @_Z11clamp_valueIiET_S0_S0_S0_(i32 noundef %0, i32 noundef %1, i32 noundef %2) #2 comdat {
  %4 = alloca i32, align 4
  %5 = alloca i32, align 4
  %6 = alloca i32, align 4
  %7 = alloca i32, align 4
  store i32 %0, i32* %5, align 4
  store i32 %1, i32* %6, align 4
  store i32 %2, i32* %7, align 4
  %8 = load i32, i32* %5, align 4
  %9 = load i32, i32* %6, align 4
  %10 = icmp slt i32 %8, %9
  br i1 %10, label %11, label %13

11:                                               ; preds = %3
  %12 = load i32, i32* %6, align 4
  store i32 %12, i32* %4, align 4
  br label %21

13:                                               ; preds = %3
  %14 = load i32, i32* %5, align 4
  %15 = load i32, i32* %7, align 4
  %16 = icmp sgt i32 %14, %15
  br i1 %16, label %17, label %19

17:                                               ; preds = %13
  %18 = load i32, i32* %7, align 4
  store i32 %18, i32* %4, align 4
  br label %21

19:                                               ; preds = %13
  %20 = load i32, i32* %5, align 4
  store i32 %20, i32* %4, align 4
  br label %21

21:                                               ; preds = %19, %17, %11
  %22 = load i32, i32* %4, align 4
  ret i32 %22
}

; Function Attrs: mustprogress noinline nounwind optnone uwtable
define linkonce_odr dso_local void @_ZN11AccumulatorIdE3addEd(%class.Accumulator.0* noundef nonnull align 8 dereferenceable(8) %0, double noundef %1) #2 comdat align 2 {
  %3 = alloca %class.Accumulator.0*, align 8
  %4 = alloca double, align 8
  store %class.Accumulator.0* %0, %class.Accumulator.0** %3, align 8
  store double %1, double* %4, align 8
  %5 = load %class.Accumulator.0*, %class.Accumulator.0** %3, align 8
  %6 = load double, double* %4, align 8
  %7 = getelementptr inbounds %class.Accumulator.0, %class.Accumulator.0* %5, i32 0, i32 0
  %8 = load double, double* %7, align 8
  %9 = fadd double %8, %6
  store double %9, double* %7, align 8
  ret void
}

; Function Attrs: mustprogress noinline nounwind optnone uwtable
define linkonce_odr dso_local noundef double @_Z11clamp_valueIdET_S0_S0_S0_(double noundef %0, double noundef %1, double noundef %2) #2 comdat {
  %4 = alloca double, align 8
  %5 = alloca double, align 8
  %6 = alloca double, align 8
  %7 = alloca double, align 8
  store double %0, double* %5, align 8
  store double %1, double* %6, align 8
  store double %2, double* %7, align 8
  %8 = load double, double* %5, align 8
  %9 = load double, double* %6, align 8
  %10 = fcmp olt double %8, %9
  br i1 %10, label %11, label %13

11:                                               ; preds = %3
  %12 = load double, double* %6, align 8
  store double %12, double* %4, align 8
  br label %21

13:                                               ; preds = %3
  %14 = load double, double* %5, align 8
  %15 = load double, double* %7, align 8
  %16 = fcmp ogt double %14, %15
  br i1 %16, label %17, label %19

17:                                               ; preds = %13
  %18 = load double, double* %7, align 8
  store double %18, double* %4, align 8
  br label %21

19:                                               ; preds = %13
  %20 = load double, double* %5, align 8
  store double %20, double* %4, align 8
  br label %21

21:                                               ; preds = %19, %17, %11
  %22 = load double, double* %4, align 8
  ret double %22
}

; Function Attrs: mustprogress noinline optnone uwtable
define internal noundef i32 @"_Z6repeatIZ4mainE3$_0EiiT_"(i32 noundef %0, i32 %1) #3 {
  %3 = alloca %class.anon, align 4
  %4 = alloca i32, align 4
  %5 = alloca i32, align 4
  %6 = alloca i32, align 4
  %7 = getelementptr inbounds %class.anon, %class.anon* %3, i32 0, i32 0
  store i32 %1, i32* %7, align 4
  store i32 %0, i32* %4, align 4
  store i32 0, i32* %5, align 4
  store i32 0, i32* %6, align 4
  br label %8

8:                                                ; preds = %17, %2
  %9 = load i32, i32* %6, align 4
  %10 = load i32, i32* %4, align 4
  %11 = icmp slt i32 %9, %10
  br i1 %11, label %12, label %20

12:                                               ; preds = %8
  %13 = load i32, i32* %6, align 4
  %14 = call noundef i32 @"_ZZ4mainENK3$_0clEi"(%class.anon* noundef nonnull align 4 dereferenceable(4) %3, i32 noundef %13)
  %15 = load i32, i32* %5, align 4
  %16 = add nsw i32 %15, %14
  store i32 %16, i32* %5, align 4
  br label %17

17:                                               ; preds = %12
  %18 = load i32, i32* %6, align 4
  %19 = add nsw i32 %18, 1
  store i32 %19, i32* %6, align 4
  br label %8, !llvm.loop !8

20:                                               ; preds = %8
  %21 = load i32, i32* %5, align 4
  ret i32 %21
}

declare i32 @printf(i8* noundef, ...) #4

; Function Attrs: mustprogress noinline nounwind optnone uwtable
define linkonce_odr dso_local noundef i32 @_ZNK11AccumulatorIiE5totalEv(%class.Accumulator* noundef nonnull align 4 dereferenceable(4) %0) #2 comdat align 2 {
  %2 = alloca %class.Accumulator*, align 8
  store %class.Accumulator* %0, %class.Accumulator** %2, align 8
  %3 = load %class.Accumulator*, %class.Accumulator** %2, align 8
  %4 = getelementptr inbounds %class.Accumulator, %class.Accumulator* %3, i32 0, i32 0
  %5 = load i32, i32* %4, align 4
  ret i32 %5
}

; Function Attrs: mustprogress noinline nounwind optnone uwtable
define linkonce_odr dso_local noundef double @_ZNK11AccumulatorIdE5totalEv(%class.Accumulator.0* noundef nonnull align 8 dereferenceable(8) %0) #2 comdat align 2 {
  %2 = alloca %class.Accumulator.0*, align 8
  store %class.Accumulator.0* %0, %class.Accumulator.0** %2, align 8
  %3 = load %class.Accumulator.0*, %class.Accumulator.0** %2, align 8
  %4 = getelementptr inbounds %class.Accumulator.0, %class.Accumulator.0* %3, i32 0, i32 0
  %5 = load double, double* %4, align 8
  ret double %5
}

; Function Attrs: mustprogress noinline nounwind optnone uwtable
define internal noundef i32 @"_ZZ4mainENK3$_0clEi"(%class.anon* noundef nonnull align 4 dereferenceable(4) %0, i32 noundef %1) #2 align 2 {
  %3 = alloca %class.anon*, align 8
  %4 = alloca i32, align 4
  store %class.anon* %0, %class.anon** %3, align 8
  store i32 %1, i32* %4, align 4
  %5 = load %class.anon*, %class.anon** %3, align 8
  %6 = load i32, i32* %4, align 4
  %7 = load i32, i32* %4, align 4
  %8 = mul nsw i32 %6, %7
  %9 = getelementptr inbounds %class.anon, %class.anon* %5, i32 0, i32 0
  %10 = load i32, i32* %9, align 4
  %11 = add nsw i32 %8, %10
  ret i32 %11
}

attributes #0 = { mustprogress noinline norecurse optnone uwtable "frame-pointer"="all" "min-legal-vector-width"="0" "no-trapping-math"="true" "stack-protector-buffer-size"="8" "target-cpu"="x86-64" "target-features"="+cx8,+fxsr,+mmx,+sse,+sse2,+x87" "tune-cpu"="generic" }
attributes #1 = { noinline nounwind optnone uwtable "frame-pointer"="all" "min-legal-vector-width"="0" "no-trapping-math"="true" "stack-protector-buffer-size"="8" "target-cpu"="x86-64" "target-features"="+cx8,+fxsr,+mmx,+sse,+sse2,+x87" "tune-cpu"="generic" }
attributes #2 = { mustprogress noinline nounwind optnone uwtable "frame-pointer"="all" "min-legal-vector-width"="0" "no-trapping-math"="true" "stack-protector-buffer-size"="8" "target-cpu"="x86-64" "target-features"="+cx8,+fxsr,+mmx,+sse,+sse2,+x87" "tune-cpu"="generic" }
attributes #3 = { mustprogress noinline optnone uwtable "frame-pointer"="all" "min-legal-vector-width"="0" "no-trapping-math"="true" "stack-protector-buffer-size"="8" "target-cpu"="x86-64" "target-features"="+cx8,+fxsr,+mmx,+sse,+sse2,+x87" "tune-cpu"="generic" }
attributes #4 = { "frame-pointer"="all" "no-trapping-math"="true" "stack-protector-buffer-size"="8" "target-cpu"="x86-64" "target-features"="+cx8,+fxsr,+mmx,+sse,+sse2,+x87" "tune-cpu"="generic" }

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
!8 = distinct !{!8, !7}
