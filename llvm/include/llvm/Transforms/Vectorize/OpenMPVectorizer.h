//===- OpenMPVectorizer.h - OpenMP loop vectorization -----------*- C++ -*-===//
//
// Part of the LLVM Project, under the Apache License v2.0 with LLVM Exceptions.
// See https://llvm.org/LICENSE.txt for license information.
// SPDX-License-Identifier: Apache-2.0 WITH LLVM-exception
//
//===----------------------------------------------------------------------===//

#ifndef LLVM_TRANSFORMS_VECTORIZE_OPENMPVECTORIZER_H
#define LLVM_TRANSFORMS_VECTORIZE_OPENMPVECTORIZER_H

#include "llvm/IR/PassManager.h"
#include "llvm/Support/Compiler.h"

namespace llvm {

/// Vectorize loops represented by OpenMP worksharing runtime calls.
class OpenMPVectorizerPass
    : public OptionalPassInfoMixin<OpenMPVectorizerPass> {
public:
  LLVM_ABI PreservedAnalyses run(Module &M, ModuleAnalysisManager &AM);
};

} // namespace llvm

#endif // LLVM_TRANSFORMS_VECTORIZE_OPENMPVECTORIZER_H
