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
// IR-NEXT:    [[DOTOMP_IV:%.*]] = alloca i64, align 8
// IR-NEXT:    [[TMP:%.*]] = alloca i32, align 4
// IR-NEXT:    [[_TMP1:%.*]] = alloca i32, align 4
// IR-NEXT:    [[DOTCAPTURE_EXPR_:%.*]] = alloca i32, align 4
// IR-NEXT:    [[DOTCAPTURE_EXPR_2:%.*]] = alloca i32, align 4
// IR-NEXT:    [[DOTNEW_STEP:%.*]] = alloca i32, align 4
// IR-NEXT:    [[DOTDIFF:%.*]] = alloca i32, align 4
// IR-NEXT:    [[J:%.*]] = alloca i32, align 4
// IR-NEXT:    [[DOTCAPTURE_EXPR_3:%.*]] = alloca i32, align 4
// IR-NEXT:    [[DOTCAPTURE_EXPR_4:%.*]] = alloca i32, align 4
// IR-NEXT:    [[DOTNEW_STEP5:%.*]] = alloca i32, align 4
// IR-NEXT:    [[DOTDIFF6:%.*]] = alloca i32, align 4
// IR-NEXT:    [[DOTCAPTURE_EXPR_8:%.*]] = alloca i32, align 4
// IR-NEXT:    [[DOTCAPTURE_EXPR_11:%.*]] = alloca i32, align 4
// IR-NEXT:    [[DOTDIFF13:%.*]] = alloca i32, align 4
// IR-NEXT:    [[DOTCAPTURE_EXPR_15:%.*]] = alloca i64, align 8
// IR-NEXT:    [[I:%.*]] = alloca i32, align 4
// IR-NEXT:    [[DOTUNROLLED_IV_J:%.*]] = alloca i32, align 4
// IR-NEXT:    [[DOTOMP_LB:%.*]] = alloca i64, align 8
// IR-NEXT:    [[DOTOMP_UB:%.*]] = alloca i64, align 8
// IR-NEXT:    [[DOTOMP_STRIDE:%.*]] = alloca i64, align 8
// IR-NEXT:    [[DOTOMP_IS_LAST:%.*]] = alloca i32, align 4
// IR-NEXT:    [[I36:%.*]] = alloca i32, align 4
// IR-NEXT:    [[DOTUNROLLED_IV_J37:%.*]] = alloca i32, align 4
// IR-NEXT:    [[DOTUNROLL_INNER_IV_J:%.*]] = alloca i32, align 4
// IR-NEXT:    [[TMP0:%.*]] = call i32 @__kmpc_global_thread_num(ptr @[[GLOB2:[0-9]+]])
// IR-NEXT:    store i32 [[START:%.*]], ptr [[START_ADDR]], align 4
// IR-NEXT:    store i32 [[END:%.*]], ptr [[END_ADDR]], align 4
// IR-NEXT:    store i32 [[STEP:%.*]], ptr [[STEP_ADDR]], align 4
// IR-NEXT:    [[TMP1:%.*]] = load i32, ptr [[START_ADDR]], align 4
// IR-NEXT:    store i32 [[TMP1]], ptr [[DOTCAPTURE_EXPR_]], align 4
// IR-NEXT:    [[TMP2:%.*]] = load i32, ptr [[END_ADDR]], align 4
// IR-NEXT:    store i32 [[TMP2]], ptr [[DOTCAPTURE_EXPR_2]], align 4
// IR-NEXT:    [[TMP3:%.*]] = load i32, ptr [[STEP_ADDR]], align 4
// IR-NEXT:    store i32 [[TMP3]], ptr [[DOTNEW_STEP]], align 4
// IR-NEXT:    [[TMP4:%.*]] = load i32, ptr [[DOTCAPTURE_EXPR_2]], align 4
// IR-NEXT:    [[TMP5:%.*]] = load i32, ptr [[DOTCAPTURE_EXPR_]], align 4
// IR-NEXT:    [[SUB:%.*]] = sub i32 [[TMP4]], [[TMP5]]
// IR-NEXT:    store i32 [[SUB]], ptr [[DOTDIFF]], align 4
// IR-NEXT:    [[TMP6:%.*]] = load i32, ptr [[START_ADDR]], align 4
// IR-NEXT:    store i32 [[TMP6]], ptr [[J]], align 4
// IR-NEXT:    [[TMP7:%.*]] = load i32, ptr [[START_ADDR]], align 4
// IR-NEXT:    store i32 [[TMP7]], ptr [[DOTCAPTURE_EXPR_3]], align 4
// IR-NEXT:    [[TMP8:%.*]] = load i32, ptr [[END_ADDR]], align 4
// IR-NEXT:    store i32 [[TMP8]], ptr [[DOTCAPTURE_EXPR_4]], align 4
// IR-NEXT:    [[TMP9:%.*]] = load i32, ptr [[STEP_ADDR]], align 4
// IR-NEXT:    store i32 [[TMP9]], ptr [[DOTNEW_STEP5]], align 4
// IR-NEXT:    [[TMP10:%.*]] = load i32, ptr [[DOTCAPTURE_EXPR_4]], align 4
// IR-NEXT:    [[TMP11:%.*]] = load i32, ptr [[DOTCAPTURE_EXPR_3]], align 4
// IR-NEXT:    [[SUB7:%.*]] = sub i32 [[TMP10]], [[TMP11]]
// IR-NEXT:    store i32 [[SUB7]], ptr [[DOTDIFF6]], align 4
// IR-NEXT:    [[TMP12:%.*]] = load i32, ptr [[DOTDIFF6]], align 4
// IR-NEXT:    [[CMP:%.*]] = icmp eq i32 [[TMP12]], 0
// IR-NEXT:    br i1 [[CMP]], label [[COND_TRUE:%.*]], label [[COND_FALSE:%.*]]
// IR:       cond.true:
// IR-NEXT:    br label [[COND_END:%.*]]
// IR:       cond.false:
// IR-NEXT:    [[TMP13:%.*]] = load i32, ptr [[DOTDIFF6]], align 4
// IR-NEXT:    [[SUB9:%.*]] = sub i32 [[TMP13]], 1
// IR-NEXT:    [[TMP14:%.*]] = load i32, ptr [[DOTNEW_STEP5]], align 4
// IR-NEXT:    [[DIV:%.*]] = udiv i32 [[SUB9]], [[TMP14]]
// IR-NEXT:    [[ADD:%.*]] = add i32 [[DIV]], 1
// IR-NEXT:    br label [[COND_END]]
// IR:       cond.end:
// IR-NEXT:    [[COND:%.*]] = phi i32 [ 0, [[COND_TRUE]] ], [ [[ADD]], [[COND_FALSE]] ]
// IR-NEXT:    [[SUB10:%.*]] = sub i32 [[COND]], 1
// IR-NEXT:    store i32 [[SUB10]], ptr [[DOTCAPTURE_EXPR_8]], align 4
// IR-NEXT:    [[TMP15:%.*]] = load i32, ptr [[DOTCAPTURE_EXPR_8]], align 4
// IR-NEXT:    [[ADD12:%.*]] = add i32 [[TMP15]], 1
// IR-NEXT:    store i32 [[ADD12]], ptr [[DOTCAPTURE_EXPR_11]], align 4
// IR-NEXT:    [[TMP16:%.*]] = load i32, ptr [[DOTCAPTURE_EXPR_11]], align 4
// IR-NEXT:    [[SUB14:%.*]] = sub i32 [[TMP16]], 0
// IR-NEXT:    store i32 [[SUB14]], ptr [[DOTDIFF13]], align 4
// IR-NEXT:    [[TMP17:%.*]] = load i32, ptr [[DOTDIFF]], align 4
// IR-NEXT:    [[CMP16:%.*]] = icmp eq i32 [[TMP17]], 0
// IR-NEXT:    br i1 [[CMP16]], label [[COND_TRUE17:%.*]], label [[COND_FALSE18:%.*]]
// IR:       cond.true17:
// IR-NEXT:    br label [[COND_END22:%.*]]
// IR:       cond.false18:
// IR-NEXT:    [[TMP18:%.*]] = load i32, ptr [[DOTDIFF]], align 4
// IR-NEXT:    [[SUB19:%.*]] = sub i32 [[TMP18]], 1
// IR-NEXT:    [[TMP19:%.*]] = load i32, ptr [[DOTNEW_STEP]], align 4
// IR-NEXT:    [[DIV20:%.*]] = udiv i32 [[SUB19]], [[TMP19]]
// IR-NEXT:    [[ADD21:%.*]] = add i32 [[DIV20]], 1
// IR-NEXT:    br label [[COND_END22]]
// IR:       cond.end22:
// IR-NEXT:    [[COND23:%.*]] = phi i32 [ 0, [[COND_TRUE17]] ], [ [[ADD21]], [[COND_FALSE18]] ]
// IR-NEXT:    [[CONV:%.*]] = zext i32 [[COND23]] to i64
// IR-NEXT:    [[TMP20:%.*]] = load i32, ptr [[DOTDIFF13]], align 4
// IR-NEXT:    [[CMP24:%.*]] = icmp eq i32 [[TMP20]], 0
// IR-NEXT:    br i1 [[CMP24]], label [[COND_TRUE25:%.*]], label [[COND_FALSE26:%.*]]
// IR:       cond.true25:
// IR-NEXT:    br label [[COND_END30:%.*]]
// IR:       cond.false26:
// IR-NEXT:    [[TMP21:%.*]] = load i32, ptr [[DOTDIFF13]], align 4
// IR-NEXT:    [[SUB27:%.*]] = sub i32 [[TMP21]], 1
// IR-NEXT:    [[DIV28:%.*]] = udiv i32 [[SUB27]], 2
// IR-NEXT:    [[ADD29:%.*]] = add i32 [[DIV28]], 1
// IR-NEXT:    br label [[COND_END30]]
// IR:       cond.end30:
// IR-NEXT:    [[COND31:%.*]] = phi i32 [ 0, [[COND_TRUE25]] ], [ [[ADD29]], [[COND_FALSE26]] ]
// IR-NEXT:    [[CONV32:%.*]] = zext i32 [[COND31]] to i64
// IR-NEXT:    [[MUL:%.*]] = mul nsw i64 [[CONV]], [[CONV32]]
// IR-NEXT:    [[SUB33:%.*]] = sub nsw i64 [[MUL]], 1
// IR-NEXT:    store i64 [[SUB33]], ptr [[DOTCAPTURE_EXPR_15]], align 8
// IR-NEXT:    [[TMP22:%.*]] = load i32, ptr [[DOTCAPTURE_EXPR_]], align 4
// IR-NEXT:    store i32 [[TMP22]], ptr [[I]], align 4
// IR-NEXT:    store i32 0, ptr [[DOTUNROLLED_IV_J]], align 4
// IR-NEXT:    [[TMP23:%.*]] = load i32, ptr [[DOTCAPTURE_EXPR_]], align 4
// IR-NEXT:    [[TMP24:%.*]] = load i32, ptr [[DOTCAPTURE_EXPR_2]], align 4
// IR-NEXT:    [[CMP34:%.*]] = icmp slt i32 [[TMP23]], [[TMP24]]
// IR-NEXT:    br i1 [[CMP34]], label [[LAND_LHS_TRUE:%.*]], label [[OMP_PRECOND_END:%.*]]
// IR:       land.lhs.true:
// IR-NEXT:    [[TMP25:%.*]] = load i32, ptr [[DOTCAPTURE_EXPR_11]], align 4
// IR-NEXT:    [[CMP35:%.*]] = icmp ult i32 0, [[TMP25]]
// IR-NEXT:    br i1 [[CMP35]], label [[OMP_PRECOND_THEN:%.*]], label [[OMP_PRECOND_END]]
// IR:       omp.precond.then:
// IR-NEXT:    store i64 0, ptr [[DOTOMP_LB]], align 8
// IR-NEXT:    [[TMP26:%.*]] = load i64, ptr [[DOTCAPTURE_EXPR_15]], align 8
// IR-NEXT:    store i64 [[TMP26]], ptr [[DOTOMP_UB]], align 8
// IR-NEXT:    store i64 1, ptr [[DOTOMP_STRIDE]], align 8
// IR-NEXT:    store i32 0, ptr [[DOTOMP_IS_LAST]], align 4
// IR-NEXT:    call void @__kmpc_for_static_init_8(ptr @[[GLOB1:[0-9]+]], i32 [[TMP0]], i32 34, ptr [[DOTOMP_IS_LAST]], ptr [[DOTOMP_LB]], ptr [[DOTOMP_UB]], ptr [[DOTOMP_STRIDE]], i64 1, i64 1)
// IR-NEXT:    [[TMP27:%.*]] = load i64, ptr [[DOTOMP_UB]], align 8
// IR-NEXT:    [[TMP28:%.*]] = load i64, ptr [[DOTCAPTURE_EXPR_15]], align 8
// IR-NEXT:    [[CMP38:%.*]] = icmp sgt i64 [[TMP27]], [[TMP28]]
// IR-NEXT:    br i1 [[CMP38]], label [[COND_TRUE39:%.*]], label [[COND_FALSE40:%.*]]
// IR:       cond.true39:
// IR-NEXT:    [[TMP29:%.*]] = load i64, ptr [[DOTCAPTURE_EXPR_15]], align 8
// IR-NEXT:    br label [[COND_END41:%.*]]
// IR:       cond.false40:
// IR-NEXT:    [[TMP30:%.*]] = load i64, ptr [[DOTOMP_UB]], align 8
// IR-NEXT:    br label [[COND_END41]]
// IR:       cond.end41:
// IR-NEXT:    [[COND42:%.*]] = phi i64 [ [[TMP29]], [[COND_TRUE39]] ], [ [[TMP30]], [[COND_FALSE40]] ]
// IR-NEXT:    store i64 [[COND42]], ptr [[DOTOMP_UB]], align 8
// IR-NEXT:    [[TMP31:%.*]] = load i64, ptr [[DOTOMP_LB]], align 8
// IR-NEXT:    store i64 [[TMP31]], ptr [[DOTOMP_IV]], align 8
// IR-NEXT:    br label [[OMP_INNER_FOR_COND:%.*]]
// IR:       omp.inner.for.cond:
// IR-NEXT:    [[TMP32:%.*]] = load i64, ptr [[DOTOMP_IV]], align 8
// IR-NEXT:    [[TMP33:%.*]] = load i64, ptr [[DOTOMP_UB]], align 8
// IR-NEXT:    [[CMP43:%.*]] = icmp sle i64 [[TMP32]], [[TMP33]]
// IR-NEXT:    br i1 [[CMP43]], label [[OMP_INNER_FOR_BODY:%.*]], label [[OMP_INNER_FOR_END:%.*]]
// IR:       omp.inner.for.body:
// IR-NEXT:    [[TMP34:%.*]] = load i32, ptr [[DOTCAPTURE_EXPR_]], align 4
// IR-NEXT:    [[CONV44:%.*]] = sext i32 [[TMP34]] to i64
// IR-NEXT:    [[TMP35:%.*]] = load i64, ptr [[DOTOMP_IV]], align 8
// IR-NEXT:    [[TMP36:%.*]] = load i32, ptr [[DOTDIFF13]], align 4
// IR-NEXT:    [[CMP45:%.*]] = icmp eq i32 [[TMP36]], 0
// IR-NEXT:    br i1 [[CMP45]], label [[COND_TRUE46:%.*]], label [[COND_FALSE47:%.*]]
// IR:       cond.true46:
// IR-NEXT:    br label [[COND_END51:%.*]]
// IR:       cond.false47:
// IR-NEXT:    [[TMP37:%.*]] = load i32, ptr [[DOTDIFF13]], align 4
// IR-NEXT:    [[SUB48:%.*]] = sub i32 [[TMP37]], 1
// IR-NEXT:    [[DIV49:%.*]] = udiv i32 [[SUB48]], 2
// IR-NEXT:    [[ADD50:%.*]] = add i32 [[DIV49]], 1
// IR-NEXT:    br label [[COND_END51]]
// IR:       cond.end51:
// IR-NEXT:    [[COND52:%.*]] = phi i32 [ 0, [[COND_TRUE46]] ], [ [[ADD50]], [[COND_FALSE47]] ]
// IR-NEXT:    [[MUL53:%.*]] = mul i32 1, [[COND52]]
// IR-NEXT:    [[CONV54:%.*]] = zext i32 [[MUL53]] to i64
// IR-NEXT:    [[DIV55:%.*]] = sdiv i64 [[TMP35]], [[CONV54]]
// IR-NEXT:    [[TMP38:%.*]] = load i32, ptr [[DOTNEW_STEP]], align 4
// IR-NEXT:    [[CONV56:%.*]] = sext i32 [[TMP38]] to i64
// IR-NEXT:    [[MUL57:%.*]] = mul nsw i64 [[DIV55]], [[CONV56]]
// IR-NEXT:    [[ADD58:%.*]] = add nsw i64 [[CONV44]], [[MUL57]]
// IR-NEXT:    [[CONV59:%.*]] = trunc i64 [[ADD58]] to i32
// IR-NEXT:    store i32 [[CONV59]], ptr [[I36]], align 4
// IR-NEXT:    [[TMP39:%.*]] = load i64, ptr [[DOTOMP_IV]], align 8
// IR-NEXT:    [[TMP40:%.*]] = load i64, ptr [[DOTOMP_IV]], align 8
// IR-NEXT:    [[TMP41:%.*]] = load i32, ptr [[DOTDIFF13]], align 4
// IR-NEXT:    [[CMP60:%.*]] = icmp eq i32 [[TMP41]], 0
// IR-NEXT:    br i1 [[CMP60]], label [[COND_TRUE61:%.*]], label [[COND_FALSE62:%.*]]
// IR:       cond.true61:
// IR-NEXT:    br label [[COND_END66:%.*]]
// IR:       cond.false62:
// IR-NEXT:    [[TMP42:%.*]] = load i32, ptr [[DOTDIFF13]], align 4
// IR-NEXT:    [[SUB63:%.*]] = sub i32 [[TMP42]], 1
// IR-NEXT:    [[DIV64:%.*]] = udiv i32 [[SUB63]], 2
// IR-NEXT:    [[ADD65:%.*]] = add i32 [[DIV64]], 1
// IR-NEXT:    br label [[COND_END66]]
// IR:       cond.end66:
// IR-NEXT:    [[COND67:%.*]] = phi i32 [ 0, [[COND_TRUE61]] ], [ [[ADD65]], [[COND_FALSE62]] ]
// IR-NEXT:    [[MUL68:%.*]] = mul i32 1, [[COND67]]
// IR-NEXT:    [[CONV69:%.*]] = zext i32 [[MUL68]] to i64
// IR-NEXT:    [[DIV70:%.*]] = sdiv i64 [[TMP40]], [[CONV69]]
// IR-NEXT:    [[TMP43:%.*]] = load i32, ptr [[DOTDIFF13]], align 4
// IR-NEXT:    [[CMP71:%.*]] = icmp eq i32 [[TMP43]], 0
// IR-NEXT:    br i1 [[CMP71]], label [[COND_TRUE72:%.*]], label [[COND_FALSE73:%.*]]
// IR:       cond.true72:
// IR-NEXT:    br label [[COND_END77:%.*]]
// IR:       cond.false73:
// IR-NEXT:    [[TMP44:%.*]] = load i32, ptr [[DOTDIFF13]], align 4
// IR-NEXT:    [[SUB74:%.*]] = sub i32 [[TMP44]], 1
// IR-NEXT:    [[DIV75:%.*]] = udiv i32 [[SUB74]], 2
// IR-NEXT:    [[ADD76:%.*]] = add i32 [[DIV75]], 1
// IR-NEXT:    br label [[COND_END77]]
// IR:       cond.end77:
// IR-NEXT:    [[COND78:%.*]] = phi i32 [ 0, [[COND_TRUE72]] ], [ [[ADD76]], [[COND_FALSE73]] ]
// IR-NEXT:    [[MUL79:%.*]] = mul i32 1, [[COND78]]
// IR-NEXT:    [[CONV80:%.*]] = zext i32 [[MUL79]] to i64
// IR-NEXT:    [[MUL81:%.*]] = mul nsw i64 [[DIV70]], [[CONV80]]
// IR-NEXT:    [[SUB82:%.*]] = sub nsw i64 [[TMP39]], [[MUL81]]
// IR-NEXT:    [[MUL83:%.*]] = mul nsw i64 [[SUB82]], 2
// IR-NEXT:    [[ADD84:%.*]] = add nsw i64 0, [[MUL83]]
// IR-NEXT:    [[CONV85:%.*]] = trunc i64 [[ADD84]] to i32
// IR-NEXT:    store i32 [[CONV85]], ptr [[DOTUNROLLED_IV_J37]], align 4
// IR-NEXT:    [[TMP45:%.*]] = load i32, ptr [[DOTUNROLLED_IV_J37]], align 4
// IR-NEXT:    store i32 [[TMP45]], ptr [[DOTUNROLL_INNER_IV_J]], align 4
// IR-NEXT:    br label [[FOR_COND:%.*]]
// IR:       for.cond:
// IR-NEXT:    [[TMP46:%.*]] = load i32, ptr [[DOTUNROLL_INNER_IV_J]], align 4
// IR-NEXT:    [[TMP47:%.*]] = load i32, ptr [[DOTUNROLLED_IV_J37]], align 4
// IR-NEXT:    [[ADD86:%.*]] = add i32 [[TMP47]], 2
// IR-NEXT:    [[CMP87:%.*]] = icmp ult i32 [[TMP46]], [[ADD86]]
// IR-NEXT:    br i1 [[CMP87]], label [[LAND_RHS:%.*]], label [[LAND_END:%.*]]
// IR:       land.rhs:
// IR-NEXT:    [[TMP48:%.*]] = load i32, ptr [[DOTUNROLL_INNER_IV_J]], align 4
// IR-NEXT:    [[TMP49:%.*]] = load i32, ptr [[DOTCAPTURE_EXPR_8]], align 4
// IR-NEXT:    [[ADD88:%.*]] = add i32 [[TMP49]], 1
// IR-NEXT:    [[CMP89:%.*]] = icmp ult i32 [[TMP48]], [[ADD88]]
// IR-NEXT:    br label [[LAND_END]]
// IR:       land.end:
// IR-NEXT:    [[TMP50:%.*]] = phi i1 [ false, [[FOR_COND]] ], [ [[CMP89]], [[LAND_RHS]] ]
// IR-NEXT:    br i1 [[TMP50]], label [[FOR_BODY:%.*]], label [[FOR_END:%.*]]
// IR:       for.body:
// IR-NEXT:    [[TMP51:%.*]] = load i32, ptr [[DOTCAPTURE_EXPR_3]], align 4
// IR-NEXT:    [[TMP52:%.*]] = load i32, ptr [[DOTUNROLL_INNER_IV_J]], align 4
// IR-NEXT:    [[TMP53:%.*]] = load i32, ptr [[DOTNEW_STEP5]], align 4
// IR-NEXT:    [[MUL90:%.*]] = mul i32 [[TMP52]], [[TMP53]]
// IR-NEXT:    [[ADD91:%.*]] = add i32 [[TMP51]], [[MUL90]]
// IR-NEXT:    store i32 [[ADD91]], ptr [[J]], align 4
// IR-NEXT:    [[TMP54:%.*]] = load i32, ptr [[START_ADDR]], align 4
// IR-NEXT:    [[TMP55:%.*]] = load i32, ptr [[END_ADDR]], align 4
// IR-NEXT:    [[TMP56:%.*]] = load i32, ptr [[STEP_ADDR]], align 4
// IR-NEXT:    [[TMP57:%.*]] = load i32, ptr [[I36]], align 4
// IR-NEXT:    [[TMP58:%.*]] = load i32, ptr [[J]], align 4
// IR-NEXT:    call void (...) @body(i32 noundef [[TMP54]], i32 noundef [[TMP55]], i32 noundef [[TMP56]], i32 noundef [[TMP57]], i32 noundef [[TMP58]])
// IR-NEXT:    br label [[FOR_INC:%.*]]
// IR:       for.inc:
// IR-NEXT:    [[TMP59:%.*]] = load i32, ptr [[DOTUNROLL_INNER_IV_J]], align 4
// IR-NEXT:    [[INC:%.*]] = add i32 [[TMP59]], 1
// IR-NEXT:    store i32 [[INC]], ptr [[DOTUNROLL_INNER_IV_J]], align 4
// IR-NEXT:    br label [[FOR_COND]], !llvm.loop ![[LOOP2:[0-9]+]]
// IR:       for.end:
// IR-NEXT:    br label [[OMP_BODY_CONTINUE:%.*]]
// IR:       omp.body.continue:
// IR-NEXT:    br label [[OMP_INNER_FOR_INC:%.*]]
// IR:       omp.inner.for.inc:
// IR-NEXT:    [[TMP60:%.*]] = load i64, ptr [[DOTOMP_IV]], align 8
// IR-NEXT:    [[ADD92:%.*]] = add nsw i64 [[TMP60]], 1
// IR-NEXT:    store i64 [[ADD92]], ptr [[DOTOMP_IV]], align 8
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
  #pragma omp for collapse(2)
  for (int i = start; i < end; i+=step) {
    #pragma omp unroll partial
    for (int j = start; j < end; j+=step)
        body(start, end, step, i, j);
  }
}

#endif /* HEADER */


// IR: ![[LOOP2]] = distinct !{![[LOOP2]], ![[LOOPPROP3:[0-9]+]], ![[LOOPPROP4:[0-9]+]]}
// IR: ![[LOOPPROP3]] = !{!"llvm.loop.mustprogress"}
// IR: ![[LOOPPROP4]] = !{!"llvm.loop.unroll.count", i32 2}
