From: "OPNA2608" <OPNA2608@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] pkgs/stdenv/linux: Add powerpc64 bootstrap-files
Date: Mon, 02 Oct 2023 07:37:52 +0000
Message-ID: <255451.c1742534683@nixpkgs.nixlore.dev>
In-Reply-To: <255451@nixpkgs.nixlore.dev>
References: <255451@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/255451#issuecomment-1742534683
X-GitHub-Login: OPNA2608
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Also readd it to make-bootstrap-tools-cross.nix if https://github.com/NixOS/nixpkgs/pull/258476 is merged before this

It was merged before this, so: Rebased on a post-#258476 commit, re-added ppc64 to make-bootstrap-tools-cross.nix.
