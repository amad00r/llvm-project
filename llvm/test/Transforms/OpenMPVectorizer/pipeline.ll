; RUN: opt -passes='default<O2>' -print-pipeline-passes -disable-output %s | FileCheck %s --check-prefix=DISABLED
; RUN: opt -enable-openmp-vectorizer=false -passes='default<O2>' -print-pipeline-passes -disable-output %s | FileCheck %s --check-prefix=DISABLED
; RUN: opt -enable-openmp-vectorizer -passes='default<O2>' -print-pipeline-passes -disable-output %s | FileCheck %s --check-prefix=ENABLED
; RUN: opt -enable-openmp-vectorizer -passes='thinlto-pre-link<O2>' -print-pipeline-passes -disable-output %s | FileCheck %s --check-prefix=DISABLED
; RUN: opt -enable-openmp-vectorizer -passes='thinlto<O2>' -print-pipeline-passes -disable-output %s | FileCheck %s --check-prefix=ENABLED
; RUN: opt -enable-openmp-vectorizer -passes='lto-pre-link<O2>' -print-pipeline-passes -disable-output %s | FileCheck %s --check-prefix=ENABLED
; RUN: opt -enable-openmp-vectorizer -passes='lto<O2>' -print-pipeline-passes -disable-output %s | FileCheck %s --check-prefix=ENABLED
; RUN: opt -enable-openmp-vectorizer -vectorize-openmp=false -passes='default<O2>' -print-pipeline-passes -disable-output %s | FileCheck %s --check-prefix=ENABLED
; RUN: opt -enable-openmp-vectorizer -passes='default<O0>' -print-pipeline-passes -disable-output %s | FileCheck %s --check-prefix=DISABLED

; Pipeline inclusion is opt-in and independent of the pass's internal switch.
; When enabled, the module pass precedes the function vectorization pipeline.
; O0 and ThinLTO pre-link pipelines do not run the vectorization stage.
; ENABLED: openmp-vectorize,
; ENABLED-SAME: function{{[^()]*}}(loop-vectorize
; DISABLED-NOT: openmp-vectorize
