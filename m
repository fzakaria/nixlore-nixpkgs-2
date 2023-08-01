From: "newAM" <newAM@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] libgpiod 2.0.1 -> 2.0.1 change hash to the correct one
Date: Tue, 01 Aug 2023 01:28:29 +0000
Message-ID: <246252.r1556034208@nixpkgs.nixlore.dev>
In-Reply-To: <246252@nixpkgs.nixlore.dev>
References: <246252@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/246252#pullrequestreview-1556034208
X-GitHub-Login: newAM
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

Hash is good now.  Builds on x86_64-linux and aarch64-linux.  `pkgsCross.aarch64-multiplatform.libgpiod` also builds from a `x86_64-linux` host.

Reviewed-by: newAM <newAM@users.noreply.github.com>
