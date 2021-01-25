From: "r-burns" <r-burns@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] stdenv: Remove stdenv.platform
Date: Mon, 25 Jan 2021 01:24:57 +0000
Message-ID: <110726.r575017460@nixpkgs.nixlore.dev>
In-Reply-To: <110726@nixpkgs.nixlore.dev>
References: <110726@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/110726#pullrequestreview-575017460
X-GitHub-Login: r-burns
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

`nix-build pkgs/top-level/release.nix -A tarball` passes now. Thanks!

Reviewed-by: r-burns <r-burns@users.noreply.github.com>
