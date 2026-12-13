From: "whispersofthedawn" <whispersofthedawn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: mesa: llvmpipe/lavapipe miscompiles on AVX-512 (Zen 4/5) with LLVM 21, fixed in LLVM 22
Date: Sun, 13 Dec 2026 13:55:36 +0000
Message-ID: <581063.c7673560435@nixpkgs.nixlore.dev>
In-Reply-To: <581063@nixpkgs.nixlore.dev>
References: <581063@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/581063#issuecomment-7673560435
X-GitHub-Login: whispersofthedawn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

llvm 23 is the default on staging-next now, which should reach master in a week or so. feel free to reopen if that doesn't fix this.
