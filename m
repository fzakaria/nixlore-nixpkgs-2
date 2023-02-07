From: "LeSuisse" <LeSuisse@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [Backport release-22.11] python3Packages.onnx: 1.12.0 -> 1.13.0
Date: Tue, 07 Feb 2023 21:30:10 +0000
Message-ID: <214742.r1288031125@nixpkgs.nixlore.dev>
In-Reply-To: <214742@nixpkgs.nixlore.dev>
References: <214742@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/214742#pullrequestreview-1288031125
X-GitHub-Login: LeSuisse
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

Changelog seems reasonable for a backport and nixpkgs-review happy on x86_64.

Result of `nixpkgs-review pr 214742` run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  10 packages built:

- python310Packages.ffcv
- python310Packages.onnx
- python310Packages.onnxconverter-common
- python310Packages.pytorch-pfn-extras
- python310Packages.skl2onnx
- python39Packages.ffcv
- python39Packages.onnx
- python39Packages.onnxconverter-common
- python39Packages.pytorch-pfn-extras
- python39Packages.skl2onnx

Reviewed-by: LeSuisse <LeSuisse@users.noreply.github.com>
