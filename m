From: "ConnorBaker" <ConnorBaker@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] tiny-cuda-nn: quote strings; use strictDeps; format with alejandra
Date: Mon, 19 Jun 2023 19:51:49 +0000
Message-ID: <238619.c1597682182@nixpkgs.nixlore.dev>
In-Reply-To: <238619@nixpkgs.nixlore.dev>
References: <238619@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/238619#issuecomment-1597682182
X-GitHub-Login: ConnorBaker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 238619 --extra-nixpkgs-config '{ allowUnfree = true; cudaSupport = true; }'` run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  2 packages built:

- python310Packages.tiny-cuda-nn
- tiny-cuda-nn
