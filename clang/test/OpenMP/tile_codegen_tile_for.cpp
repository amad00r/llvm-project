// Check code generation
// RUN: %clang_cc1 -verify -triple x86_64-pc-linux-gnu -fopenmp -emit-llvm %s -o - | FileCheck %s --check-prefix=IR

// Check same results after serialization round-trip
// RUN: %clang_cc1 -verify -triple x86_64-pc-linux-gnu -fopenmp -emit-pch -o %t %s
// RUN: %clang_cc1 -verify -triple x86_64-pc-linux-gnu -fopenmp -include-pch %t -emit-llvm %s -o - | FileCheck %s --check-prefix=IR
// expected-no-diagnostics

// Account for multiple transformations of a loop before consumed by
// #pragma omp for.

#ifndef HEADER
#define HEADER

// placeholder for loop body code.
extern "C" void body(...) {}


// IR-LABEL: @func(
// IR-NEXT:  entry:
// IR-NEXT:    [[START_ADDR:%.*]] = alloca i32, align 4
// IR-NEXT:    [[END_ADDR:%.*]] = alloca i32, align 4
// IR-NEXT:    [[STEP_ADDR:%.*]] = alloca i32, align 4
// IR-NEXT:    [[DOTOMP_IV:%.*]] = alloca i32, align 4
// IR-NEXT:    [[TMP:%.*]] = alloca i32, align 4
// IR-NEXT:    [[I:%.*]] = alloca i32, align 4
// IR-NEXT:    [[DOTCAPTURE_EXPR_:%.*]] = alloca i32, align 4
// IR-NEXT:    [[DOTCAPTURE_EXPR_1:%.*]] = alloca i32, align 4
// IR-NEXT:    [[DOTNEW_STEP:%.*]] = alloca i32, align 4
// IR-NEXT:    [[DOTDIFF:%.*]] = alloca i32, align 4
// IR-NEXT:    [[DOTCAPTURE_EXPR_2:%.*]] = alloca i32, align 4
// IR-NEXT:    [[DOTFLOOR_0_IV_I:%.*]] = alloca i32, align 4
// IR-NEXT:    [[DOTCAPTURE_EXPR_5:%.*]] = alloca i32, align 4
// IR-NEXT:    [[DOTDIFF7:%.*]] = alloca i32, align 4
// IR-NEXT:    [[DOTCAPTURE_EXPR_9:%.*]] = alloca i32, align 4
// IR-NEXT:    [[DOTCAPTURE_EXPR_19:%.*]] = alloca i32, align 4
// IR-NEXT:    [[DOTDIFF21:%.*]] = alloca i32, align 4
// IR-NEXT:    [[DOTCAPTURE_EXPR_23:%.*]] = alloca i32, align 4
// IR-NEXT:    [[DOTFLOOR_0_IV__FLOOR_0_IV_I:%.*]] = alloca i32, align 4
// IR-NEXT:    [[DOTOMP_LB:%.*]] = alloca i32, align 4
// IR-NEXT:    [[DOTOMP_UB:%.*]] = alloca i32, align 4
// IR-NEXT:    [[DOTOMP_STRIDE:%.*]] = alloca i32, align 4
// IR-NEXT:    [[DOTOMP_IS_LAST:%.*]] = alloca i32, align 4
// IR-NEXT:    [[DOTFLOOR_0_IV__FLOOR_0_IV_I34:%.*]] = alloca i32, align 4
// IR-NEXT:    [[DOTTILE_0_IV__FLOOR_0_IV_I:%.*]] = alloca i32, align 4
// IR-NEXT:    [[DOTTILE_0_IV_I:%.*]] = alloca i32, align 4
// IR-NEXT:    [[TMP0:%.*]] = call i32 @__kmpc_global_thread_num(ptr @[[GLOB2:[0-9]+]])
// IR-NEXT:    store i32 [[START:%.*]], ptr [[START_ADDR]], align 4
// IR-NEXT:    store i32 [[END:%.*]], ptr [[END_ADDR]], align 4
// IR-NEXT:    store i32 [[STEP:%.*]], ptr [[STEP_ADDR]], align 4
// IR-NEXT:    [[TMP1:%.*]] = load i32, ptr [[START_ADDR]], align 4
// IR-NEXT:    store i32 [[TMP1]], ptr [[I]], align 4
// IR-NEXT:    [[TMP2:%.*]] = load i32, ptr [[START_ADDR]], align 4
// IR-NEXT:    store i32 [[TMP2]], ptr [[DOTCAPTURE_EXPR_]], align 4
// IR-NEXT:    [[TMP3:%.*]] = load i32, ptr [[END_ADDR]], align 4
// IR-NEXT:    store i32 [[TMP3]], ptr [[DOTCAPTURE_EXPR_1]], align 4
// IR-NEXT:    [[TMP4:%.*]] = load i32, ptr [[STEP_ADDR]], align 4
// IR-NEXT:    store i32 [[TMP4]], ptr [[DOTNEW_STEP]], align 4
// IR-NEXT:    [[TMP5:%.*]] = load i32, ptr [[DOTCAPTURE_EXPR_1]], align 4
// IR-NEXT:    [[TMP6:%.*]] = load i32, ptr [[DOTCAPTURE_EXPR_]], align 4
// IR-NEXT:    [[SUB:%.*]] = sub i32 [[TMP5]], [[TMP6]]
// IR-NEXT:    store i32 [[SUB]], ptr [[DOTDIFF]], align 4
// IR-NEXT:    [[TMP7:%.*]] = load i32, ptr [[DOTDIFF]], align 4
// IR-NEXT:    [[CMP:%.*]] = icmp eq i32 [[TMP7]], 0
// IR-NEXT:    br i1 [[CMP]], label [[COND_TRUE:%.*]], label [[COND_FALSE:%.*]]
// IR:       cond.true:
// IR-NEXT:    br label [[COND_END:%.*]]
// IR:       cond.false:
// IR-NEXT:    [[TMP8:%.*]] = load i32, ptr [[DOTDIFF]], align 4
// IR-NEXT:    [[SUB3:%.*]] = sub i32 [[TMP8]], 1
// IR-NEXT:    [[TMP9:%.*]] = load i32, ptr [[DOTNEW_STEP]], align 4
// IR-NEXT:    [[DIV:%.*]] = udiv i32 [[SUB3]], [[TMP9]]
// IR-NEXT:    [[ADD:%.*]] = add i32 [[DIV]], 1
// IR-NEXT:    br label [[COND_END]]
// IR:       cond.end:
// IR-NEXT:    [[COND:%.*]] = phi i32 [ 0, [[COND_TRUE]] ], [ [[ADD]], [[COND_FALSE]] ]
// IR-NEXT:    [[SUB4:%.*]] = sub i32 [[COND]], 1
// IR-NEXT:    store i32 [[SUB4]], ptr [[DOTCAPTURE_EXPR_2]], align 4
// IR-NEXT:    store i32 0, ptr [[DOTFLOOR_0_IV_I]], align 4
// IR-NEXT:    [[TMP10:%.*]] = load i32, ptr [[DOTCAPTURE_EXPR_2]], align 4
// IR-NEXT:    [[ADD6:%.*]] = add i32 [[TMP10]], 1
// IR-NEXT:    store i32 [[ADD6]], ptr [[DOTCAPTURE_EXPR_5]], align 4
// IR-NEXT:    [[TMP11:%.*]] = load i32, ptr [[DOTCAPTURE_EXPR_5]], align 4
// IR-NEXT:    [[SUB8:%.*]] = sub i32 [[TMP11]], 0
// IR-NEXT:    store i32 [[SUB8]], ptr [[DOTDIFF7]], align 4
// IR-NEXT:    [[TMP12:%.*]] = load i32, ptr [[DOTDIFF7]], align 4
// IR-NEXT:    [[CMP10:%.*]] = icmp eq i32 [[TMP12]], 0
// IR-NEXT:    br i1 [[CMP10]], label [[COND_TRUE11:%.*]], label [[COND_FALSE12:%.*]]
// IR:       cond.true11:
// IR-NEXT:    br label [[COND_END16:%.*]]
// IR:       cond.false12:
// IR-NEXT:    [[TMP13:%.*]] = load i32, ptr [[DOTDIFF7]], align 4
// IR-NEXT:    [[SUB13:%.*]] = sub i32 [[TMP13]], 1
// IR-NEXT:    [[DIV14:%.*]] = udiv i32 [[SUB13]], 4
// IR-NEXT:    [[ADD15:%.*]] = add i32 [[DIV14]], 1
// IR-NEXT:    br label [[COND_END16]]
// IR:       cond.end16:
// IR-NEXT:    [[COND17:%.*]] = phi i32 [ 0, [[COND_TRUE11]] ], [ [[ADD15]], [[COND_FALSE12]] ]
// IR-NEXT:    [[SUB18:%.*]] = sub i32 [[COND17]], 1
// IR-NEXT:    store i32 [[SUB18]], ptr [[DOTCAPTURE_EXPR_9]], align 4
// IR-NEXT:    [[TMP14:%.*]] = load i32, ptr [[DOTCAPTURE_EXPR_9]], align 4
// IR-NEXT:    [[ADD20:%.*]] = add i32 [[TMP14]], 1
// IR-NEXT:    store i32 [[ADD20]], ptr [[DOTCAPTURE_EXPR_19]], align 4
// IR-NEXT:    [[TMP15:%.*]] = load i32, ptr [[DOTCAPTURE_EXPR_19]], align 4
// IR-NEXT:    [[SUB22:%.*]] = sub i32 [[TMP15]], 0
// IR-NEXT:    store i32 [[SUB22]], ptr [[DOTDIFF21]], align 4
// IR-NEXT:    [[TMP16:%.*]] = load i32, ptr [[DOTDIFF21]], align 4
// IR-NEXT:    [[CMP24:%.*]] = icmp eq i32 [[TMP16]], 0
// IR-NEXT:    br i1 [[CMP24]], label [[COND_TRUE25:%.*]], label [[COND_FALSE26:%.*]]
// IR:       cond.true25:
// IR-NEXT:    br label [[COND_END30:%.*]]
// IR:       cond.false26:
// IR-NEXT:    [[TMP17:%.*]] = load i32, ptr [[DOTDIFF21]], align 4
// IR-NEXT:    [[SUB27:%.*]] = sub i32 [[TMP17]], 1
// IR-NEXT:    [[DIV28:%.*]] = udiv i32 [[SUB27]], 3
// IR-NEXT:    [[ADD29:%.*]] = add i32 [[DIV28]], 1
// IR-NEXT:    br label [[COND_END30]]
// IR:       cond.end30:
// IR-NEXT:    [[COND31:%.*]] = phi i32 [ 0, [[COND_TRUE25]] ], [ [[ADD29]], [[COND_FALSE26]] ]
// IR-NEXT:    [[SUB32:%.*]] = sub i32 [[COND31]], 1
// IR-NEXT:    store i32 [[SUB32]], ptr [[DOTCAPTURE_EXPR_23]], align 4
// IR-NEXT:    store i32 0, ptr [[DOTFLOOR_0_IV__FLOOR_0_IV_I]], align 4
// IR-NEXT:    [[TMP18:%.*]] = load i32, ptr [[DOTCAPTURE_EXPR_19]], align 4
// IR-NEXT:    [[CMP33:%.*]] = icmp ult i32 0, [[TMP18]]
// IR-NEXT:    br i1 [[CMP33]], label [[OMP_PRECOND_THEN:%.*]], label [[OMP_PRECOND_END:%.*]]
// IR:       omp.precond.then:
// IR-NEXT:    store i32 0, ptr [[DOTOMP_LB]], align 4
// IR-NEXT:    [[TMP19:%.*]] = load i32, ptr [[DOTCAPTURE_EXPR_23]], align 4
// IR-NEXT:    store i32 [[TMP19]], ptr [[DOTOMP_UB]], align 4
// IR-NEXT:    store i32 1, ptr [[DOTOMP_STRIDE]], align 4
// IR-NEXT:    store i32 0, ptr [[DOTOMP_IS_LAST]], align 4
// IR-NEXT:    call void @__kmpc_for_static_init_4u(ptr @[[GLOB1:[0-9]+]], i32 [[TMP0]], i32 34, ptr [[DOTOMP_IS_LAST]], ptr [[DOTOMP_LB]], ptr [[DOTOMP_UB]], ptr [[DOTOMP_STRIDE]], i32 1, i32 1)
// IR-NEXT:    [[TMP20:%.*]] = load i32, ptr [[DOTOMP_UB]], align 4
// IR-NEXT:    [[TMP21:%.*]] = load i32, ptr [[DOTCAPTURE_EXPR_23]], align 4
// IR-NEXT:    [[CMP35:%.*]] = icmp ugt i32 [[TMP20]], [[TMP21]]
// IR-NEXT:    br i1 [[CMP35]], label [[COND_TRUE36:%.*]], label [[COND_FALSE37:%.*]]
// IR:       cond.true36:
// IR-NEXT:    [[TMP22:%.*]] = load i32, ptr [[DOTCAPTURE_EXPR_23]], align 4
// IR-NEXT:    br label [[COND_END38:%.*]]
// IR:       cond.false37:
// IR-NEXT:    [[TMP23:%.*]] = load i32, ptr [[DOTOMP_UB]], align 4
// IR-NEXT:    br label [[COND_END38]]
// IR:       cond.end38:
// IR-NEXT:    [[COND39:%.*]] = phi i32 [ [[TMP22]], [[COND_TRUE36]] ], [ [[TMP23]], [[COND_FALSE37]] ]
// IR-NEXT:    store i32 [[COND39]], ptr [[DOTOMP_UB]], align 4
// IR-NEXT:    [[TMP24:%.*]] = load i32, ptr [[DOTOMP_LB]], align 4
// IR-NEXT:    store i32 [[TMP24]], ptr [[DOTOMP_IV]], align 4
// IR-NEXT:    br label [[OMP_INNER_FOR_COND:%.*]]
// IR:       omp.inner.for.cond:
// IR-NEXT:    [[TMP25:%.*]] = load i32, ptr [[DOTOMP_IV]], align 4
// IR-NEXT:    [[TMP26:%.*]] = load i32, ptr [[DOTOMP_UB]], align 4
// IR-NEXT:    [[ADD40:%.*]] = add i32 [[TMP26]], 1
// IR-NEXT:    [[CMP41:%.*]] = icmp ult i32 [[TMP25]], [[ADD40]]
// IR-NEXT:    br i1 [[CMP41]], label [[OMP_INNER_FOR_BODY:%.*]], label [[OMP_INNER_FOR_END:%.*]]
// IR:       omp.inner.for.body:
// IR-NEXT:    [[TMP27:%.*]] = load i32, ptr [[DOTOMP_IV]], align 4
// IR-NEXT:    [[MUL:%.*]] = mul i32 [[TMP27]], 3
// IR-NEXT:    [[ADD42:%.*]] = add i32 0, [[MUL]]
// IR-NEXT:    store i32 [[ADD42]], ptr [[DOTFLOOR_0_IV__FLOOR_0_IV_I34]], align 4
// IR-NEXT:    [[TMP28:%.*]] = load i32, ptr [[DOTFLOOR_0_IV__FLOOR_0_IV_I34]], align 4
// IR-NEXT:    store i32 [[TMP28]], ptr [[DOTTILE_0_IV__FLOOR_0_IV_I]], align 4
// IR-NEXT:    br label [[FOR_COND:%.*]]
// IR:       for.cond:
// IR-NEXT:    [[TMP29:%.*]] = load i32, ptr [[DOTTILE_0_IV__FLOOR_0_IV_I]], align 4
// IR-NEXT:    [[TMP30:%.*]] = load i32, ptr [[DOTCAPTURE_EXPR_9]], align 4
// IR-NEXT:    [[ADD43:%.*]] = add i32 [[TMP30]], 1
// IR-NEXT:    [[TMP31:%.*]] = load i32, ptr [[DOTFLOOR_0_IV__FLOOR_0_IV_I34]], align 4
// IR-NEXT:    [[ADD44:%.*]] = add i32 [[TMP31]], 3
// IR-NEXT:    [[CMP45:%.*]] = icmp ult i32 [[ADD43]], [[ADD44]]
// IR-NEXT:    br i1 [[CMP45]], label [[COND_TRUE46:%.*]], label [[COND_FALSE48:%.*]]
// IR:       cond.true46:
// IR-NEXT:    [[TMP32:%.*]] = load i32, ptr [[DOTCAPTURE_EXPR_9]], align 4
// IR-NEXT:    [[ADD47:%.*]] = add i32 [[TMP32]], 1
// IR-NEXT:    br label [[COND_END50:%.*]]
// IR:       cond.false48:
// IR-NEXT:    [[TMP33:%.*]] = load i32, ptr [[DOTFLOOR_0_IV__FLOOR_0_IV_I34]], align 4
// IR-NEXT:    [[ADD49:%.*]] = add i32 [[TMP33]], 3
// IR-NEXT:    br label [[COND_END50]]
// IR:       cond.end50:
// IR-NEXT:    [[COND51:%.*]] = phi i32 [ [[ADD47]], [[COND_TRUE46]] ], [ [[ADD49]], [[COND_FALSE48]] ]
// IR-NEXT:    [[CMP52:%.*]] = icmp ult i32 [[TMP29]], [[COND51]]
// IR-NEXT:    br i1 [[CMP52]], label [[FOR_BODY:%.*]], label [[FOR_END71:%.*]]
// IR:       for.body:
// IR-NEXT:    [[TMP34:%.*]] = load i32, ptr [[DOTTILE_0_IV__FLOOR_0_IV_I]], align 4
// IR-NEXT:    [[MUL53:%.*]] = mul i32 [[TMP34]], 4
// IR-NEXT:    [[ADD54:%.*]] = add i32 0, [[MUL53]]
// IR-NEXT:    store i32 [[ADD54]], ptr [[DOTFLOOR_0_IV_I]], align 4
// IR-NEXT:    [[TMP35:%.*]] = load i32, ptr [[DOTFLOOR_0_IV_I]], align 4
// IR-NEXT:    store i32 [[TMP35]], ptr [[DOTTILE_0_IV_I]], align 4
// IR-NEXT:    br label [[FOR_COND55:%.*]]
// IR:       for.cond55:
// IR-NEXT:    [[TMP36:%.*]] = load i32, ptr [[DOTTILE_0_IV_I]], align 4
// IR-NEXT:    [[TMP37:%.*]] = load i32, ptr [[DOTCAPTURE_EXPR_2]], align 4
// IR-NEXT:    [[ADD56:%.*]] = add i32 [[TMP37]], 1
// IR-NEXT:    [[TMP38:%.*]] = load i32, ptr [[DOTFLOOR_0_IV_I]], align 4
// IR-NEXT:    [[ADD57:%.*]] = add i32 [[TMP38]], 4
// IR-NEXT:    [[CMP58:%.*]] = icmp ult i32 [[ADD56]], [[ADD57]]
// IR-NEXT:    br i1 [[CMP58]], label [[COND_TRUE59:%.*]], label [[COND_FALSE61:%.*]]
// IR:       cond.true59:
// IR-NEXT:    [[TMP39:%.*]] = load i32, ptr [[DOTCAPTURE_EXPR_2]], align 4
// IR-NEXT:    [[ADD60:%.*]] = add i32 [[TMP39]], 1
// IR-NEXT:    br label [[COND_END63:%.*]]
// IR:       cond.false61:
// IR-NEXT:    [[TMP40:%.*]] = load i32, ptr [[DOTFLOOR_0_IV_I]], align 4
// IR-NEXT:    [[ADD62:%.*]] = add i32 [[TMP40]], 4
// IR-NEXT:    br label [[COND_END63]]
// IR:       cond.end63:
// IR-NEXT:    [[COND64:%.*]] = phi i32 [ [[ADD60]], [[COND_TRUE59]] ], [ [[ADD62]], [[COND_FALSE61]] ]
// IR-NEXT:    [[CMP65:%.*]] = icmp ult i32 [[TMP36]], [[COND64]]
// IR-NEXT:    br i1 [[CMP65]], label [[FOR_BODY66:%.*]], label [[FOR_END:%.*]]
// IR:       for.body66:
// IR-NEXT:    [[TMP41:%.*]] = load i32, ptr [[DOTCAPTURE_EXPR_]], align 4
// IR-NEXT:    [[TMP42:%.*]] = load i32, ptr [[DOTTILE_0_IV_I]], align 4
// IR-NEXT:    [[TMP43:%.*]] = load i32, ptr [[DOTNEW_STEP]], align 4
// IR-NEXT:    [[MUL67:%.*]] = mul i32 [[TMP42]], [[TMP43]]
// IR-NEXT:    [[ADD68:%.*]] = add i32 [[TMP41]], [[MUL67]]
// IR-NEXT:    store i32 [[ADD68]], ptr [[I]], align 4
// IR-NEXT:    [[TMP44:%.*]] = load i32, ptr [[START_ADDR]], align 4
// IR-NEXT:    [[TMP45:%.*]] = load i32, ptr [[END_ADDR]], align 4
// IR-NEXT:    [[TMP46:%.*]] = load i32, ptr [[STEP_ADDR]], align 4
// IR-NEXT:    [[TMP47:%.*]] = load i32, ptr [[I]], align 4
// IR-NEXT:    call void (...) @body(i32 noundef [[TMP44]], i32 noundef [[TMP45]], i32 noundef [[TMP46]], i32 noundef [[TMP47]])
// IR-NEXT:    br label [[FOR_INC:%.*]]
// IR:       for.inc:
// IR-NEXT:    [[TMP48:%.*]] = load i32, ptr [[DOTTILE_0_IV_I]], align 4
// IR-NEXT:    [[INC:%.*]] = add i32 [[TMP48]], 1
// IR-NEXT:    store i32 [[INC]], ptr [[DOTTILE_0_IV_I]], align 4
// IR-NEXT:    br label [[FOR_COND55]], !llvm.loop ![[LOOP2:[0-9]+]]
// IR:       for.end:
// IR-NEXT:    br label [[FOR_INC69:%.*]]
// IR:       for.inc69:
// IR-NEXT:    [[TMP49:%.*]] = load i32, ptr [[DOTTILE_0_IV__FLOOR_0_IV_I]], align 4
// IR-NEXT:    [[INC70:%.*]] = add i32 [[TMP49]], 1
// IR-NEXT:    store i32 [[INC70]], ptr [[DOTTILE_0_IV__FLOOR_0_IV_I]], align 4
// IR-NEXT:    br label [[FOR_COND]], !llvm.loop ![[LOOP4:[0-9]+]]
// IR:       for.end71:
// IR-NEXT:    br label [[OMP_BODY_CONTINUE:%.*]]
// IR:       omp.body.continue:
// IR-NEXT:    br label [[OMP_INNER_FOR_INC:%.*]]
// IR:       omp.inner.for.inc:
// IR-NEXT:    [[TMP50:%.*]] = load i32, ptr [[DOTOMP_IV]], align 4
// IR-NEXT:    [[ADD72:%.*]] = add i32 [[TMP50]], 1
// IR-NEXT:    store i32 [[ADD72]], ptr [[DOTOMP_IV]], align 4
// IR-NEXT:    br label [[OMP_INNER_FOR_COND]]
// IR:       omp.inner.for.end:
// IR-NEXT:    br label [[OMP_LOOP_EXIT:%.*]]
// IR:       omp.loop.exit:
// IR-NEXT:    call void @__kmpc_for_static_fini(ptr @[[GLOB1]], i32 [[TMP0]])
// IR-NEXT:    br label [[OMP_PRECOND_END]]
// IR:       omp.precond.end:
// IR-NEXT:    call void @__kmpc_barrier(ptr @[[GLOB3:[0-9]+]], i32 [[TMP0]])
// IR-NEXT:    ret void


extern "C" void func(int start, int end, int step) {
#pragma omp for
#pragma omp tile sizes(3)
#pragma omp tile sizes(4)
  for (int i = start; i < end; i += step)
    body(start, end, step, i);
}

#endif /* HEADER */

// IR: ![[META0:[0-9]+]] = !{i32 7, !"openmp", i32 51}
// IR: ![[META1:[0-9]+]] =
// IR: ![[LOOP2]] = distinct !{![[LOOP2]], ![[LOOPPROP3:[0-9]+]]}
// IR: ![[LOOPPROP3]] = !{!"llvm.loop.mustprogress"}
// IR: ![[LOOP4]] = distinct !{![[LOOP4]], ![[LOOPPROP3]]}
