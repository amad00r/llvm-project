; ModuleID = 'reproducer.c'
source_filename = "reproducer.c"
target datalayout = "e-m:e-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-unknown-linux-gnu"

%struct.ident_t = type { i32, i32, i32, i32, ptr }

@0 = private unnamed_addr constant [23 x i8] c";unknown;unknown;0;0;;\00", align 1
@1 = private unnamed_addr constant %struct.ident_t { i32 0, i32 2050, i32 0, i32 22, ptr @0 }, align 8
@2 = private unnamed_addr constant %struct.ident_t { i32 0, i32 514, i32 0, i32 22, ptr @0 }, align 8
@3 = private unnamed_addr constant %struct.ident_t { i32 0, i32 2, i32 0, i32 22, ptr @0 }, align 8

; Function Attrs: noinline nounwind optnone uwtable
define dso_local void @foo(ptr noundef %V, i32 noundef %N) #0 {
entry:
  %V.addr = alloca ptr, align 8
  %N.addr = alloca i32, align 4
  store ptr %V, ptr %V.addr, align 8
  store i32 %N, ptr %N.addr, align 4
  call void (ptr, i32, ptr, ...) @__kmpc_fork_teams(ptr @3, i32 2, ptr @foo.omp_outlined, ptr %N.addr, ptr %V.addr)
  ret void
}

; Function Attrs: noinline norecurse nounwind optnone uwtable
define internal void @foo.omp_outlined(ptr noalias noundef %.global_tid., ptr noalias noundef %.bound_tid., ptr noundef nonnull align 4 dereferenceable(4) %N, ptr noundef nonnull align 8 dereferenceable(8) %V) #1 {
entry:
  %.global_tid..addr = alloca ptr, align 8
  %.bound_tid..addr = alloca ptr, align 8
  %N.addr = alloca ptr, align 8
  %V.addr = alloca ptr, align 8
  %.omp.iv = alloca i32, align 4
  %tmp = alloca i32, align 4
  %.capture_expr. = alloca i32, align 4
  %.capture_expr.1 = alloca i32, align 4
  %i = alloca i32, align 4
  %.omp.comb.lb = alloca i32, align 4
  %.omp.comb.ub = alloca i32, align 4
  %.omp.stride = alloca i32, align 4
  %.omp.is_last = alloca i32, align 4
  %i3 = alloca i32, align 4
  store ptr %.global_tid., ptr %.global_tid..addr, align 8
  store ptr %.bound_tid., ptr %.bound_tid..addr, align 8
  store ptr %N, ptr %N.addr, align 8
  store ptr %V, ptr %V.addr, align 8
  %0 = load ptr, ptr %N.addr, align 8, !nonnull !7, !align !8
  %1 = load ptr, ptr %V.addr, align 8, !nonnull !7, !align !9
  %2 = load i32, ptr %0, align 4
  store i32 %2, ptr %.capture_expr., align 4
  %3 = load i32, ptr %.capture_expr., align 4
  %sub = sub nsw i32 %3, 0
  %div = sdiv i32 %sub, 1
  %sub2 = sub nsw i32 %div, 1
  store i32 %sub2, ptr %.capture_expr.1, align 4
  store i32 0, ptr %i, align 4
  %4 = load i32, ptr %.capture_expr., align 4
  %cmp = icmp slt i32 0, %4
  br i1 %cmp, label %omp.precond.then, label %omp.precond.end

omp.precond.then:                                 ; preds = %entry
  store i32 0, ptr %.omp.comb.lb, align 4
  %5 = load i32, ptr %.capture_expr.1, align 4
  store i32 %5, ptr %.omp.comb.ub, align 4
  store i32 1, ptr %.omp.stride, align 4
  store i32 0, ptr %.omp.is_last, align 4
  %6 = load ptr, ptr %.global_tid..addr, align 8
  %7 = load i32, ptr %6, align 4
  call void @__kmpc_for_static_init_4(ptr @1, i32 %7, i32 92, ptr %.omp.is_last, ptr %.omp.comb.lb, ptr %.omp.comb.ub, ptr %.omp.stride, i32 1, i32 1)
  %8 = load i32, ptr %.omp.comb.ub, align 4
  %9 = load i32, ptr %.capture_expr.1, align 4
  %cmp4 = icmp sgt i32 %8, %9
  br i1 %cmp4, label %cond.true, label %cond.false

cond.true:                                        ; preds = %omp.precond.then
  %10 = load i32, ptr %.capture_expr.1, align 4
  br label %cond.end

cond.false:                                       ; preds = %omp.precond.then
  %11 = load i32, ptr %.omp.comb.ub, align 4
  br label %cond.end

cond.end:                                         ; preds = %cond.false, %cond.true
  %cond = phi i32 [ %10, %cond.true ], [ %11, %cond.false ]
  store i32 %cond, ptr %.omp.comb.ub, align 4
  %12 = load i32, ptr %.omp.comb.lb, align 4
  store i32 %12, ptr %.omp.iv, align 4
  br label %omp.inner.for.cond

omp.inner.for.cond:                               ; preds = %omp.inner.for.inc, %cond.end
  %13 = load i32, ptr %.omp.iv, align 4
  %14 = load i32, ptr %.omp.comb.ub, align 4
  %cmp5 = icmp sle i32 %13, %14
  br i1 %cmp5, label %omp.inner.for.body, label %omp.inner.for.end

omp.inner.for.body:                               ; preds = %omp.inner.for.cond
  %15 = load i32, ptr %.omp.comb.lb, align 4
  %16 = zext i32 %15 to i64
  %17 = load i32, ptr %.omp.comb.ub, align 4
  %18 = zext i32 %17 to i64
  call void (ptr, i32, ptr, ...) @__kmpc_fork_call(ptr @3, i32 4, ptr @foo.omp_outlined.omp_outlined, i64 %16, i64 %18, ptr %0, ptr %1)
  br label %omp.inner.for.inc

omp.inner.for.inc:                                ; preds = %omp.inner.for.body
  %19 = load i32, ptr %.omp.iv, align 4
  %20 = load i32, ptr %.omp.stride, align 4
  %add = add nsw i32 %19, %20
  store i32 %add, ptr %.omp.iv, align 4
  br label %omp.inner.for.cond

omp.inner.for.end:                                ; preds = %omp.inner.for.cond
  br label %omp.loop.exit

omp.loop.exit:                                    ; preds = %omp.inner.for.end
  %21 = load ptr, ptr %.global_tid..addr, align 8
  %22 = load i32, ptr %21, align 4
  call void @__kmpc_for_static_fini(ptr @1, i32 %22)
  br label %omp.precond.end

omp.precond.end:                                  ; preds = %omp.loop.exit, %entry
  ret void
}

; Function Attrs: nounwind
declare void @__kmpc_for_static_init_4(ptr, i32, i32, ptr, ptr, ptr, ptr, i32, i32) #2

; Function Attrs: noinline nounwind optnone uwtable
define internal void @foo.omp_outlined.omp_outlined(ptr noalias noundef %.global_tid., ptr noalias noundef %.bound_tid., i64 noundef %.previous.lb., i64 noundef %.previous.ub., ptr noundef nonnull align 4 dereferenceable(4) %N, ptr noundef nonnull align 8 dereferenceable(8) %V) #0 {
entry:
  %.global_tid..addr = alloca ptr, align 8
  %.bound_tid..addr = alloca ptr, align 8
  %.previous.lb..addr = alloca i64, align 8
  %.previous.ub..addr = alloca i64, align 8
  %N.addr = alloca ptr, align 8
  %V.addr = alloca ptr, align 8
  %.omp.iv = alloca i32, align 4
  %tmp = alloca i32, align 4
  %.capture_expr. = alloca i32, align 4
  %.capture_expr.1 = alloca i32, align 4
  %i = alloca i32, align 4
  %.omp.lb = alloca i32, align 4
  %.omp.ub = alloca i32, align 4
  %.omp.stride = alloca i32, align 4
  %.omp.is_last = alloca i32, align 4
  %i4 = alloca i32, align 4
  store ptr %.global_tid., ptr %.global_tid..addr, align 8
  store ptr %.bound_tid., ptr %.bound_tid..addr, align 8
  store i64 %.previous.lb., ptr %.previous.lb..addr, align 8
  store i64 %.previous.ub., ptr %.previous.ub..addr, align 8
  store ptr %N, ptr %N.addr, align 8
  store ptr %V, ptr %V.addr, align 8
  %0 = load ptr, ptr %N.addr, align 8, !nonnull !7, !align !8
  %1 = load ptr, ptr %V.addr, align 8, !nonnull !7, !align !9
  %2 = load i32, ptr %0, align 4
  store i32 %2, ptr %.capture_expr., align 4
  %3 = load i32, ptr %.capture_expr., align 4
  %sub = sub nsw i32 %3, 0
  %div = sdiv i32 %sub, 1
  %sub2 = sub nsw i32 %div, 1
  store i32 %sub2, ptr %.capture_expr.1, align 4
  store i32 0, ptr %i, align 4
  %4 = load i32, ptr %.capture_expr., align 4
  %cmp = icmp slt i32 0, %4
  br i1 %cmp, label %omp.precond.then, label %omp.precond.end

omp.precond.then:                                 ; preds = %entry
  store i32 0, ptr %.omp.lb, align 4
  %5 = load i32, ptr %.capture_expr.1, align 4
  store i32 %5, ptr %.omp.ub, align 4
  %6 = load i64, ptr %.previous.lb..addr, align 8
  %conv = trunc i64 %6 to i32
  %7 = load i64, ptr %.previous.ub..addr, align 8
  %conv3 = trunc i64 %7 to i32
  store i32 %conv, ptr %.omp.lb, align 4
  store i32 %conv3, ptr %.omp.ub, align 4
  store i32 1, ptr %.omp.stride, align 4
  store i32 0, ptr %.omp.is_last, align 4
  %8 = load ptr, ptr %.global_tid..addr, align 8
  %9 = load i32, ptr %8, align 4
  call void @__kmpc_for_static_init_4(ptr @2, i32 %9, i32 34, ptr %.omp.is_last, ptr %.omp.lb, ptr %.omp.ub, ptr %.omp.stride, i32 1, i32 1)
  %10 = load i32, ptr %.omp.ub, align 4
  %11 = load i32, ptr %.capture_expr.1, align 4
  %cmp5 = icmp sgt i32 %10, %11
  br i1 %cmp5, label %cond.true, label %cond.false

cond.true:                                        ; preds = %omp.precond.then
  %12 = load i32, ptr %.capture_expr.1, align 4
  br label %cond.end

cond.false:                                       ; preds = %omp.precond.then
  %13 = load i32, ptr %.omp.ub, align 4
  br label %cond.end

cond.end:                                         ; preds = %cond.false, %cond.true
  %cond = phi i32 [ %12, %cond.true ], [ %13, %cond.false ]
  store i32 %cond, ptr %.omp.ub, align 4
  %14 = load i32, ptr %.omp.lb, align 4
  store i32 %14, ptr %.omp.iv, align 4
  br label %omp.inner.for.cond

omp.inner.for.cond:                               ; preds = %omp.inner.for.inc, %cond.end
  %15 = load i32, ptr %.omp.iv, align 4
  %16 = load i32, ptr %.omp.ub, align 4
  %cmp7 = icmp sle i32 %15, %16
  br i1 %cmp7, label %omp.inner.for.body, label %omp.inner.for.end

omp.inner.for.body:                               ; preds = %omp.inner.for.cond
  %17 = load i32, ptr %.omp.iv, align 4
  %mul = mul nsw i32 %17, 1
  %add = add nsw i32 0, %mul
  store i32 %add, ptr %i4, align 4
  %18 = load ptr, ptr %1, align 8
  %19 = load i32, ptr %i4, align 4
  %idxprom = sext i32 %19 to i64
  %arrayidx = getelementptr inbounds float, ptr %18, i64 %idxprom
  %20 = load float, ptr %arrayidx, align 4
  %inc = fadd float %20, 1.000000e+00
  store float %inc, ptr %arrayidx, align 4
  br label %omp.body.continue

omp.body.continue:                                ; preds = %omp.inner.for.body
  br label %omp.inner.for.inc

omp.inner.for.inc:                                ; preds = %omp.body.continue
  %21 = load i32, ptr %.omp.iv, align 4
  %add9 = add nsw i32 %21, 1
  store i32 %add9, ptr %.omp.iv, align 4
  br label %omp.inner.for.cond

omp.inner.for.end:                                ; preds = %omp.inner.for.cond
  br label %omp.loop.exit

omp.loop.exit:                                    ; preds = %omp.inner.for.end
  %22 = load ptr, ptr %.global_tid..addr, align 8
  %23 = load i32, ptr %22, align 4
  call void @__kmpc_for_static_fini(ptr @2, i32 %23)
  br label %omp.precond.end

omp.precond.end:                                  ; preds = %omp.loop.exit, %entry
  ret void
}

; Function Attrs: nounwind
declare void @__kmpc_for_static_fini(ptr, i32) #2

; Function Attrs: nounwind
declare !callback !10 void @__kmpc_fork_call(ptr, i32, ptr, ...) #2

; Function Attrs: nounwind
declare !callback !10 void @__kmpc_fork_teams(ptr, i32, ptr, ...) #2

attributes #0 = { noinline nounwind optnone uwtable "frame-pointer"="all" "min-legal-vector-width"="0" "no-trapping-math"="true" "stack-protector-buffer-size"="8" "target-cpu"="x86-64" "target-features"="+cmov,+cx8,+fxsr,+mmx,+sse,+sse2,+x87" "tune-cpu"="generic" }
attributes #1 = { noinline norecurse nounwind optnone uwtable "frame-pointer"="all" "min-legal-vector-width"="0" "no-trapping-math"="true" "stack-protector-buffer-size"="8" "target-cpu"="x86-64" "target-features"="+cmov,+cx8,+fxsr,+mmx,+sse,+sse2,+x87" "tune-cpu"="generic" }
attributes #2 = { nounwind }

!llvm.module.flags = !{!0, !1, !2, !3, !4, !5}
!llvm.ident = !{!6}

!0 = !{i32 2, !"debugger-tuning", !"gdb"}
!1 = !{i32 7, !"openmp", i32 51}
!2 = !{i32 8, !"PIC Level", i32 2}
!3 = !{i32 7, !"PIE Level", i32 2}
!4 = !{i32 7, !"uwtable", i32 2}
!5 = !{i32 7, !"frame-pointer", i32 2}
!6 = !{!"clang version 24.0.0git (https://github.com/amad00r/llvm-project.git 6f4196219399a3502cea3beb2d0c8c28b2241649)"}
!7 = !{}
!8 = !{i64 4}
!9 = !{i64 8}
!10 = !{!11}
!11 = !{i64 2, i64 -1, i64 -1, i1 true}
