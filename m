From: "milahu" <milahu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: python3Packages.zarr: Illegal instruction
Date: Sat, 05 Mar 2022 19:59:43 +0000
Message-ID: <157674.c1059823522@nixpkgs.nixlore.dev>
In-Reply-To: <157674@nixpkgs.nixlore.dev>
References: <157674@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/157674#issuecomment-1059823522
X-GitHub-Login: milahu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

add a tensorflow for slow cpus without avx2/sse4_2/fma?
require the cpu flags avx2/sse4_2/fma in mkDerivation meta?

(mxnet comment moved to #162981)
