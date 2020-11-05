From: "typetetris" <typetetris@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: texlive.combine results in non-reproducible derivation
Date: Thu, 05 Nov 2020 11:57:22 +0000
Message-ID: <102917.c722332699@nixpkgs.nixlore.dev>
In-Reply-To: <102917@nixpkgs.nixlore.dev>
References: <102917@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/102917#issuecomment-722332699
X-GitHub-Login: typetetris
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`diff -r` of the derivation with its check from `nix-build -K --check tex.nix` attached.
[diff.nix-build.K.check.tex.nix.txt](https://github.com/NixOS/nixpkgs/files/5494175/diff.nix-build.K.check.tex.nix.txt)
