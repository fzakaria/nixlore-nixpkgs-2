From: "reckenrode" <reckenrode@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] vulkan-tools: enable support for Darwin
Date: Wed, 20 Apr 2022 02:56:28 +0000
Message-ID: <169379.c1103419270@nixpkgs.nixlore.dev>
In-Reply-To: <169379@nixpkgs.nixlore.dev>
References: <169379@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/169379#issuecomment-1103419270
X-GitHub-Login: reckenrode
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 169379` run on x86_64-darwin [1](https://github.com/Mic92/nixpkgs-review)

  1 package marked as broken and skipped:

- lapce

  6 packages failed to build:

- google-amber
- libplacebo
- wgpu-utils
- wine64 (wine64Packages.stableFull)
- wine64Packages.stagingFull
- wine64Packages.unstableFull

  7 packages built:

- ncnn
- realesrgan-ncnn-vulkan
- vulkan-loader
- vulkan-tools
- wine64Packages.base (wine64Packages.stable)
- wine64Packages.staging
- wine64Packages.unstable
