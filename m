From: "flokli" <flokli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] tpm2-tss: fix cross-compilation, enable strictDeps
Date: Sat, 18 Sep 2021 16:07:07 +0000
Message-ID: <138303.c922333411@nixpkgs.nixlore.dev>
In-Reply-To: <138303@nixpkgs.nixlore.dev>
References: <138303@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/138303#issuecomment-922333411
X-GitHub-Login: flokli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I cherry-picked in this and https://github.com/NixOS/nixpkgs/pull/138366 and was successfully able to build `pkgsCross.aarch64-multiplatform.systemd`. Let's get this in :-)
