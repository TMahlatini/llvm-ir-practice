; ModuleID = '/home/terencem/Desktop/llv-practice/exercises/11_optimization_aliasing_lifetime.cpp'
source_filename = "/home/terencem/Desktop/llv-practice/exercises/11_optimization_aliasing_lifetime.cpp"
target datalayout = "e-m:e-p270:32:32-p271:32:32-p272:64:64-i64:64-f80:128-n8:16:32:64-S128"
target triple = "x86_64-pc-linux-gnu"

%struct.Buffer = type { [8 x i32] }

@.str = private unnamed_addr constant [23 x i8] c"optimization total=%d\0A\00", align 1

; Function Attrs: mustprogress nofree noinline nosync nounwind uwtable willreturn writeonly
define dso_local void @_Z10fill_bytesR6Bufferi(%struct.Buffer* nocapture noundef nonnull writeonly align 4 dereferenceable(32) %0, i32 noundef %1) local_unnamed_addr #0 {
  %3 = bitcast %struct.Buffer* %0 to i8*
  %4 = trunc i32 %1 to i8
  tail call void @llvm.memset.p0i8.i64(i8* noundef nonnull align 4 dereferenceable(32) %3, i8 %4, i64 32, i1 false)
  ret void
}

; Function Attrs: argmemonly mustprogress nofree nounwind willreturn writeonly
declare void @llvm.memset.p0i8.i64(i8* nocapture writeonly, i8, i64, i1 immarg) #1

; Function Attrs: mustprogress nofree noinline nosync nounwind uwtable willreturn
define dso_local void @_Z11copy_bufferR6BufferRKS_(%struct.Buffer* nocapture noundef nonnull writeonly align 4 dereferenceable(32) %0, %struct.Buffer* nocapture noundef nonnull readonly align 4 dereferenceable(32) %1) local_unnamed_addr #2 {
  %3 = bitcast %struct.Buffer* %0 to i8*
  %4 = bitcast %struct.Buffer* %1 to i8*
  tail call void @llvm.memcpy.p0i8.p0i8.i64(i8* noundef nonnull align 4 dereferenceable(32) %3, i8* noundef nonnull align 4 dereferenceable(32) %4, i64 32, i1 false)
  ret void
}

; Function Attrs: argmemonly mustprogress nofree nounwind willreturn
declare void @llvm.memcpy.p0i8.p0i8.i64(i8* noalias nocapture writeonly, i8* noalias nocapture readonly, i64, i1 immarg) #3

; Function Attrs: mustprogress nofree noinline norecurse nosync nounwind readonly uwtable willreturn
define dso_local noundef i32 @_Z11dot_productPKiS0_i(i32* noalias nocapture noundef readonly %0, i32* noalias nocapture noundef readonly %1, i32 noundef %2) local_unnamed_addr #4 {
  %4 = icmp sgt i32 %2, 0
  br i1 %4, label %5, label %91

5:                                                ; preds = %3
  %6 = zext i32 %2 to i64
  %7 = icmp ult i32 %2, 8
  br i1 %7, label %88, label %8

8:                                                ; preds = %5
  %9 = and i64 %6, 4294967288
  %10 = add nsw i64 %9, -8
  %11 = lshr exact i64 %10, 3
  %12 = add nuw nsw i64 %11, 1
  %13 = and i64 %12, 1
  %14 = icmp eq i64 %10, 0
  br i1 %14, label %58, label %15

15:                                               ; preds = %8
  %16 = and i64 %12, 4611686018427387902
  br label %17

17:                                               ; preds = %17, %15
  %18 = phi i64 [ 0, %15 ], [ %55, %17 ]
  %19 = phi <4 x i32> [ zeroinitializer, %15 ], [ %53, %17 ]
  %20 = phi <4 x i32> [ zeroinitializer, %15 ], [ %54, %17 ]
  %21 = phi i64 [ 0, %15 ], [ %56, %17 ]
  %22 = getelementptr inbounds i32, i32* %0, i64 %18
  %23 = bitcast i32* %22 to <4 x i32>*
  %24 = load <4 x i32>, <4 x i32>* %23, align 4, !tbaa !5
  %25 = getelementptr inbounds i32, i32* %22, i64 4
  %26 = bitcast i32* %25 to <4 x i32>*
  %27 = load <4 x i32>, <4 x i32>* %26, align 4, !tbaa !5
  %28 = getelementptr inbounds i32, i32* %1, i64 %18
  %29 = bitcast i32* %28 to <4 x i32>*
  %30 = load <4 x i32>, <4 x i32>* %29, align 4, !tbaa !5
  %31 = getelementptr inbounds i32, i32* %28, i64 4
  %32 = bitcast i32* %31 to <4 x i32>*
  %33 = load <4 x i32>, <4 x i32>* %32, align 4, !tbaa !5
  %34 = mul nsw <4 x i32> %30, %24
  %35 = mul nsw <4 x i32> %33, %27
  %36 = add <4 x i32> %34, %19
  %37 = add <4 x i32> %35, %20
  %38 = or i64 %18, 8
  %39 = getelementptr inbounds i32, i32* %0, i64 %38
  %40 = bitcast i32* %39 to <4 x i32>*
  %41 = load <4 x i32>, <4 x i32>* %40, align 4, !tbaa !5
  %42 = getelementptr inbounds i32, i32* %39, i64 4
  %43 = bitcast i32* %42 to <4 x i32>*
  %44 = load <4 x i32>, <4 x i32>* %43, align 4, !tbaa !5
  %45 = getelementptr inbounds i32, i32* %1, i64 %38
  %46 = bitcast i32* %45 to <4 x i32>*
  %47 = load <4 x i32>, <4 x i32>* %46, align 4, !tbaa !5
  %48 = getelementptr inbounds i32, i32* %45, i64 4
  %49 = bitcast i32* %48 to <4 x i32>*
  %50 = load <4 x i32>, <4 x i32>* %49, align 4, !tbaa !5
  %51 = mul nsw <4 x i32> %47, %41
  %52 = mul nsw <4 x i32> %50, %44
  %53 = add <4 x i32> %51, %36
  %54 = add <4 x i32> %52, %37
  %55 = add nuw i64 %18, 16
  %56 = add i64 %21, 2
  %57 = icmp eq i64 %56, %16
  br i1 %57, label %58, label %17, !llvm.loop !9

58:                                               ; preds = %17, %8
  %59 = phi <4 x i32> [ undef, %8 ], [ %53, %17 ]
  %60 = phi <4 x i32> [ undef, %8 ], [ %54, %17 ]
  %61 = phi i64 [ 0, %8 ], [ %55, %17 ]
  %62 = phi <4 x i32> [ zeroinitializer, %8 ], [ %53, %17 ]
  %63 = phi <4 x i32> [ zeroinitializer, %8 ], [ %54, %17 ]
  %64 = icmp eq i64 %13, 0
  br i1 %64, label %82, label %65

65:                                               ; preds = %58
  %66 = getelementptr inbounds i32, i32* %0, i64 %61
  %67 = bitcast i32* %66 to <4 x i32>*
  %68 = load <4 x i32>, <4 x i32>* %67, align 4, !tbaa !5
  %69 = getelementptr inbounds i32, i32* %66, i64 4
  %70 = bitcast i32* %69 to <4 x i32>*
  %71 = load <4 x i32>, <4 x i32>* %70, align 4, !tbaa !5
  %72 = getelementptr inbounds i32, i32* %1, i64 %61
  %73 = bitcast i32* %72 to <4 x i32>*
  %74 = load <4 x i32>, <4 x i32>* %73, align 4, !tbaa !5
  %75 = getelementptr inbounds i32, i32* %72, i64 4
  %76 = bitcast i32* %75 to <4 x i32>*
  %77 = load <4 x i32>, <4 x i32>* %76, align 4, !tbaa !5
  %78 = mul nsw <4 x i32> %74, %68
  %79 = mul nsw <4 x i32> %77, %71
  %80 = add <4 x i32> %78, %62
  %81 = add <4 x i32> %79, %63
  br label %82

82:                                               ; preds = %58, %65
  %83 = phi <4 x i32> [ %59, %58 ], [ %80, %65 ]
  %84 = phi <4 x i32> [ %60, %58 ], [ %81, %65 ]
  %85 = add <4 x i32> %84, %83
  %86 = call i32 @llvm.vector.reduce.add.v4i32(<4 x i32> %85)
  %87 = icmp eq i64 %9, %6
  br i1 %87, label %91, label %88

88:                                               ; preds = %5, %82
  %89 = phi i64 [ 0, %5 ], [ %9, %82 ]
  %90 = phi i32 [ 0, %5 ], [ %86, %82 ]
  br label %93

91:                                               ; preds = %93, %82, %3
  %92 = phi i32 [ 0, %3 ], [ %86, %82 ], [ %101, %93 ]
  ret i32 %92

93:                                               ; preds = %88, %93
  %94 = phi i64 [ %102, %93 ], [ %89, %88 ]
  %95 = phi i32 [ %101, %93 ], [ %90, %88 ]
  %96 = getelementptr inbounds i32, i32* %0, i64 %94
  %97 = load i32, i32* %96, align 4, !tbaa !5
  %98 = getelementptr inbounds i32, i32* %1, i64 %94
  %99 = load i32, i32* %98, align 4, !tbaa !5
  %100 = mul nsw i32 %99, %97
  %101 = add nsw i32 %100, %95
  %102 = add nuw nsw i64 %94, 1
  %103 = icmp eq i64 %102, %6
  br i1 %103, label %91, label %93, !llvm.loop !12
}

; Function Attrs: argmemonly mustprogress nofree nosync nounwind willreturn
declare void @llvm.lifetime.start.p0i8(i64 immarg, i8* nocapture) #5

; Function Attrs: argmemonly mustprogress nofree nosync nounwind willreturn
declare void @llvm.lifetime.end.p0i8(i64 immarg, i8* nocapture) #5

; Function Attrs: noinline uwtable
define dso_local noundef i32 @_Z13heap_lifetimei(i32 noundef %0) local_unnamed_addr #6 personality i32 (...)* @__gxx_personality_v0 {
  %2 = shl i32 %0, 1
  %3 = add i32 %2, 7
  ret i32 %3
}

; Function Attrs: mustprogress norecurse uwtable
define dso_local noundef i32 @main() local_unnamed_addr #7 {
  %1 = alloca %struct.Buffer, align 4
  %2 = alloca %struct.Buffer, align 4
  %3 = bitcast %struct.Buffer* %1 to i8*
  call void @llvm.lifetime.start.p0i8(i64 32, i8* nonnull %3) #10
  call void @llvm.memset.p0i8.i64(i8* noundef nonnull align 4 dereferenceable(32) %3, i8 0, i64 32, i1 false)
  %4 = bitcast %struct.Buffer* %2 to i8*
  call void @llvm.lifetime.start.p0i8(i64 32, i8* nonnull %4) #10
  call void @llvm.memset.p0i8.i64(i8* noundef nonnull align 4 dereferenceable(32) %4, i8 0, i64 32, i1 false)
  call void @_Z10fill_bytesR6Bufferi(%struct.Buffer* noundef nonnull align 4 dereferenceable(32) %1, i32 noundef 1)
  call void @_Z11copy_bufferR6BufferRKS_(%struct.Buffer* noundef nonnull align 4 dereferenceable(32) %2, %struct.Buffer* noundef nonnull align 4 dereferenceable(32) %1)
  %5 = getelementptr inbounds %struct.Buffer, %struct.Buffer* %1, i64 0, i32 0, i64 0
  %6 = getelementptr inbounds %struct.Buffer, %struct.Buffer* %2, i64 0, i32 0, i64 0
  %7 = call noundef i32 @_Z11dot_productPKiS0_i(i32* noundef nonnull %5, i32* noundef nonnull %6, i32 noundef 8)
  %8 = tail call noundef i32 @_Z13heap_lifetimei(i32 noundef 5)
  %9 = add nsw i32 %8, %7
  %10 = tail call i32 (i8*, ...) @printf(i8* noundef nonnull dereferenceable(1) getelementptr inbounds ([23 x i8], [23 x i8]* @.str, i64 0, i64 0), i32 noundef %9)
  call void @llvm.lifetime.end.p0i8(i64 32, i8* nonnull %4) #10
  call void @llvm.lifetime.end.p0i8(i64 32, i8* nonnull %3) #10
  ret i32 0
}

; Function Attrs: nofree nounwind
declare noundef i32 @printf(i8* nocapture noundef readonly, ...) local_unnamed_addr #8

declare i32 @__gxx_personality_v0(...)

; Function Attrs: nofree nosync nounwind readnone willreturn
declare i32 @llvm.vector.reduce.add.v4i32(<4 x i32>) #9

attributes #0 = { mustprogress nofree noinline nosync nounwind uwtable willreturn writeonly "frame-pointer"="none" "min-legal-vector-width"="0" "no-trapping-math"="true" "stack-protector-buffer-size"="8" "target-cpu"="x86-64" "target-features"="+cx8,+fxsr,+mmx,+sse,+sse2,+x87" "tune-cpu"="generic" }
attributes #1 = { argmemonly mustprogress nofree nounwind willreturn writeonly }
attributes #2 = { mustprogress nofree noinline nosync nounwind uwtable willreturn "frame-pointer"="none" "min-legal-vector-width"="0" "no-trapping-math"="true" "stack-protector-buffer-size"="8" "target-cpu"="x86-64" "target-features"="+cx8,+fxsr,+mmx,+sse,+sse2,+x87" "tune-cpu"="generic" }
attributes #3 = { argmemonly mustprogress nofree nounwind willreturn }
attributes #4 = { mustprogress nofree noinline norecurse nosync nounwind readonly uwtable willreturn "frame-pointer"="none" "min-legal-vector-width"="0" "no-trapping-math"="true" "stack-protector-buffer-size"="8" "target-cpu"="x86-64" "target-features"="+cx8,+fxsr,+mmx,+sse,+sse2,+x87" "tune-cpu"="generic" }
attributes #5 = { argmemonly mustprogress nofree nosync nounwind willreturn }
attributes #6 = { noinline uwtable "frame-pointer"="none" "min-legal-vector-width"="0" "no-trapping-math"="true" "stack-protector-buffer-size"="8" "target-cpu"="x86-64" "target-features"="+cx8,+fxsr,+mmx,+sse,+sse2,+x87" "tune-cpu"="generic" }
attributes #7 = { mustprogress norecurse uwtable "frame-pointer"="none" "min-legal-vector-width"="0" "no-trapping-math"="true" "stack-protector-buffer-size"="8" "target-cpu"="x86-64" "target-features"="+cx8,+fxsr,+mmx,+sse,+sse2,+x87" "tune-cpu"="generic" }
attributes #8 = { nofree nounwind "frame-pointer"="none" "no-trapping-math"="true" "stack-protector-buffer-size"="8" "target-cpu"="x86-64" "target-features"="+cx8,+fxsr,+mmx,+sse,+sse2,+x87" "tune-cpu"="generic" }
attributes #9 = { nofree nosync nounwind readnone willreturn }
attributes #10 = { nounwind }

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
!9 = distinct !{!9, !10, !11}
!10 = !{!"llvm.loop.mustprogress"}
!11 = !{!"llvm.loop.isvectorized", i32 1}
!12 = distinct !{!12, !10, !13, !11}
!13 = !{!"llvm.loop.unroll.runtime.disable"}
