From: "gunar" <gunar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Package request: CLBlast
Date: Wed, 21 Jun 2023 18:20:14 +0000
Message-ID: <239031@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/239031
X-GitHub-Login: gunar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

**Project description**

> CLBlast is a lightweight, performant and tunable OpenCL BLAS library written in C++11. It is designed to leverage the full performance potential of a wide variety of OpenCL devices from different vendors, including desktop and laptop GPUs, embedded GPUs, and other accelerators. CLBlast implements BLAS routines: basic linear algebra subprograms operating on vectors and matrices.

I'd like to be able to use CLBlast on NixOS so I can run [whisper.cpp on my Thinkad X1 Nano Gen2 on the GPU (more efficient) instead of on the CPU](https://github.com/ggerganov/whisper.cpp#opencl-gpu-support-via-clblast).

**Metadata**

* homepage URL: https://github.com/CNugteren/CLBlast
* source URL: https://github.com/CNugteren/CLBlast
* license: Apache
* platforms: unix, linux, darwin

---
GitHub: https://github.com/NixOS/nixpkgs/issues/239031
