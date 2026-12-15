//===- OMPIRUtils.h - OpenMP IR utilities -----------------------*- C++ -*-===//
//
// Part of the LLVM Project, under the Apache License v2.0 with LLVM Exceptions.
// See https://llvm.org/LICENSE.txt for license information.
// SPDX-License-Identifier: Apache-2.0 WITH LLVM-exception
//
//===----------------------------------------------------------------------===//

#ifndef LLVM_FRONTEND_OPENMP_OMPIRUTILS_H
#define LLVM_FRONTEND_OPENMP_OMPIRUTILS_H

#include "llvm/IR/Module.h"

namespace llvm::omp {

/// Helper to determine if \p M contains OpenMP.
inline bool containsOpenMP(const Module &M) {
  return M.getModuleFlag("openmp") != nullptr;
}

/// Helper to determine if \p M is an OpenMP target offloading device module.
inline bool isOpenMPDevice(const Module &M) {
  return M.getModuleFlag("openmp-device") != nullptr;
}

} // namespace llvm::omp

#endif // LLVM_FRONTEND_OPENMP_OMPIRUTILS_H
