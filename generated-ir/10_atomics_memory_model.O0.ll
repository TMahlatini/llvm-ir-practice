; ModuleID = '/home/terencem/Desktop/llv-practice/exercises/10_atomics_memory_model.cpp'
source_filename = "/home/terencem/Desktop/llv-practice/exercises/10_atomics_memory_model.cpp"
target datalayout = "e-m:e-p270:32:32-p271:32:32-p272:64:64-i64:64-f80:128-n8:16:32:64-S128"
target triple = "x86_64-pc-linux-gnu"

%"struct.std::__atomic_base" = type { i32 }

$_ZStanSt12memory_orderSt23__memory_order_modifier = comdat any

$__clang_call_terminate = comdat any

@ready = dso_local global { i32 } zeroinitializer, align 4
@shared_value = dso_local global { i32 } zeroinitializer, align 4
@.str = private unnamed_addr constant [31 x i8] c"atomic observed=%d updated=%d\0A\00", align 1

; Function Attrs: mustprogress noinline nounwind optnone uwtable
define dso_local void @_Z7publishi(i32 noundef %0) #0 personality i32 (...)* @__gxx_personality_v0 {
  %2 = alloca %"struct.std::__atomic_base"*, align 8
  %3 = alloca i32, align 4
  %4 = alloca i32, align 4
  %5 = alloca i32, align 4
  %6 = alloca i32, align 4
  %7 = alloca %"struct.std::__atomic_base"*, align 8
  %8 = alloca i32, align 4
  %9 = alloca i32, align 4
  %10 = alloca i32, align 4
  %11 = alloca i32, align 4
  %12 = alloca i32, align 4
  store i32 %0, i32* %12, align 4
  %13 = load i32, i32* %12, align 4
  store %"struct.std::__atomic_base"* bitcast ({ i32 }* @shared_value to %"struct.std::__atomic_base"*), %"struct.std::__atomic_base"** %2, align 8
  store i32 %13, i32* %3, align 4
  store i32 0, i32* %4, align 4
  %14 = load %"struct.std::__atomic_base"*, %"struct.std::__atomic_base"** %2, align 8
  %15 = load i32, i32* %4, align 4
  %16 = invoke noundef i32 @_ZStanSt12memory_orderSt23__memory_order_modifier(i32 noundef %15, i32 noundef 65535)
          to label %17 unwind label %27

17:                                               ; preds = %1
  store i32 %16, i32* %5, align 4
  %18 = getelementptr inbounds %"struct.std::__atomic_base", %"struct.std::__atomic_base"* %14, i32 0, i32 0
  %19 = load i32, i32* %4, align 4
  %20 = load i32, i32* %3, align 4
  store i32 %20, i32* %6, align 4
  switch i32 %19, label %21 [
    i32 3, label %23
    i32 5, label %25
  ]

21:                                               ; preds = %17
  %22 = load i32, i32* %6, align 4
  store atomic i32 %22, i32* %18 monotonic, align 4
  br label %30

23:                                               ; preds = %17
  %24 = load i32, i32* %6, align 4
  store atomic i32 %24, i32* %18 release, align 4
  br label %30

25:                                               ; preds = %17
  %26 = load i32, i32* %6, align 4
  store atomic i32 %26, i32* %18 seq_cst, align 4
  br label %30

27:                                               ; preds = %1
  %28 = landingpad { i8*, i32 }
          catch i8* null
  %29 = extractvalue { i8*, i32 } %28, 0
  call void @__clang_call_terminate(i8* %29) #4
  unreachable

30:                                               ; preds = %21, %23, %25
  store %"struct.std::__atomic_base"* bitcast ({ i32 }* @ready to %"struct.std::__atomic_base"*), %"struct.std::__atomic_base"** %7, align 8
  store i32 1, i32* %8, align 4
  store i32 3, i32* %9, align 4
  %31 = load %"struct.std::__atomic_base"*, %"struct.std::__atomic_base"** %7, align 8
  %32 = load i32, i32* %9, align 4
  %33 = invoke noundef i32 @_ZStanSt12memory_orderSt23__memory_order_modifier(i32 noundef %32, i32 noundef 65535)
          to label %34 unwind label %44

34:                                               ; preds = %30
  store i32 %33, i32* %10, align 4
  %35 = getelementptr inbounds %"struct.std::__atomic_base", %"struct.std::__atomic_base"* %31, i32 0, i32 0
  %36 = load i32, i32* %9, align 4
  %37 = load i32, i32* %8, align 4
  store i32 %37, i32* %11, align 4
  switch i32 %36, label %38 [
    i32 3, label %40
    i32 5, label %42
  ]

38:                                               ; preds = %34
  %39 = load i32, i32* %11, align 4
  store atomic i32 %39, i32* %35 monotonic, align 4
  br label %47

40:                                               ; preds = %34
  %41 = load i32, i32* %11, align 4
  store atomic i32 %41, i32* %35 release, align 4
  br label %47

42:                                               ; preds = %34
  %43 = load i32, i32* %11, align 4
  store atomic i32 %43, i32* %35 seq_cst, align 4
  br label %47

44:                                               ; preds = %30
  %45 = landingpad { i8*, i32 }
          catch i8* null
  %46 = extractvalue { i8*, i32 } %45, 0
  call void @__clang_call_terminate(i8* %46) #4
  unreachable

47:                                               ; preds = %38, %40, %42
  ret void
}

; Function Attrs: mustprogress noinline nounwind optnone uwtable
define dso_local noundef i32 @_Z7consumev() #0 {
  %1 = alloca %"struct.std::__atomic_base"*, align 8
  %2 = alloca i32, align 4
  %3 = alloca i32, align 4
  %4 = alloca i32, align 4
  %5 = alloca %"struct.std::__atomic_base"*, align 8
  %6 = alloca i32, align 4
  %7 = alloca i32, align 4
  %8 = alloca i32, align 4
  %9 = alloca i32, align 4
  store %"struct.std::__atomic_base"* bitcast ({ i32 }* @ready to %"struct.std::__atomic_base"*), %"struct.std::__atomic_base"** %1, align 8
  store i32 2, i32* %2, align 4
  %10 = load %"struct.std::__atomic_base"*, %"struct.std::__atomic_base"** %1, align 8
  %11 = load i32, i32* %2, align 4
  %12 = call noundef i32 @_ZStanSt12memory_orderSt23__memory_order_modifier(i32 noundef %11, i32 noundef 65535) #5
  store i32 %12, i32* %3, align 4
  %13 = getelementptr inbounds %"struct.std::__atomic_base", %"struct.std::__atomic_base"* %10, i32 0, i32 0
  %14 = load i32, i32* %2, align 4
  switch i32 %14, label %15 [
    i32 1, label %17
    i32 2, label %17
    i32 5, label %19
  ]

15:                                               ; preds = %0
  %16 = load atomic i32, i32* %13 monotonic, align 4
  store i32 %16, i32* %4, align 4
  br label %21

17:                                               ; preds = %0, %0
  %18 = load atomic i32, i32* %13 acquire, align 4
  store i32 %18, i32* %4, align 4
  br label %21

19:                                               ; preds = %0
  %20 = load atomic i32, i32* %13 seq_cst, align 4
  store i32 %20, i32* %4, align 4
  br label %21

21:                                               ; preds = %15, %17, %19
  %22 = load i32, i32* %4, align 4
  %23 = icmp eq i32 %22, 0
  br i1 %23, label %24, label %25

24:                                               ; preds = %21
  store i32 -1, i32* %9, align 4
  br label %39

25:                                               ; preds = %21
  store %"struct.std::__atomic_base"* bitcast ({ i32 }* @shared_value to %"struct.std::__atomic_base"*), %"struct.std::__atomic_base"** %5, align 8
  store i32 0, i32* %6, align 4
  %26 = load %"struct.std::__atomic_base"*, %"struct.std::__atomic_base"** %5, align 8
  %27 = load i32, i32* %6, align 4
  %28 = call noundef i32 @_ZStanSt12memory_orderSt23__memory_order_modifier(i32 noundef %27, i32 noundef 65535) #5
  store i32 %28, i32* %7, align 4
  %29 = getelementptr inbounds %"struct.std::__atomic_base", %"struct.std::__atomic_base"* %26, i32 0, i32 0
  %30 = load i32, i32* %6, align 4
  switch i32 %30, label %31 [
    i32 1, label %33
    i32 2, label %33
    i32 5, label %35
  ]

31:                                               ; preds = %25
  %32 = load atomic i32, i32* %29 monotonic, align 4
  store i32 %32, i32* %8, align 4
  br label %37

33:                                               ; preds = %25, %25
  %34 = load atomic i32, i32* %29 acquire, align 4
  store i32 %34, i32* %8, align 4
  br label %37

35:                                               ; preds = %25
  %36 = load atomic i32, i32* %29 seq_cst, align 4
  store i32 %36, i32* %8, align 4
  br label %37

37:                                               ; preds = %31, %33, %35
  %38 = load i32, i32* %8, align 4
  store i32 %38, i32* %9, align 4
  br label %39

39:                                               ; preds = %37, %24
  %40 = load i32, i32* %9, align 4
  ret i32 %40
}

; Function Attrs: mustprogress noinline nounwind optnone uwtable
define dso_local noundef i32 @_Z17increment_if_evenv() #0 {
  %1 = alloca %"struct.std::__atomic_base"*, align 8
  %2 = alloca i32*, align 8
  %3 = alloca i32, align 4
  %4 = alloca i32, align 4
  %5 = alloca i32, align 4
  %6 = alloca i32, align 4
  %7 = alloca i8, align 1
  %8 = alloca %"struct.std::__atomic_base"*, align 8
  %9 = alloca i32, align 4
  %10 = alloca i32, align 4
  %11 = alloca i32, align 4
  %12 = alloca i32, align 4
  %13 = alloca i32, align 4
  store %"struct.std::__atomic_base"* bitcast ({ i32 }* @shared_value to %"struct.std::__atomic_base"*), %"struct.std::__atomic_base"** %8, align 8
  store i32 0, i32* %9, align 4
  %14 = load %"struct.std::__atomic_base"*, %"struct.std::__atomic_base"** %8, align 8
  %15 = load i32, i32* %9, align 4
  %16 = call noundef i32 @_ZStanSt12memory_orderSt23__memory_order_modifier(i32 noundef %15, i32 noundef 65535) #5
  store i32 %16, i32* %10, align 4
  %17 = getelementptr inbounds %"struct.std::__atomic_base", %"struct.std::__atomic_base"* %14, i32 0, i32 0
  %18 = load i32, i32* %9, align 4
  switch i32 %18, label %19 [
    i32 1, label %21
    i32 2, label %21
    i32 5, label %23
  ]

19:                                               ; preds = %0
  %20 = load atomic i32, i32* %17 monotonic, align 4
  store i32 %20, i32* %11, align 4
  br label %25

21:                                               ; preds = %0, %0
  %22 = load atomic i32, i32* %17 acquire, align 4
  store i32 %22, i32* %11, align 4
  br label %25

23:                                               ; preds = %0
  %24 = load atomic i32, i32* %17 seq_cst, align 4
  store i32 %24, i32* %11, align 4
  br label %25

25:                                               ; preds = %19, %21, %23
  %26 = load i32, i32* %11, align 4
  store i32 %26, i32* %13, align 4
  br label %27

27:                                               ; preds = %191, %25
  %28 = load i32, i32* %13, align 4
  %29 = and i32 %28, 1
  %30 = icmp eq i32 %29, 0
  br i1 %30, label %31, label %192

31:                                               ; preds = %27
  %32 = load i32, i32* %13, align 4
  %33 = add nsw i32 %32, 1
  store %"struct.std::__atomic_base"* bitcast ({ i32 }* @shared_value to %"struct.std::__atomic_base"*), %"struct.std::__atomic_base"** %1, align 8
  store i32* %13, i32** %2, align 8
  store i32 %33, i32* %3, align 4
  store i32 4, i32* %4, align 4
  store i32 0, i32* %5, align 4
  %34 = load %"struct.std::__atomic_base"*, %"struct.std::__atomic_base"** %1, align 8
  %35 = getelementptr inbounds %"struct.std::__atomic_base", %"struct.std::__atomic_base"* %34, i32 0, i32 0
  %36 = load i32, i32* %4, align 4
  %37 = load i32*, i32** %2, align 8
  %38 = load i32, i32* %3, align 4
  store i32 %38, i32* %6, align 4
  %39 = load i32, i32* %5, align 4
  switch i32 %36, label %40 [
    i32 1, label %41
    i32 2, label %41
    i32 3, label %42
    i32 4, label %43
    i32 5, label %44
  ]

40:                                               ; preds = %31
  switch i32 %39, label %45 [
    i32 1, label %51
    i32 2, label %51
    i32 5, label %57
  ]

41:                                               ; preds = %31, %31
  switch i32 %39, label %73 [
    i32 1, label %79
    i32 2, label %79
    i32 5, label %85
  ]

42:                                               ; preds = %31
  switch i32 %39, label %101 [
    i32 1, label %107
    i32 2, label %107
    i32 5, label %113
  ]

43:                                               ; preds = %31
  switch i32 %39, label %129 [
    i32 1, label %135
    i32 2, label %135
    i32 5, label %141
  ]

44:                                               ; preds = %31
  switch i32 %39, label %157 [
    i32 1, label %163
    i32 2, label %163
    i32 5, label %169
  ]

45:                                               ; preds = %40
  %46 = load i32, i32* %37, align 4
  %47 = load i32, i32* %6, align 4
  %48 = cmpxchg weak i32* %35, i32 %46, i32 %47 monotonic monotonic, align 4
  %49 = extractvalue { i32, i1 } %48, 0
  %50 = extractvalue { i32, i1 } %48, 1
  br i1 %50, label %65, label %64

51:                                               ; preds = %40, %40
  %52 = load i32, i32* %37, align 4
  %53 = load i32, i32* %6, align 4
  %54 = cmpxchg weak i32* %35, i32 %52, i32 %53 monotonic acquire, align 4
  %55 = extractvalue { i32, i1 } %54, 0
  %56 = extractvalue { i32, i1 } %54, 1
  br i1 %56, label %68, label %67

57:                                               ; preds = %40
  %58 = load i32, i32* %37, align 4
  %59 = load i32, i32* %6, align 4
  %60 = cmpxchg weak i32* %35, i32 %58, i32 %59 monotonic seq_cst, align 4
  %61 = extractvalue { i32, i1 } %60, 0
  %62 = extractvalue { i32, i1 } %60, 1
  br i1 %62, label %71, label %70

63:                                               ; preds = %71, %68, %65
  br label %185

64:                                               ; preds = %45
  store i32 %49, i32* %37, align 4
  br label %65

65:                                               ; preds = %64, %45
  %66 = zext i1 %50 to i8
  store i8 %66, i8* %7, align 1
  br label %63

67:                                               ; preds = %51
  store i32 %55, i32* %37, align 4
  br label %68

68:                                               ; preds = %67, %51
  %69 = zext i1 %56 to i8
  store i8 %69, i8* %7, align 1
  br label %63

70:                                               ; preds = %57
  store i32 %61, i32* %37, align 4
  br label %71

71:                                               ; preds = %70, %57
  %72 = zext i1 %62 to i8
  store i8 %72, i8* %7, align 1
  br label %63

73:                                               ; preds = %41
  %74 = load i32, i32* %37, align 4
  %75 = load i32, i32* %6, align 4
  %76 = cmpxchg weak i32* %35, i32 %74, i32 %75 acquire monotonic, align 4
  %77 = extractvalue { i32, i1 } %76, 0
  %78 = extractvalue { i32, i1 } %76, 1
  br i1 %78, label %93, label %92

79:                                               ; preds = %41, %41
  %80 = load i32, i32* %37, align 4
  %81 = load i32, i32* %6, align 4
  %82 = cmpxchg weak i32* %35, i32 %80, i32 %81 acquire acquire, align 4
  %83 = extractvalue { i32, i1 } %82, 0
  %84 = extractvalue { i32, i1 } %82, 1
  br i1 %84, label %96, label %95

85:                                               ; preds = %41
  %86 = load i32, i32* %37, align 4
  %87 = load i32, i32* %6, align 4
  %88 = cmpxchg weak i32* %35, i32 %86, i32 %87 acquire seq_cst, align 4
  %89 = extractvalue { i32, i1 } %88, 0
  %90 = extractvalue { i32, i1 } %88, 1
  br i1 %90, label %99, label %98

91:                                               ; preds = %99, %96, %93
  br label %185

92:                                               ; preds = %73
  store i32 %77, i32* %37, align 4
  br label %93

93:                                               ; preds = %92, %73
  %94 = zext i1 %78 to i8
  store i8 %94, i8* %7, align 1
  br label %91

95:                                               ; preds = %79
  store i32 %83, i32* %37, align 4
  br label %96

96:                                               ; preds = %95, %79
  %97 = zext i1 %84 to i8
  store i8 %97, i8* %7, align 1
  br label %91

98:                                               ; preds = %85
  store i32 %89, i32* %37, align 4
  br label %99

99:                                               ; preds = %98, %85
  %100 = zext i1 %90 to i8
  store i8 %100, i8* %7, align 1
  br label %91

101:                                              ; preds = %42
  %102 = load i32, i32* %37, align 4
  %103 = load i32, i32* %6, align 4
  %104 = cmpxchg weak i32* %35, i32 %102, i32 %103 release monotonic, align 4
  %105 = extractvalue { i32, i1 } %104, 0
  %106 = extractvalue { i32, i1 } %104, 1
  br i1 %106, label %121, label %120

107:                                              ; preds = %42, %42
  %108 = load i32, i32* %37, align 4
  %109 = load i32, i32* %6, align 4
  %110 = cmpxchg weak i32* %35, i32 %108, i32 %109 release acquire, align 4
  %111 = extractvalue { i32, i1 } %110, 0
  %112 = extractvalue { i32, i1 } %110, 1
  br i1 %112, label %124, label %123

113:                                              ; preds = %42
  %114 = load i32, i32* %37, align 4
  %115 = load i32, i32* %6, align 4
  %116 = cmpxchg weak i32* %35, i32 %114, i32 %115 release seq_cst, align 4
  %117 = extractvalue { i32, i1 } %116, 0
  %118 = extractvalue { i32, i1 } %116, 1
  br i1 %118, label %127, label %126

119:                                              ; preds = %127, %124, %121
  br label %185

120:                                              ; preds = %101
  store i32 %105, i32* %37, align 4
  br label %121

121:                                              ; preds = %120, %101
  %122 = zext i1 %106 to i8
  store i8 %122, i8* %7, align 1
  br label %119

123:                                              ; preds = %107
  store i32 %111, i32* %37, align 4
  br label %124

124:                                              ; preds = %123, %107
  %125 = zext i1 %112 to i8
  store i8 %125, i8* %7, align 1
  br label %119

126:                                              ; preds = %113
  store i32 %117, i32* %37, align 4
  br label %127

127:                                              ; preds = %126, %113
  %128 = zext i1 %118 to i8
  store i8 %128, i8* %7, align 1
  br label %119

129:                                              ; preds = %43
  %130 = load i32, i32* %37, align 4
  %131 = load i32, i32* %6, align 4
  %132 = cmpxchg weak i32* %35, i32 %130, i32 %131 acq_rel monotonic, align 4
  %133 = extractvalue { i32, i1 } %132, 0
  %134 = extractvalue { i32, i1 } %132, 1
  br i1 %134, label %149, label %148

135:                                              ; preds = %43, %43
  %136 = load i32, i32* %37, align 4
  %137 = load i32, i32* %6, align 4
  %138 = cmpxchg weak i32* %35, i32 %136, i32 %137 acq_rel acquire, align 4
  %139 = extractvalue { i32, i1 } %138, 0
  %140 = extractvalue { i32, i1 } %138, 1
  br i1 %140, label %152, label %151

141:                                              ; preds = %43
  %142 = load i32, i32* %37, align 4
  %143 = load i32, i32* %6, align 4
  %144 = cmpxchg weak i32* %35, i32 %142, i32 %143 acq_rel seq_cst, align 4
  %145 = extractvalue { i32, i1 } %144, 0
  %146 = extractvalue { i32, i1 } %144, 1
  br i1 %146, label %155, label %154

147:                                              ; preds = %155, %152, %149
  br label %185

148:                                              ; preds = %129
  store i32 %133, i32* %37, align 4
  br label %149

149:                                              ; preds = %148, %129
  %150 = zext i1 %134 to i8
  store i8 %150, i8* %7, align 1
  br label %147

151:                                              ; preds = %135
  store i32 %139, i32* %37, align 4
  br label %152

152:                                              ; preds = %151, %135
  %153 = zext i1 %140 to i8
  store i8 %153, i8* %7, align 1
  br label %147

154:                                              ; preds = %141
  store i32 %145, i32* %37, align 4
  br label %155

155:                                              ; preds = %154, %141
  %156 = zext i1 %146 to i8
  store i8 %156, i8* %7, align 1
  br label %147

157:                                              ; preds = %44
  %158 = load i32, i32* %37, align 4
  %159 = load i32, i32* %6, align 4
  %160 = cmpxchg weak i32* %35, i32 %158, i32 %159 seq_cst monotonic, align 4
  %161 = extractvalue { i32, i1 } %160, 0
  %162 = extractvalue { i32, i1 } %160, 1
  br i1 %162, label %177, label %176

163:                                              ; preds = %44, %44
  %164 = load i32, i32* %37, align 4
  %165 = load i32, i32* %6, align 4
  %166 = cmpxchg weak i32* %35, i32 %164, i32 %165 seq_cst acquire, align 4
  %167 = extractvalue { i32, i1 } %166, 0
  %168 = extractvalue { i32, i1 } %166, 1
  br i1 %168, label %180, label %179

169:                                              ; preds = %44
  %170 = load i32, i32* %37, align 4
  %171 = load i32, i32* %6, align 4
  %172 = cmpxchg weak i32* %35, i32 %170, i32 %171 seq_cst seq_cst, align 4
  %173 = extractvalue { i32, i1 } %172, 0
  %174 = extractvalue { i32, i1 } %172, 1
  br i1 %174, label %183, label %182

175:                                              ; preds = %183, %180, %177
  br label %185

176:                                              ; preds = %157
  store i32 %161, i32* %37, align 4
  br label %177

177:                                              ; preds = %176, %157
  %178 = zext i1 %162 to i8
  store i8 %178, i8* %7, align 1
  br label %175

179:                                              ; preds = %163
  store i32 %167, i32* %37, align 4
  br label %180

180:                                              ; preds = %179, %163
  %181 = zext i1 %168 to i8
  store i8 %181, i8* %7, align 1
  br label %175

182:                                              ; preds = %169
  store i32 %173, i32* %37, align 4
  br label %183

183:                                              ; preds = %182, %169
  %184 = zext i1 %174 to i8
  store i8 %184, i8* %7, align 1
  br label %175

185:                                              ; preds = %63, %91, %119, %147, %175
  %186 = load i8, i8* %7, align 1
  %187 = trunc i8 %186 to i1
  br i1 %187, label %188, label %191

188:                                              ; preds = %185
  %189 = load i32, i32* %13, align 4
  %190 = add nsw i32 %189, 1
  store i32 %190, i32* %12, align 4
  br label %194

191:                                              ; preds = %185
  br label %27, !llvm.loop !6

192:                                              ; preds = %27
  %193 = load i32, i32* %13, align 4
  store i32 %193, i32* %12, align 4
  br label %194

194:                                              ; preds = %192, %188
  %195 = load i32, i32* %12, align 4
  ret i32 %195
}

; Function Attrs: mustprogress noinline norecurse optnone uwtable
define dso_local noundef i32 @main() #1 {
  %1 = alloca i32, align 4
  %2 = alloca i32, align 4
  call void @_Z7publishi(i32 noundef 40)
  %3 = call noundef i32 @_Z7consumev()
  store i32 %3, i32* %1, align 4
  %4 = call noundef i32 @_Z17increment_if_evenv()
  store i32 %4, i32* %2, align 4
  %5 = load i32, i32* %1, align 4
  %6 = load i32, i32* %2, align 4
  %7 = call i32 (i8*, ...) @printf(i8* noundef getelementptr inbounds ([31 x i8], [31 x i8]* @.str, i64 0, i64 0), i32 noundef %5, i32 noundef %6)
  ret i32 0
}

declare i32 @printf(i8* noundef, ...) #2

; Function Attrs: mustprogress noinline nounwind optnone uwtable
define linkonce_odr dso_local noundef i32 @_ZStanSt12memory_orderSt23__memory_order_modifier(i32 noundef %0, i32 noundef %1) #0 comdat {
  %3 = alloca i32, align 4
  %4 = alloca i32, align 4
  store i32 %0, i32* %3, align 4
  store i32 %1, i32* %4, align 4
  %5 = load i32, i32* %3, align 4
  %6 = load i32, i32* %4, align 4
  %7 = and i32 %5, %6
  ret i32 %7
}

declare i32 @__gxx_personality_v0(...)

; Function Attrs: noinline noreturn nounwind
define linkonce_odr hidden void @__clang_call_terminate(i8* %0) #3 comdat {
  %2 = call i8* @__cxa_begin_catch(i8* %0) #5
  call void @_ZSt9terminatev() #4
  unreachable
}

declare i8* @__cxa_begin_catch(i8*)

declare void @_ZSt9terminatev()

attributes #0 = { mustprogress noinline nounwind optnone uwtable "frame-pointer"="all" "min-legal-vector-width"="0" "no-trapping-math"="true" "stack-protector-buffer-size"="8" "target-cpu"="x86-64" "target-features"="+cx8,+fxsr,+mmx,+sse,+sse2,+x87" "tune-cpu"="generic" }
attributes #1 = { mustprogress noinline norecurse optnone uwtable "frame-pointer"="all" "min-legal-vector-width"="0" "no-trapping-math"="true" "stack-protector-buffer-size"="8" "target-cpu"="x86-64" "target-features"="+cx8,+fxsr,+mmx,+sse,+sse2,+x87" "tune-cpu"="generic" }
attributes #2 = { "frame-pointer"="all" "no-trapping-math"="true" "stack-protector-buffer-size"="8" "target-cpu"="x86-64" "target-features"="+cx8,+fxsr,+mmx,+sse,+sse2,+x87" "tune-cpu"="generic" }
attributes #3 = { noinline noreturn nounwind }
attributes #4 = { noreturn nounwind }
attributes #5 = { nounwind }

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
