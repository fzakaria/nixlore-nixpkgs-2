From: "kilyanni" <kilyanni@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] emhash: 1.3.0 -> 1.4.1
Date: Mon, 14 Dec 2026 03:43:12 +0000
Message-ID: <601448.c7686831292@nixpkgs.nixlore.dev>
In-Reply-To: <601448@nixpkgs.nixlore.dev>
References: <601448@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/601448#issuecomment-7686831292
X-GitHub-Login: kilyanni
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 601448 --pkgs=pkgsRocm --tests --skip-package pkgsRocm.blender-oneapi`
Commit: `26ac5ab85fcc08a09c808b4a46b29b6ffdfeb39d`

---
### `x86_64-linux`

  ✅ 6 tests built:

- pkgsRocm.intel-llvm.tests.sycl-compile-amdgcn-amd-amdhsa
- pkgsRocm.intel-llvm.tests.sycl-compile-spir64-new-offload-driver
- pkgsRocm.intelLlvmStdenv.tests.inputDerivationRequiredSystemFeatures
- pkgsRocm.intel-llvm.tests.sycl-compile-spir64
- pkgsRocm.intelLlvmStdenv.tests.succeedOnFailure
- pkgsRocm.intel-llvm.tests.sycl-compile-native_cpu

  ✅ 6 packages built:

- pkgsRocm.emhash
- pkgsRocm.intel-llvm
- pkgsRocm.intelLlvmStdenv
- pkgsRocm.onedpl (pkgsRocm.intel-llvm.tests.onedpl)
- pkgsRocm.generic-sycl-components
- pkgsRocm.oneMath
