From: "kilyanni" <kilyanni@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] emhash: 1.3.0 -> 1.4.1
Date: Mon, 14 Dec 2026 03:43:27 +0000
Message-ID: <601448.c7686835163@nixpkgs.nixlore.dev>
In-Reply-To: <601448@nixpkgs.nixlore.dev>
References: <601448@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/601448#issuecomment-7686835163
X-GitHub-Login: kilyanni
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 601448 --pkgs=pkgsCuda --tests --skip-package pkgsCuda.blender-oneapi`
Commit: `26ac5ab85fcc08a09c808b4a46b29b6ffdfeb39d`

---
### `x86_64-linux`

  ✅ 6 tests built:

- pkgsCuda.intelLlvmStdenv.tests.inputDerivationRequiredSystemFeatures
- pkgsCuda.intel-llvm.tests.sycl-compile-native_cpu
- pkgsCuda.intelLlvmStdenv.tests.succeedOnFailure
- pkgsCuda.intel-llvm.tests.sycl-compile-spir64
- pkgsCuda.intel-llvm.tests.sycl-compile-nvptx64-nvidia-cuda
- pkgsCuda.intel-llvm.tests.sycl-compile-spir64-new-offload-driver

  ✅ 6 packages built:

- pkgsCuda.emhash
- pkgsCuda.oneMath
- pkgsCuda.onedpl (pkgsCuda.intel-llvm.tests.onedpl)
- pkgsCuda.intel-llvm
- pkgsCuda.intelLlvmStdenv
- pkgsCuda.generic-sycl-components
