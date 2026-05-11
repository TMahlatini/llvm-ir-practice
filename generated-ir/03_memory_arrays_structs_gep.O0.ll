; ModuleID = '/home/terencem/Desktop/llv-practice/exercises/03_memory_arrays_structs_gep.cpp'
source_filename = "/home/terencem/Desktop/llv-practice/exercises/03_memory_arrays_structs_gep.cpp"
target datalayout = "e-m:e-p270:32:32-p271:32:32-p272:64:64-i64:64-f80:128-n8:16:32:64-S128"
target triple = "x86_64-pc-linux-gnu"

%struct.Rectangle = type { %struct.Point, i32, i32 }
%struct.Point = type { i32, i32 }
%"struct.std::array" = type { [5 x i32] }

$_ZNSt5arrayIiLm5EE4dataEv = comdat any

$_ZNKSt5arrayIiLm5EE4sizeEv = comdat any

$_ZNSt14__array_traitsIiLm5EE6_S_ptrERA5_Ki = comdat any

@memory_sink = dso_local global i32 0, align 4
@__const.main.rectangle = private unnamed_addr constant %struct.Rectangle { %struct.Point { i32 3, i32 4 }, i32 10, i32 6 }, align 4
@__const.main.values = private unnamed_addr constant %"struct.std::array" { [5 x i32] [i32 1, i32 2, i32 3, i32 4, i32 5] }, align 4
@.str = private unnamed_addr constant [25 x i8] c"memory total=%d sink=%d\0A\00", align 1

; Function Attrs: mustprogress noinline nounwind optnone uwtable
define dso_local void @_Z9translateR5Pointii(%struct.Point* noundef nonnull align 4 dereferenceable(8) %0, i32 noundef %1, i32 noundef %2) #0 {
  %4 = alloca %struct.Point*, align 8
  %5 = alloca i32, align 4
  %6 = alloca i32, align 4
  store %struct.Point* %0, %struct.Point** %4, align 8
  store i32 %1, i32* %5, align 4
  store i32 %2, i32* %6, align 4
  %7 = load i32, i32* %5, align 4
  %8 = load %struct.Point*, %struct.Point** %4, align 8
  %9 = getelementptr inbounds %struct.Point, %struct.Point* %8, i32 0, i32 0
  %10 = load i32, i32* %9, align 4
  %11 = add nsw i32 %10, %7
  store i32 %11, i32* %9, align 4
  %12 = load i32, i32* %6, align 4
  %13 = load %struct.Point*, %struct.Point** %4, align 8
  %14 = getelementptr inbounds %struct.Point, %struct.Point* %13, i32 0, i32 1
  %15 = load i32, i32* %14, align 4
  %16 = add nsw i32 %15, %12
  store i32 %16, i32* %14, align 4
  ret void
}

; Function Attrs: mustprogress noinline nounwind optnone uwtable
define dso_local noundef i32 @_Z14rectangle_areaRK9Rectangle(%struct.Rectangle* noundef nonnull align 4 dereferenceable(16) %0) #0 {
  %2 = alloca %struct.Rectangle*, align 8
  store %struct.Rectangle* %0, %struct.Rectangle** %2, align 8
  %3 = load %struct.Rectangle*, %struct.Rectangle** %2, align 8
  %4 = getelementptr inbounds %struct.Rectangle, %struct.Rectangle* %3, i32 0, i32 1
  %5 = load i32, i32* %4, align 4
  %6 = load %struct.Rectangle*, %struct.Rectangle** %2, align 8
  %7 = getelementptr inbounds %struct.Rectangle, %struct.Rectangle* %6, i32 0, i32 2
  %8 = load i32, i32* %7, align 4
  %9 = mul nsw i32 %5, %8
  ret i32 %9
}

; Function Attrs: mustprogress noinline nounwind optnone uwtable
define dso_local noundef i32 @_Z12weighted_sumPKii(i32* noundef %0, i32 noundef %1) #0 {
  %3 = alloca i32*, align 8
  %4 = alloca i32, align 4
  %5 = alloca i32, align 4
  %6 = alloca i32, align 4
  store i32* %0, i32** %3, align 8
  store i32 %1, i32* %4, align 4
  store i32 0, i32* %5, align 4
  store i32 0, i32* %6, align 4
  br label %7

7:                                                ; preds = %22, %2
  %8 = load i32, i32* %6, align 4
  %9 = load i32, i32* %4, align 4
  %10 = icmp slt i32 %8, %9
  br i1 %10, label %11, label %25

11:                                               ; preds = %7
  %12 = load i32*, i32** %3, align 8
  %13 = load i32, i32* %6, align 4
  %14 = sext i32 %13 to i64
  %15 = getelementptr inbounds i32, i32* %12, i64 %14
  %16 = load i32, i32* %15, align 4
  %17 = load i32, i32* %6, align 4
  %18 = add nsw i32 %17, 1
  %19 = mul nsw i32 %16, %18
  %20 = load i32, i32* %5, align 4
  %21 = add nsw i32 %20, %19
  store i32 %21, i32* %5, align 4
  br label %22

22:                                               ; preds = %11
  %23 = load i32, i32* %6, align 4
  %24 = add nsw i32 %23, 1
  store i32 %24, i32* %6, align 4
  br label %7, !llvm.loop !6

25:                                               ; preds = %7
  %26 = load i32, i32* %5, align 4
  ret i32 %26
}

; Function Attrs: mustprogress noinline norecurse optnone uwtable
define dso_local noundef i32 @main() #1 {
  %1 = alloca %struct.Rectangle, align 4
  %2 = alloca %"struct.std::array", align 4
  %3 = alloca i32, align 4
  %4 = bitcast %struct.Rectangle* %1 to i8*
  call void @llvm.memcpy.p0i8.p0i8.i64(i8* align 4 %4, i8* align 4 bitcast (%struct.Rectangle* @__const.main.rectangle to i8*), i64 16, i1 false)
  %5 = getelementptr inbounds %struct.Rectangle, %struct.Rectangle* %1, i32 0, i32 0
  call void @_Z9translateR5Pointii(%struct.Point* noundef nonnull align 4 dereferenceable(8) %5, i32 noundef 2, i32 noundef -1)
  %6 = bitcast %"struct.std::array"* %2 to i8*
  call void @llvm.memcpy.p0i8.p0i8.i64(i8* align 4 %6, i8* align 4 bitcast (%"struct.std::array"* @__const.main.values to i8*), i64 20, i1 false)
  %7 = call noundef i32 @_Z14rectangle_areaRK9Rectangle(%struct.Rectangle* noundef nonnull align 4 dereferenceable(16) %1)
  %8 = call noundef i32* @_ZNSt5arrayIiLm5EE4dataEv(%"struct.std::array"* noundef nonnull align 4 dereferenceable(20) %2) #4
  %9 = call noundef i64 @_ZNKSt5arrayIiLm5EE4sizeEv(%"struct.std::array"* noundef nonnull align 4 dereferenceable(20) %2) #4
  %10 = trunc i64 %9 to i32
  %11 = call noundef i32 @_Z12weighted_sumPKii(i32* noundef %8, i32 noundef %10)
  %12 = add nsw i32 %7, %11
  store i32 %12, i32* %3, align 4
  %13 = load i32, i32* %3, align 4
  %14 = getelementptr inbounds %struct.Rectangle, %struct.Rectangle* %1, i32 0, i32 0
  %15 = getelementptr inbounds %struct.Point, %struct.Point* %14, i32 0, i32 0
  %16 = load i32, i32* %15, align 4
  %17 = add nsw i32 %13, %16
  %18 = getelementptr inbounds %struct.Rectangle, %struct.Rectangle* %1, i32 0, i32 0
  %19 = getelementptr inbounds %struct.Point, %struct.Point* %18, i32 0, i32 1
  %20 = load i32, i32* %19, align 4
  %21 = add nsw i32 %17, %20
  store volatile i32 %21, i32* @memory_sink, align 4
  %22 = load i32, i32* %3, align 4
  %23 = load volatile i32, i32* @memory_sink, align 4
  %24 = call i32 (i8*, ...) @printf(i8* noundef getelementptr inbounds ([25 x i8], [25 x i8]* @.str, i64 0, i64 0), i32 noundef %22, i32 noundef %23)
  ret i32 0
}

; Function Attrs: argmemonly nofree nounwind willreturn
declare void @llvm.memcpy.p0i8.p0i8.i64(i8* noalias nocapture writeonly, i8* noalias nocapture readonly, i64, i1 immarg) #2

; Function Attrs: mustprogress noinline nounwind optnone uwtable
define linkonce_odr dso_local noundef i32* @_ZNSt5arrayIiLm5EE4dataEv(%"struct.std::array"* noundef nonnull align 4 dereferenceable(20) %0) #0 comdat align 2 {
  %2 = alloca %"struct.std::array"*, align 8
  store %"struct.std::array"* %0, %"struct.std::array"** %2, align 8
  %3 = load %"struct.std::array"*, %"struct.std::array"** %2, align 8
  %4 = getelementptr inbounds %"struct.std::array", %"struct.std::array"* %3, i32 0, i32 0
  %5 = call noundef i32* @_ZNSt14__array_traitsIiLm5EE6_S_ptrERA5_Ki([5 x i32]* noundef nonnull align 4 dereferenceable(20) %4) #4
  ret i32* %5
}

; Function Attrs: mustprogress noinline nounwind optnone uwtable
define linkonce_odr dso_local noundef i64 @_ZNKSt5arrayIiLm5EE4sizeEv(%"struct.std::array"* noundef nonnull align 4 dereferenceable(20) %0) #0 comdat align 2 {
  %2 = alloca %"struct.std::array"*, align 8
  store %"struct.std::array"* %0, %"struct.std::array"** %2, align 8
  %3 = load %"struct.std::array"*, %"struct.std::array"** %2, align 8
  ret i64 5
}

declare i32 @printf(i8* noundef, ...) #3

; Function Attrs: mustprogress noinline nounwind optnone uwtable
define linkonce_odr dso_local noundef i32* @_ZNSt14__array_traitsIiLm5EE6_S_ptrERA5_Ki([5 x i32]* noundef nonnull align 4 dereferenceable(20) %0) #0 comdat align 2 {
  %2 = alloca [5 x i32]*, align 8
  store [5 x i32]* %0, [5 x i32]** %2, align 8
  %3 = load [5 x i32]*, [5 x i32]** %2, align 8
  %4 = getelementptr inbounds [5 x i32], [5 x i32]* %3, i64 0, i64 0
  ret i32* %4
}

attributes #0 = { mustprogress noinline nounwind optnone uwtable "frame-pointer"="all" "min-legal-vector-width"="0" "no-trapping-math"="true" "stack-protector-buffer-size"="8" "target-cpu"="x86-64" "target-features"="+cx8,+fxsr,+mmx,+sse,+sse2,+x87" "tune-cpu"="generic" }
attributes #1 = { mustprogress noinline norecurse optnone uwtable "frame-pointer"="all" "min-legal-vector-width"="0" "no-trapping-math"="true" "stack-protector-buffer-size"="8" "target-cpu"="x86-64" "target-features"="+cx8,+fxsr,+mmx,+sse,+sse2,+x87" "tune-cpu"="generic" }
attributes #2 = { argmemonly nofree nounwind willreturn }
attributes #3 = { "frame-pointer"="all" "no-trapping-math"="true" "stack-protector-buffer-size"="8" "target-cpu"="x86-64" "target-features"="+cx8,+fxsr,+mmx,+sse,+sse2,+x87" "tune-cpu"="generic" }
attributes #4 = { nounwind }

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
