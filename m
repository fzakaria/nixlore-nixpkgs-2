From: "xaverdh" <xaverdh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/13] stdenv.mkDerivation: overlay style overridable recursive attributes
Date: Wed, 04 May 2022 13:30:15 +0000
Message-ID: <119942.c1117316928@nixpkgs.nixlore.dev>
In-Reply-To: <119942@nixpkgs.nixlore.dev>
References: <119942@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/119942#issuecomment-1117316928
X-GitHub-Login: xaverdh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Ok, sorry its not in the final `pkgs` but it is accessible in the `pkgs` fixed point e.g. [here](https://github.com/NixOS/nixpkgs/blob/64db84dbb05b173d2cfb242e201a1e932325b409/pkgs/tools/filesystems/android-file-transfer/default.nix#L3). I think it was introduced due to Qt issues.
