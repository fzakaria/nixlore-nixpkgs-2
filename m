From: "Flakebi" <Flakebi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] llvmPackages_rocm: 4.0.0 -> 4.0.1
Date: Mon, 01 Feb 2021 09:36:55 +0000
Message-ID: <111171.r580164199@nixpkgs.nixlore.dev>
In-Reply-To: <111171@nixpkgs.nixlore.dev>
References: <111171@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/111171#pullrequestreview-580164199
X-GitHub-Login: Flakebi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

Thanks, looks good to me. OpenCL samples are still working.

Result of `nixpkgs-review pr 111171` run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  7 packages built:

- luxcorerender
- rocclr
- rocm-comgr
- rocm-device-libs
- rocm-opencl-icd
- rocm-opencl-runtime
- rocm-runtime

Reviewed-by: Flakebi <Flakebi@users.noreply.github.com>
