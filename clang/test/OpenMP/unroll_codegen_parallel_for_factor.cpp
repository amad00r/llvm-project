// Check code generation
// RUN: %clang_cc1 -verify -triple x86_64-pc-linux-gnu -fopenmp -emit-llvm %s -o - | FileCheck %s --check-prefix=IR

// Check same results after serialization round-trip
// RUN: %clang_cc1 -verify -triple x86_64-pc-linux-gnu -fopenmp -emit-pch -o %t %s
// RUN: %clang_cc1 -verify -triple x86_64-pc-linux-gnu -fopenmp -include-pch %t -emit-llvm %s -o - | FileCheck %s --check-prefix=IR
// expected-no-diagnostics

#ifndef HEADER
#define HEADER

// placeholder for loop body code.
extern "C" void body(...) {}


// IR-LABEL: @func(
// IR-NEXT:  entry:
// IR-NEXT:    [[START_ADDR:%.*]] = alloca i32, align 4
// IR-NEXT:    [[END_ADDR:%.*]] = alloca i32, align 4
// IR-NEXT:    [[STEP_ADDR:%.*]] = alloca i32, align 4
// IR-NEXT:    store i32 [[START:%.*]], ptr [[START_ADDR]], align 4
// IR-NEXT:    store i32 [[END:%.*]], ptr [[END_ADDR]], align 4
// IR-NEXT:    store i32 [[STEP:%.*]], ptr [[STEP_ADDR]], align 4
// IR-NEXT:    call void (ptr, i32, ptr, ...) @__kmpc_fork_call(ptr @[[GLOB2:[0-9]+]], i32 3, ptr @func.omp_outlined, ptr [[START_ADDR]], ptr [[END_ADDR]], ptr [[STEP_ADDR]])
// IR-NEXT:    ret void
extern "C" void func(int start, int end, int step) {
  #pragma omp parallel for
  #pragma omp unroll partial(7)
  for (int i = start; i < end; i+=step)
    body(start, end, step, i);
}


// IR-LABEL: @func.omp_outlined(
// IR-NEXT:  entry:
// IR-NEXT:    [[DOTGLOBAL_TID__ADDR:%.*]] = alloca ptr, align 8
// IR-NEXT:    [[DOTBOUND_TID__ADDR:%.*]] = alloca ptr, align 8
// IR-NEXT:    [[START_ADDR:%.*]] = alloca ptr, align 8
// IR-NEXT:    [[END_ADDR:%.*]] = alloca ptr, align 8
// IR-NEXT:    [[STEP_ADDR:%.*]] = alloca ptr, align 8
// IR-NEXT:    [[DOTOMP_IV:%.*]] = alloca i32, align 4
// IR-NEXT:    [[TMP:%.*]] = alloca i32, align 4
// IR-NEXT:    [[I:%.*]] = alloca i32, align 4
// IR-NEXT:    [[DOTCAPTURE_EXPR_:%.*]] = alloca i32, align 4
// IR-NEXT:    [[DOTCAPTURE_EXPR_1:%.*]] = alloca i32, align 4
// IR-NEXT:    [[DOTNEW_STEP:%.*]] = alloca i32, align 4
// IR-NEXT:    [[DOTDIFF:%.*]] = alloca i32, align 4
// IR-NEXT:    [[DOTCAPTURE_EXPR_2:%.*]] = alloca i32, align 4
// IR-NEXT:    [[DOTCAPTURE_EXPR_5:%.*]] = alloca i32, align 4
// IR-NEXT:    [[DOTDIFF7:%.*]] = alloca i32, align 4
// IR-NEXT:    [[DOTCAPTURE_EXPR_9:%.*]] = alloca i32, align 4
// IR-NEXT:    [[DOTUNROLLED_IV_I:%.*]] = alloca i32, align 4
// IR-NEXT:    [[DOTOMP_LB:%.*]] = alloca i32, align 4
// IR-NEXT:    [[DOTOMP_UB:%.*]] = alloca i32, align 4
// IR-NEXT:    [[DOTOMP_STRIDE:%.*]] = alloca i32, align 4
// IR-NEXT:    [[DOTOMP_IS_LAST:%.*]] = alloca i32, align 4
// IR-NEXT:    [[DOTUNROLLED_IV_I20:%.*]] = alloca i32, align 4
// IR-NEXT:    [[DOTUNROLL_INNER_IV_I:%.*]] = alloca i32, align 4
// IR-NEXT:    store ptr [[DOTGLOBAL_TID_:%.*]], ptr [[DOTGLOBAL_TID__ADDR]], align 8
// IR-NEXT:    store ptr [[DOTBOUND_TID_:%.*]], ptr [[DOTBOUND_TID__ADDR]], align 8
// IR-NEXT:    store ptr [[START:%.*]], ptr [[START_ADDR]], align 8
// IR-NEXT:    store ptr [[END:%.*]], ptr [[END_ADDR]], align 8
// IR-NEXT:    store ptr [[STEP:%.*]], ptr [[STEP_ADDR]], align 8
// IR-NEXT:    [[TMP0:%.*]] = load ptr, ptr [[START_ADDR]], align 8, !nonnull [[META2:![0-9]+]], !align [[META3:![0-9]+]]
// IR-NEXT:    [[TMP1:%.*]] = load ptr, ptr [[END_ADDR]], align 8, !nonnull [[META2]], !align [[META3]]
// IR-NEXT:    [[TMP2:%.*]] = load ptr, ptr [[STEP_ADDR]], align 8, !nonnull [[META2]], !align [[META3]]
// IR-NEXT:    [[TMP3:%.*]] = load i32, ptr [[TMP0]], align 4
// IR-NEXT:    store i32 [[TMP3]], ptr [[I]], align 4
// IR-NEXT:    [[TMP4:%.*]] = load i32, ptr [[TMP0]], align 4
// IR-NEXT:    store i32 [[TMP4]], ptr [[DOTCAPTURE_EXPR_]], align 4
// IR-NEXT:    [[TMP5:%.*]] = load i32, ptr [[TMP1]], align 4
// IR-NEXT:    store i32 [[TMP5]], ptr [[DOTCAPTURE_EXPR_1]], align 4
// IR-NEXT:    [[TMP6:%.*]] = load i32, ptr [[TMP2]], align 4
// IR-NEXT:    store i32 [[TMP6]], ptr [[DOTNEW_STEP]], align 4
// IR-NEXT:    [[TMP7:%.*]] = load i32, ptr [[DOTCAPTURE_EXPR_1]], align 4
// IR-NEXT:    [[TMP8:%.*]] = load i32, ptr [[DOTCAPTURE_EXPR_]], align 4
// IR-NEXT:    [[SUB:%.*]] = sub i32 [[TMP7]], [[TMP8]]
// IR-NEXT:    store i32 [[SUB]], ptr [[DOTDIFF]], align 4
// IR-NEXT:    [[TMP9:%.*]] = load i32, ptr [[DOTDIFF]], align 4
// IR-NEXT:    [[CMP:%.*]] = icmp eq i32 [[TMP9]], 0
// IR-NEXT:    br i1 [[CMP]], label [[COND_TRUE:%.*]], label [[COND_FALSE:%.*]]
// IR:       cond.true:
// IR-NEXT:    br label [[COND_END:%.*]]
// IR:       cond.false:
// IR-NEXT:    [[TMP10:%.*]] = load i32, ptr [[DOTDIFF]], align 4
// IR-NEXT:    [[SUB3:%.*]] = sub i32 [[TMP10]], 1
// IR-NEXT:    [[TMP11:%.*]] = load i32, ptr [[DOTNEW_STEP]], align 4
// IR-NEXT:    [[DIV:%.*]] = udiv i32 [[SUB3]], [[TMP11]]
// IR-NEXT:    [[ADD:%.*]] = add i32 [[DIV]], 1
// IR-NEXT:    br label [[COND_END]]
// IR:       cond.end:
// IR-NEXT:    [[COND:%.*]] = phi i32 [ 0, [[COND_TRUE]] ], [ [[ADD]], [[COND_FALSE]] ]
// IR-NEXT:    [[SUB4:%.*]] = sub i32 [[COND]], 1
// IR-NEXT:    store i32 [[SUB4]], ptr [[DOTCAPTURE_EXPR_2]], align 4
// IR-NEXT:    [[TMP12:%.*]] = load i32, ptr [[DOTCAPTURE_EXPR_2]], align 4
// IR-NEXT:    [[ADD6:%.*]] = add i32 [[TMP12]], 1
// IR-NEXT:    store i32 [[ADD6]], ptr [[DOTCAPTURE_EXPR_5]], align 4
// IR-NEXT:    [[TMP13:%.*]] = load i32, ptr [[DOTCAPTURE_EXPR_5]], align 4
// IR-NEXT:    [[SUB8:%.*]] = sub i32 [[TMP13]], 0
// IR-NEXT:    store i32 [[SUB8]], ptr [[DOTDIFF7]], align 4
// IR-NEXT:    [[TMP14:%.*]] = load i32, ptr [[DOTDIFF7]], align 4
// IR-NEXT:    [[CMP10:%.*]] = icmp eq i32 [[TMP14]], 0
// IR-NEXT:    br i1 [[CMP10]], label [[COND_TRUE11:%.*]], label [[COND_FALSE12:%.*]]
// IR:       cond.true11:
// IR-NEXT:    br label [[COND_END16:%.*]]
// IR:       cond.false12:
// IR-NEXT:    [[TMP15:%.*]] = load i32, ptr [[DOTDIFF7]], align 4
// IR-NEXT:    [[SUB13:%.*]] = sub i32 [[TMP15]], 1
// IR-NEXT:    [[DIV14:%.*]] = udiv i32 [[SUB13]], 7
// IR-NEXT:    [[ADD15:%.*]] = add i32 [[DIV14]], 1
// IR-NEXT:    br label [[COND_END16]]
// IR:       cond.end16:
// IR-NEXT:    [[COND17:%.*]] = phi i32 [ 0, [[COND_TRUE11]] ], [ [[ADD15]], [[COND_FALSE12]] ]
// IR-NEXT:    [[SUB18:%.*]] = sub i32 [[COND17]], 1
// IR-NEXT:    store i32 [[SUB18]], ptr [[DOTCAPTURE_EXPR_9]], align 4
// IR-NEXT:    store i32 0, ptr [[DOTUNROLLED_IV_I]], align 4
// IR-NEXT:    [[TMP16:%.*]] = load i32, ptr [[DOTCAPTURE_EXPR_5]], align 4
// IR-NEXT:    [[CMP19:%.*]] = icmp ult i32 0, [[TMP16]]
// IR-NEXT:    br i1 [[CMP19]], label [[OMP_PRECOND_THEN:%.*]], label [[OMP_PRECOND_END:%.*]]
// IR:       omp.precond.then:
// IR-NEXT:    store i32 0, ptr [[DOTOMP_LB]], align 4
// IR-NEXT:    [[TMP17:%.*]] = load i32, ptr [[DOTCAPTURE_EXPR_9]], align 4
// IR-NEXT:    store i32 [[TMP17]], ptr [[DOTOMP_UB]], align 4
// IR-NEXT:    store i32 1, ptr [[DOTOMP_STRIDE]], align 4
// IR-NEXT:    store i32 0, ptr [[DOTOMP_IS_LAST]], align 4
// IR-NEXT:    [[TMP18:%.*]] = load ptr, ptr [[DOTGLOBAL_TID__ADDR]], align 8
// IR-NEXT:    [[TMP19:%.*]] = load i32, ptr [[TMP18]], align 4
// IR-NEXT:    call void @__kmpc_for_static_init_4u(ptr @[[GLOB1:[0-9]+]], i32 [[TMP19]], i32 34, ptr [[DOTOMP_IS_LAST]], ptr [[DOTOMP_LB]], ptr [[DOTOMP_UB]], ptr [[DOTOMP_STRIDE]], i32 1, i32 1)
// IR-NEXT:    [[TMP20:%.*]] = load i32, ptr [[DOTOMP_UB]], align 4
// IR-NEXT:    [[TMP21:%.*]] = load i32, ptr [[DOTCAPTURE_EXPR_9]], align 4
// IR-NEXT:    [[CMP21:%.*]] = icmp ugt i32 [[TMP20]], [[TMP21]]
// IR-NEXT:    br i1 [[CMP21]], label [[COND_TRUE22:%.*]], label [[COND_FALSE23:%.*]]
// IR:       cond.true22:
// IR-NEXT:    [[TMP22:%.*]] = load i32, ptr [[DOTCAPTURE_EXPR_9]], align 4
// IR-NEXT:    br label [[COND_END24:%.*]]
// IR:       cond.false23:
// IR-NEXT:    [[TMP23:%.*]] = load i32, ptr [[DOTOMP_UB]], align 4
// IR-NEXT:    br label [[COND_END24]]
// IR:       cond.end24:
// IR-NEXT:    [[COND25:%.*]] = phi i32 [ [[TMP22]], [[COND_TRUE22]] ], [ [[TMP23]], [[COND_FALSE23]] ]
// IR-NEXT:    store i32 [[COND25]], ptr [[DOTOMP_UB]], align 4
// IR-NEXT:    [[TMP24:%.*]] = load i32, ptr [[DOTOMP_LB]], align 4
// IR-NEXT:    store i32 [[TMP24]], ptr [[DOTOMP_IV]], align 4
// IR-NEXT:    br label [[OMP_INNER_FOR_COND:%.*]]
// IR:       omp.inner.for.cond:
// IR-NEXT:    [[TMP25:%.*]] = load i32, ptr [[DOTOMP_IV]], align 4
// IR-NEXT:    [[TMP26:%.*]] = load i32, ptr [[DOTOMP_UB]], align 4
// IR-NEXT:    [[ADD26:%.*]] = add i32 [[TMP26]], 1
// IR-NEXT:    [[CMP27:%.*]] = icmp ult i32 [[TMP25]], [[ADD26]]
// IR-NEXT:    br i1 [[CMP27]], label [[OMP_INNER_FOR_BODY:%.*]], label [[OMP_INNER_FOR_END:%.*]]
// IR:       omp.inner.for.body:
// IR-NEXT:    [[TMP27:%.*]] = load i32, ptr [[DOTOMP_IV]], align 4
// IR-NEXT:    [[MUL:%.*]] = mul i32 [[TMP27]], 7
// IR-NEXT:    [[ADD28:%.*]] = add i32 0, [[MUL]]
// IR-NEXT:    store i32 [[ADD28]], ptr [[DOTUNROLLED_IV_I20]], align 4
// IR-NEXT:    [[TMP28:%.*]] = load i32, ptr [[DOTUNROLLED_IV_I20]], align 4
// IR-NEXT:    store i32 [[TMP28]], ptr [[DOTUNROLL_INNER_IV_I]], align 4
// IR-NEXT:    br label [[FOR_COND:%.*]]
// IR:       for.cond:
// IR-NEXT:    [[TMP29:%.*]] = load i32, ptr [[DOTUNROLL_INNER_IV_I]], align 4
// IR-NEXT:    [[TMP30:%.*]] = load i32, ptr [[DOTUNROLLED_IV_I20]], align 4
// IR-NEXT:    [[ADD29:%.*]] = add i32 [[TMP30]], 7
// IR-NEXT:    [[CMP30:%.*]] = icmp ult i32 [[TMP29]], [[ADD29]]
// IR-NEXT:    br i1 [[CMP30]], label [[LAND_RHS:%.*]], label [[LAND_END:%.*]]
// IR:       land.rhs:
// IR-NEXT:    [[TMP31:%.*]] = load i32, ptr [[DOTUNROLL_INNER_IV_I]], align 4
// IR-NEXT:    [[TMP32:%.*]] = load i32, ptr [[DOTCAPTURE_EXPR_2]], align 4
// IR-NEXT:    [[ADD31:%.*]] = add i32 [[TMP32]], 1
// IR-NEXT:    [[CMP32:%.*]] = icmp ult i32 [[TMP31]], [[ADD31]]
// IR-NEXT:    br label [[LAND_END]]
// IR:       land.end:
// IR-NEXT:    [[TMP33:%.*]] = phi i1 [ false, [[FOR_COND]] ], [ [[CMP32]], [[LAND_RHS]] ]
// IR-NEXT:    br i1 [[TMP33]], label [[FOR_BODY:%.*]], label [[FOR_END:%.*]]
// IR:       for.body:
// IR-NEXT:    [[TMP34:%.*]] = load i32, ptr [[DOTCAPTURE_EXPR_]], align 4
// IR-NEXT:    [[TMP35:%.*]] = load i32, ptr [[DOTUNROLL_INNER_IV_I]], align 4
// IR-NEXT:    [[TMP36:%.*]] = load i32, ptr [[DOTNEW_STEP]], align 4
// IR-NEXT:    [[MUL33:%.*]] = mul i32 [[TMP35]], [[TMP36]]
// IR-NEXT:    [[ADD34:%.*]] = add i32 [[TMP34]], [[MUL33]]
// IR-NEXT:    store i32 [[ADD34]], ptr [[I]], align 4
// IR-NEXT:    [[TMP37:%.*]] = load i32, ptr [[TMP0]], align 4
// IR-NEXT:    [[TMP38:%.*]] = load i32, ptr [[TMP1]], align 4
// IR-NEXT:    [[TMP39:%.*]] = load i32, ptr [[TMP2]], align 4
// IR-NEXT:    [[TMP40:%.*]] = load i32, ptr [[I]], align 4
// IR-NEXT:    call void (...) @body(i32 noundef [[TMP37]], i32 noundef [[TMP38]], i32 noundef [[TMP39]], i32 noundef [[TMP40]])
// IR-NEXT:    br label [[FOR_INC:%.*]]
// IR:       for.inc:
// IR-NEXT:    [[TMP41:%.*]] = load i32, ptr [[DOTUNROLL_INNER_IV_I]], align 4
// IR-NEXT:    [[INC:%.*]] = add i32 [[TMP41]], 1
// IR-NEXT:    store i32 [[INC]], ptr [[DOTUNROLL_INNER_IV_I]], align 4
// IR-NEXT:    br label [[FOR_COND]], !llvm.loop ![[LOOP2:[0-9]+]]
// IR:       for.end:
// IR-NEXT:    br label [[OMP_BODY_CONTINUE:%.*]]
// IR:       omp.body.continue:
// IR-NEXT:    br label [[OMP_INNER_FOR_INC:%.*]]
// IR:       omp.inner.for.inc:
// IR-NEXT:    [[TMP42:%.*]] = load i32, ptr [[DOTOMP_IV]], align 4
// IR-NEXT:    [[ADD35:%.*]] = add i32 [[TMP42]], 1
// IR-NEXT:    store i32 [[ADD35]], ptr [[DOTOMP_IV]], align 4
// IR-NEXT:    br label [[OMP_INNER_FOR_COND]]
// IR:       omp.inner.for.end:
// IR-NEXT:    br label [[OMP_LOOP_EXIT:%.*]]
// IR:       omp.loop.exit:
// IR-NEXT:    [[TMP43:%.*]] = load ptr, ptr [[DOTGLOBAL_TID__ADDR]], align 8
// IR-NEXT:    [[TMP44:%.*]] = load i32, ptr [[TMP43]], align 4
// IR-NEXT:    call void @__kmpc_for_static_fini(ptr @[[GLOB1]], i32 [[TMP44]])
// IR-NEXT:    br label [[OMP_PRECOND_END]]
// IR:       omp.precond.end:
// IR-NEXT:    ret void

#endif /* HEADER */


// IR: ![[LOOP2]] = distinct !{![[LOOP2]], ![[LOOPPROP3:[0-9]+]], ![[LOOPPROP4:[0-9]+]]}
// IR: ![[LOOPPROP3]] = !{!"llvm.loop.mustprogress"}
// IR: ![[LOOPPROP4]] = !{!"llvm.loop.unroll.count", i32 7}
