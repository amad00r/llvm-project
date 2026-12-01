; ModuleID = 'reproducer.c'
source_filename = "reproducer.c"
target datalayout = "e-m:e-p:64:64-p1:64:64-p2:32:32-p3:32:32-p4:64:64-p5:32:32-p6:32:32-p7:160:256:256:32-p8:128:128:128:48-p9:192:256:256:32-p10:32:32-p11:32:32-p12:32:32-p13:32:32-p14:32:32-p15:32:32-i64:64-v16:16-v24:32-v32:32-v48:64-v96:128-v192:256-v256:256-v512:512-v1024:1024-v2048:2048-n32:64-S32-A5-G1-ni:7:8:9"
target triple = "amdgpu9.0a-amd-amdhsa"

%struct.ident_t = type { i32, i32, i32, i32, ptr }
%struct.DynamicEnvironmentTy = type { i16 }
%struct.KernelEnvironmentTy = type { %struct.ConfigurationEnvironmentTy, ptr, ptr }
%struct.ConfigurationEnvironmentTy = type { i8, i8, i8, i32, i32, i32, i32, i32 }

@__omp_rtl_debug_kind = weak_odr hidden addrspace(1) constant i32 0
@__omp_rtl_assume_teams_oversubscription = weak_odr hidden addrspace(1) constant i32 0
@__omp_rtl_assume_threads_oversubscription = weak_odr hidden addrspace(1) constant i32 0
@__omp_rtl_assume_no_thread_state = weak_odr hidden addrspace(1) constant i32 0
@__omp_rtl_assume_no_nested_parallelism = weak_odr hidden addrspace(1) constant i32 0
@0 = private unnamed_addr addrspace(1) constant [23 x i8] c";unknown;unknown;0;0;;\00", align 1
@1 = private unnamed_addr addrspace(1) constant %struct.ident_t { i32 0, i32 2, i32 0, i32 22, ptr addrspacecast (ptr addrspace(1) @0 to ptr) }, align 8
@__omp_offloading_54_4234fca_foo_l11_dynamic_environment = weak_odr protected addrspace(1) global %struct.DynamicEnvironmentTy zeroinitializer
@__omp_offloading_54_4234fca_foo_l11_kernel_environment = weak_odr protected addrspace(1) constant %struct.KernelEnvironmentTy { %struct.ConfigurationEnvironmentTy { i8 0, i8 1, i8 2, i32 1, i32 256, i32 0, i32 0, i32 0 }, ptr addrspacecast (ptr addrspace(1) @1 to ptr), ptr addrspacecast (ptr addrspace(1) @__omp_offloading_54_4234fca_foo_l11_dynamic_environment to ptr) }
@2 = private unnamed_addr addrspace(1) constant %struct.ident_t { i32 0, i32 2050, i32 0, i32 22, ptr addrspacecast (ptr addrspace(1) @0 to ptr) }, align 8
@3 = private unnamed_addr addrspace(1) constant %struct.ident_t { i32 0, i32 514, i32 0, i32 22, ptr addrspacecast (ptr addrspace(1) @0 to ptr) }, align 8

; Function Attrs: convergent mustprogress noinline norecurse nounwind optnone uwtable
define weak_odr protected amdgpu_kernel void @__omp_offloading_54_4234fca_foo_l11(i64 noundef %N, ptr noundef %V, ptr noalias noundef %dyn_ptr) #0 {
entry:
  %N.addr = alloca i64, align 8, addrspace(5)
  %V.addr = alloca ptr, align 8, addrspace(5)
  %dyn_ptr.addr = alloca ptr, align 8, addrspace(5)
  %N.casted = alloca i64, align 8, addrspace(5)
  %.zero.addr = alloca i32, align 4, addrspace(5)
  %.threadid_temp. = alloca i32, align 4, addrspace(5)
  %N.addr.ascast = addrspacecast ptr addrspace(5) %N.addr to ptr
  %V.addr.ascast = addrspacecast ptr addrspace(5) %V.addr to ptr
  %dyn_ptr.addr.ascast = addrspacecast ptr addrspace(5) %dyn_ptr.addr to ptr
  %.zero.addr.ascast = addrspacecast ptr addrspace(5) %.zero.addr to ptr
  store i64 %N, ptr %N.addr.ascast, align 8
  store ptr %V, ptr %V.addr.ascast, align 8
  store ptr %dyn_ptr, ptr %dyn_ptr.addr.ascast, align 8
  %0 = call i32 @__kmpc_target_init(ptr addrspacecast (ptr addrspace(1) @__omp_offloading_54_4234fca_foo_l11_kernel_environment to ptr), ptr %dyn_ptr)
  %exec_user_code = icmp eq i32 %0, -1
  br i1 %exec_user_code, label %user_code.entry, label %worker.exit

user_code.entry:                                  ; preds = %entry
  %1 = call i32 @__kmpc_global_thread_num(ptr addrspacecast (ptr addrspace(1) @1 to ptr))
  %2 = load i32, ptr %N.addr.ascast, align 4
  store i32 %2, ptr addrspace(5) %N.casted, align 4
  %3 = load i64, ptr addrspace(5) %N.casted, align 8
  %4 = load ptr, ptr %V.addr.ascast, align 8
  store i32 0, ptr %.zero.addr.ascast, align 4
  store i32 %1, ptr addrspace(5) %.threadid_temp., align 4
  %5 = addrspacecast ptr addrspace(5) %.threadid_temp. to ptr
  call void @__omp_offloading_54_4234fca_foo_l11_omp_outlined(ptr %5, ptr %.zero.addr.ascast, i64 %3, ptr %4) #2
  call void @__kmpc_target_deinit()
  ret void

worker.exit:                                      ; preds = %entry
  ret void
}

declare i32 @__kmpc_target_init(ptr, ptr)

; Function Attrs: convergent noinline norecurse nounwind optnone uwtable
define internal void @__omp_offloading_54_4234fca_foo_l11_omp_outlined(ptr noalias noundef %.global_tid., ptr noalias noundef %.bound_tid., i64 noundef %N, ptr noundef %V) #1 {
entry:
  %.global_tid..addr = alloca ptr, align 8, addrspace(5)
  %.bound_tid..addr = alloca ptr, align 8, addrspace(5)
  %N.addr = alloca i64, align 8, addrspace(5)
  %V.addr = alloca ptr, align 8, addrspace(5)
  %.omp.iv = alloca i32, align 4, addrspace(5)
  %tmp = alloca i32, align 4, addrspace(5)
  %.capture_expr. = alloca i32, align 4, addrspace(5)
  %.capture_expr.1 = alloca i32, align 4, addrspace(5)
  %i = alloca i32, align 4, addrspace(5)
  %.omp.comb.lb = alloca i32, align 4, addrspace(5)
  %.omp.comb.ub = alloca i32, align 4, addrspace(5)
  %.omp.stride = alloca i32, align 4, addrspace(5)
  %.omp.is_last = alloca i32, align 4, addrspace(5)
  %i3 = alloca i32, align 4, addrspace(5)
  %N.casted = alloca i64, align 8, addrspace(5)
  %captured_vars_addrs = alloca [4 x ptr], align 8, addrspace(5)
  %.global_tid..addr.ascast = addrspacecast ptr addrspace(5) %.global_tid..addr to ptr
  %.bound_tid..addr.ascast = addrspacecast ptr addrspace(5) %.bound_tid..addr to ptr
  %N.addr.ascast = addrspacecast ptr addrspace(5) %N.addr to ptr
  %V.addr.ascast = addrspacecast ptr addrspace(5) %V.addr to ptr
  %.omp.iv.ascast = addrspacecast ptr addrspace(5) %.omp.iv to ptr
  %tmp.ascast = addrspacecast ptr addrspace(5) %tmp to ptr
  %.capture_expr..ascast = addrspacecast ptr addrspace(5) %.capture_expr. to ptr
  %.capture_expr.1.ascast = addrspacecast ptr addrspace(5) %.capture_expr.1 to ptr
  %i.ascast = addrspacecast ptr addrspace(5) %i to ptr
  %.omp.comb.lb.ascast = addrspacecast ptr addrspace(5) %.omp.comb.lb to ptr
  %.omp.comb.ub.ascast = addrspacecast ptr addrspace(5) %.omp.comb.ub to ptr
  %.omp.stride.ascast = addrspacecast ptr addrspace(5) %.omp.stride to ptr
  %.omp.is_last.ascast = addrspacecast ptr addrspace(5) %.omp.is_last to ptr
  %i3.ascast = addrspacecast ptr addrspace(5) %i3 to ptr
  %captured_vars_addrs.ascast = addrspacecast ptr addrspace(5) %captured_vars_addrs to ptr
  store ptr %.global_tid., ptr %.global_tid..addr.ascast, align 8
  store ptr %.bound_tid., ptr %.bound_tid..addr.ascast, align 8
  store i64 %N, ptr %N.addr.ascast, align 8
  store ptr %V, ptr %V.addr.ascast, align 8
  %0 = load i32, ptr %N.addr.ascast, align 4
  store i32 %0, ptr %.capture_expr..ascast, align 4
  %1 = load i32, ptr %.capture_expr..ascast, align 4
  %sub = sub nsw i32 %1, 0
  %div = sdiv i32 %sub, 1
  %sub2 = sub nsw i32 %div, 1
  store i32 %sub2, ptr %.capture_expr.1.ascast, align 4
  store i32 0, ptr %i.ascast, align 4
  %2 = load i32, ptr %.capture_expr..ascast, align 4
  %cmp = icmp slt i32 0, %2
  br i1 %cmp, label %omp.precond.then, label %omp.precond.end

omp.precond.then:                                 ; preds = %entry
  store i32 0, ptr %.omp.comb.lb.ascast, align 4
  %3 = load i32, ptr %.capture_expr.1.ascast, align 4
  store i32 %3, ptr %.omp.comb.ub.ascast, align 4
  store i32 1, ptr %.omp.stride.ascast, align 4
  store i32 0, ptr %.omp.is_last.ascast, align 4
  %nvptx_num_threads = call i32 @__kmpc_get_hardware_num_threads_in_block()
  %4 = load ptr, ptr %.global_tid..addr.ascast, align 8
  %5 = load i32, ptr %4, align 4
  call void @__kmpc_distribute_static_init_4(ptr addrspacecast (ptr addrspace(1) @2 to ptr), i32 %5, i32 91, ptr %.omp.is_last.ascast, ptr %.omp.comb.lb.ascast, ptr %.omp.comb.ub.ascast, ptr %.omp.stride.ascast, i32 1, i32 %nvptx_num_threads)
  %6 = load i32, ptr %.omp.comb.ub.ascast, align 4
  %7 = load i32, ptr %.capture_expr.1.ascast, align 4
  %cmp4 = icmp sgt i32 %6, %7
  br i1 %cmp4, label %cond.true, label %cond.false

cond.true:                                        ; preds = %omp.precond.then
  %8 = load i32, ptr %.capture_expr.1.ascast, align 4
  br label %cond.end

cond.false:                                       ; preds = %omp.precond.then
  %9 = load i32, ptr %.omp.comb.ub.ascast, align 4
  br label %cond.end

cond.end:                                         ; preds = %cond.false, %cond.true
  %cond = phi i32 [ %8, %cond.true ], [ %9, %cond.false ]
  store i32 %cond, ptr %.omp.comb.ub.ascast, align 4
  %10 = load i32, ptr %.omp.comb.lb.ascast, align 4
  store i32 %10, ptr %.omp.iv.ascast, align 4
  br label %omp.inner.for.cond

omp.inner.for.cond:                               ; preds = %cond.end12, %cond.end
  %11 = load i32, ptr %.omp.iv.ascast, align 4
  %12 = load i32, ptr %.capture_expr.1.ascast, align 4
  %add = add nsw i32 %12, 1
  %cmp5 = icmp slt i32 %11, %add
  br i1 %cmp5, label %omp.inner.for.body, label %omp.inner.for.end

omp.inner.for.body:                               ; preds = %omp.inner.for.cond
  %13 = load i32, ptr %.omp.comb.lb.ascast, align 4
  %14 = zext i32 %13 to i64
  %15 = load i32, ptr %.omp.comb.ub.ascast, align 4
  %16 = zext i32 %15 to i64
  %17 = load i32, ptr %N.addr.ascast, align 4
  store i32 %17, ptr addrspace(5) %N.casted, align 4
  %18 = load i64, ptr addrspace(5) %N.casted, align 8
  %19 = load ptr, ptr %V.addr.ascast, align 8
  %20 = getelementptr inbounds [4 x ptr], ptr %captured_vars_addrs.ascast, i64 0, i64 0
  %21 = inttoptr i64 %14 to ptr
  store ptr %21, ptr %20, align 8
  %22 = getelementptr inbounds [4 x ptr], ptr %captured_vars_addrs.ascast, i64 0, i64 1
  %23 = inttoptr i64 %16 to ptr
  store ptr %23, ptr %22, align 8
  %24 = getelementptr inbounds [4 x ptr], ptr %captured_vars_addrs.ascast, i64 0, i64 2
  %25 = inttoptr i64 %18 to ptr
  store ptr %25, ptr %24, align 8
  %26 = getelementptr inbounds [4 x ptr], ptr %captured_vars_addrs.ascast, i64 0, i64 3
  store ptr %19, ptr %26, align 8
  %27 = load ptr, ptr %.global_tid..addr.ascast, align 8
  %28 = load i32, ptr %27, align 4
  call void @__kmpc_parallel_60(ptr addrspacecast (ptr addrspace(1) @1 to ptr), i32 %28, i32 1, i32 -1, i32 -1, ptr @__omp_offloading_54_4234fca_foo_l11_omp_outlined_omp_outlined, ptr null, ptr %captured_vars_addrs.ascast, i64 4, i32 0)
  br label %omp.inner.for.inc

omp.inner.for.inc:                                ; preds = %omp.inner.for.body
  %29 = load i32, ptr %.omp.iv.ascast, align 4
  %30 = load i32, ptr %.omp.stride.ascast, align 4
  %add6 = add nsw i32 %29, %30
  store i32 %add6, ptr %.omp.iv.ascast, align 4
  %31 = load i32, ptr %.omp.comb.lb.ascast, align 4
  %32 = load i32, ptr %.omp.stride.ascast, align 4
  %add7 = add nsw i32 %31, %32
  store i32 %add7, ptr %.omp.comb.lb.ascast, align 4
  %33 = load i32, ptr %.omp.comb.ub.ascast, align 4
  %34 = load i32, ptr %.omp.stride.ascast, align 4
  %add8 = add nsw i32 %33, %34
  store i32 %add8, ptr %.omp.comb.ub.ascast, align 4
  %35 = load i32, ptr %.omp.comb.ub.ascast, align 4
  %36 = load i32, ptr %.capture_expr.1.ascast, align 4
  %cmp9 = icmp sgt i32 %35, %36
  br i1 %cmp9, label %cond.true10, label %cond.false11

cond.true10:                                      ; preds = %omp.inner.for.inc
  %37 = load i32, ptr %.capture_expr.1.ascast, align 4
  br label %cond.end12

cond.false11:                                     ; preds = %omp.inner.for.inc
  %38 = load i32, ptr %.omp.comb.ub.ascast, align 4
  br label %cond.end12

cond.end12:                                       ; preds = %cond.false11, %cond.true10
  %cond13 = phi i32 [ %37, %cond.true10 ], [ %38, %cond.false11 ]
  store i32 %cond13, ptr %.omp.comb.ub.ascast, align 4
  %39 = load i32, ptr %.omp.comb.lb.ascast, align 4
  store i32 %39, ptr %.omp.iv.ascast, align 4
  br label %omp.inner.for.cond

omp.inner.for.end:                                ; preds = %omp.inner.for.cond
  br label %omp.loop.exit

omp.loop.exit:                                    ; preds = %omp.inner.for.end
  %40 = load ptr, ptr %.global_tid..addr.ascast, align 8
  %41 = load i32, ptr %40, align 4
  call void @__kmpc_distribute_static_fini(ptr addrspacecast (ptr addrspace(1) @2 to ptr), i32 %41)
  br label %omp.precond.end

omp.precond.end:                                  ; preds = %omp.loop.exit, %entry
  ret void
}

declare i32 @__kmpc_get_hardware_num_threads_in_block()

; Function Attrs: nounwind
declare void @__kmpc_distribute_static_init_4(ptr, i32, i32, ptr, ptr, ptr, ptr, i32, i32) #2

; Function Attrs: convergent noinline nounwind optnone uwtable
define internal void @__omp_offloading_54_4234fca_foo_l11_omp_outlined_omp_outlined(ptr noalias noundef %.global_tid., ptr noalias noundef %.bound_tid., i64 noundef %.previous.lb., i64 noundef %.previous.ub., i64 noundef %N, ptr noundef %V) #3 {
entry:
  %.global_tid..addr = alloca ptr, align 8, addrspace(5)
  %.bound_tid..addr = alloca ptr, align 8, addrspace(5)
  %.previous.lb..addr = alloca i64, align 8, addrspace(5)
  %.previous.ub..addr = alloca i64, align 8, addrspace(5)
  %N.addr = alloca i64, align 8, addrspace(5)
  %V.addr = alloca ptr, align 8, addrspace(5)
  %.omp.iv = alloca i32, align 4, addrspace(5)
  %tmp = alloca i32, align 4, addrspace(5)
  %.capture_expr. = alloca i32, align 4, addrspace(5)
  %.capture_expr.1 = alloca i32, align 4, addrspace(5)
  %i = alloca i32, align 4, addrspace(5)
  %.omp.lb = alloca i32, align 4, addrspace(5)
  %.omp.ub = alloca i32, align 4, addrspace(5)
  %.omp.stride = alloca i32, align 4, addrspace(5)
  %.omp.is_last = alloca i32, align 4, addrspace(5)
  %i4 = alloca i32, align 4, addrspace(5)
  %.global_tid..addr.ascast = addrspacecast ptr addrspace(5) %.global_tid..addr to ptr
  %.bound_tid..addr.ascast = addrspacecast ptr addrspace(5) %.bound_tid..addr to ptr
  %.previous.lb..addr.ascast = addrspacecast ptr addrspace(5) %.previous.lb..addr to ptr
  %.previous.ub..addr.ascast = addrspacecast ptr addrspace(5) %.previous.ub..addr to ptr
  %N.addr.ascast = addrspacecast ptr addrspace(5) %N.addr to ptr
  %V.addr.ascast = addrspacecast ptr addrspace(5) %V.addr to ptr
  %.omp.iv.ascast = addrspacecast ptr addrspace(5) %.omp.iv to ptr
  %tmp.ascast = addrspacecast ptr addrspace(5) %tmp to ptr
  %.capture_expr..ascast = addrspacecast ptr addrspace(5) %.capture_expr. to ptr
  %.capture_expr.1.ascast = addrspacecast ptr addrspace(5) %.capture_expr.1 to ptr
  %i.ascast = addrspacecast ptr addrspace(5) %i to ptr
  %.omp.lb.ascast = addrspacecast ptr addrspace(5) %.omp.lb to ptr
  %.omp.ub.ascast = addrspacecast ptr addrspace(5) %.omp.ub to ptr
  %.omp.stride.ascast = addrspacecast ptr addrspace(5) %.omp.stride to ptr
  %.omp.is_last.ascast = addrspacecast ptr addrspace(5) %.omp.is_last to ptr
  %i4.ascast = addrspacecast ptr addrspace(5) %i4 to ptr
  store ptr %.global_tid., ptr %.global_tid..addr.ascast, align 8
  store ptr %.bound_tid., ptr %.bound_tid..addr.ascast, align 8
  store i64 %.previous.lb., ptr %.previous.lb..addr.ascast, align 8
  store i64 %.previous.ub., ptr %.previous.ub..addr.ascast, align 8
  store i64 %N, ptr %N.addr.ascast, align 8
  store ptr %V, ptr %V.addr.ascast, align 8
  %0 = load i32, ptr %N.addr.ascast, align 4
  store i32 %0, ptr %.capture_expr..ascast, align 4
  %1 = load i32, ptr %.capture_expr..ascast, align 4
  %sub = sub nsw i32 %1, 0
  %div = sdiv i32 %sub, 1
  %sub2 = sub nsw i32 %div, 1
  store i32 %sub2, ptr %.capture_expr.1.ascast, align 4
  store i32 0, ptr %i.ascast, align 4
  %2 = load i32, ptr %.capture_expr..ascast, align 4
  %cmp = icmp slt i32 0, %2
  br i1 %cmp, label %omp.precond.then, label %omp.precond.end

omp.precond.then:                                 ; preds = %entry
  store i32 0, ptr %.omp.lb.ascast, align 4
  %3 = load i32, ptr %.capture_expr.1.ascast, align 4
  store i32 %3, ptr %.omp.ub.ascast, align 4
  %4 = load i64, ptr %.previous.lb..addr.ascast, align 8
  %conv = trunc i64 %4 to i32
  %5 = load i64, ptr %.previous.ub..addr.ascast, align 8
  %conv3 = trunc i64 %5 to i32
  store i32 %conv, ptr %.omp.lb.ascast, align 4
  store i32 %conv3, ptr %.omp.ub.ascast, align 4
  store i32 1, ptr %.omp.stride.ascast, align 4
  store i32 0, ptr %.omp.is_last.ascast, align 4
  %6 = load ptr, ptr %.global_tid..addr.ascast, align 8
  %7 = load i32, ptr %6, align 4
  call void @__kmpc_for_static_init_4(ptr addrspacecast (ptr addrspace(1) @3 to ptr), i32 %7, i32 33, ptr %.omp.is_last.ascast, ptr %.omp.lb.ascast, ptr %.omp.ub.ascast, ptr %.omp.stride.ascast, i32 1, i32 1)
  %8 = load i32, ptr %.omp.lb.ascast, align 4
  store i32 %8, ptr %.omp.iv.ascast, align 4
  br label %omp.inner.for.cond

omp.inner.for.cond:                               ; preds = %omp.inner.for.inc, %omp.precond.then
  %9 = load i32, ptr %.omp.iv.ascast, align 4
  %conv5 = sext i32 %9 to i64
  %10 = load i64, ptr %.previous.ub..addr.ascast, align 8
  %cmp6 = icmp ule i64 %conv5, %10
  br i1 %cmp6, label %omp.inner.for.body, label %omp.inner.for.end

omp.inner.for.body:                               ; preds = %omp.inner.for.cond
  %11 = load i32, ptr %.omp.iv.ascast, align 4
  %mul = mul nsw i32 %11, 1
  %add = add nsw i32 0, %mul
  store i32 %add, ptr %i4.ascast, align 4
  %12 = load ptr, ptr %V.addr.ascast, align 8
  %13 = load i32, ptr %i4.ascast, align 4
  %idxprom = sext i32 %13 to i64
  %arrayidx = getelementptr inbounds float, ptr %12, i64 %idxprom
  %14 = load float, ptr %arrayidx, align 4
  %inc = fadd float %14, 1.000000e+00
  store float %inc, ptr %arrayidx, align 4
  br label %omp.body.continue

omp.body.continue:                                ; preds = %omp.inner.for.body
  br label %omp.inner.for.inc

omp.inner.for.inc:                                ; preds = %omp.body.continue
  %15 = load i32, ptr %.omp.iv.ascast, align 4
  %16 = load i32, ptr %.omp.stride.ascast, align 4
  %add8 = add nsw i32 %15, %16
  store i32 %add8, ptr %.omp.iv.ascast, align 4
  br label %omp.inner.for.cond

omp.inner.for.end:                                ; preds = %omp.inner.for.cond
  br label %omp.loop.exit

omp.loop.exit:                                    ; preds = %omp.inner.for.end
  %17 = load ptr, ptr %.global_tid..addr.ascast, align 8
  %18 = load i32, ptr %17, align 4
  call void @__kmpc_for_static_fini(ptr addrspacecast (ptr addrspace(1) @3 to ptr), i32 %18)
  br label %omp.precond.end

omp.precond.end:                                  ; preds = %omp.loop.exit, %entry
  ret void
}

; Function Attrs: nounwind
declare void @__kmpc_for_static_init_4(ptr, i32, i32, ptr, ptr, ptr, ptr, i32, i32) #2

; Function Attrs: nounwind
declare void @__kmpc_for_static_fini(ptr, i32) #2

; Function Attrs: alwaysinline
declare void @__kmpc_parallel_60(ptr, i32, i32, i32, i32, ptr, ptr, ptr, i64, i32) #4

; Function Attrs: nounwind
declare void @__kmpc_distribute_static_fini(ptr, i32) #2

; Function Attrs: nounwind
declare i32 @__kmpc_global_thread_num(ptr) #2

declare void @__kmpc_target_deinit()

attributes #0 = { convergent mustprogress noinline norecurse nounwind optnone uwtable "amdgpu-flat-work-group-size"="1,256" "frame-pointer"="all" "kernel" "no-trapping-math"="true" "omp_target_thread_limit"="256" "stack-protector-buffer-size"="8" "target-cpu"="gfx90a" "uniform-work-group-size" }
attributes #1 = { convergent noinline norecurse nounwind optnone uwtable "frame-pointer"="all" "no-trapping-math"="true" "stack-protector-buffer-size"="8" "target-cpu"="gfx90a" }
attributes #2 = { nounwind }
attributes #3 = { convergent noinline nounwind optnone uwtable "frame-pointer"="all" "no-trapping-math"="true" "stack-protector-buffer-size"="8" "target-cpu"="gfx90a" }
attributes #4 = { alwaysinline }

!omp_offload.info = !{!0}
!llvm.module.flags = !{!1, !2, !3, !4, !5, !6, !7, !8}
!llvm.ident = !{!9, !10}
!opencl.ocl.version = !{!11}

!0 = !{i32 0, i32 84, i32 69423050, !"foo", i32 11, i32 0, i32 0}
!1 = !{i32 1, !"amdhsa_code_object_version", i32 600}
!2 = !{i32 2, !"debugger-tuning", !"gdb"}
!3 = !{i32 7, !"openmp", i32 51}
!4 = !{i32 7, !"openmp-device", i32 51}
!5 = !{i32 8, !"PIC Level", i32 2}
!6 = !{i32 7, !"uwtable", i32 2}
!7 = !{i32 7, !"frame-pointer", i32 2}
!8 = !{i32 1, !"wchar_size", i32 4}
!9 = !{!"clang version 24.0.0git (https://github.com/amad00r/llvm-project.git 6f4196219399a3502cea3beb2d0c8c28b2241649)"}
!10 = !{!"AMD clang version 22.0.0git (https://github.com/RadeonOpenCompute/llvm-project roc-7.2.1 26084 f58b06dce1f9c15707c5f808fd002e18c2accf7e)"}
!11 = !{i32 2, i32 0}
