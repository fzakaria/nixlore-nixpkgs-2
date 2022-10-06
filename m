From: "martinetd" <martinetd@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] bcc: 0.24.0 -> 0.25.0; bpftrace: 0.15.0 -> 0.16.0
Date: Thu, 06 Oct 2022 05:49:44 +0000
Message-ID: <189078.rc988575266@nixpkgs.nixlore.dev>
In-Reply-To: <189078.rc987738297@nixpkgs.nixlore.dev>
References: <189078@nixpkgs.nixlore.dev> <189078.rc987738297@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/189078#discussion_r988575266
X-GitHub-Login: martinetd
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/linux/bpftrace/default.nix b/pkgs/os-specific/linux/bpftrace/default.nix
> @@ -1,4 +1,4 @@
> -{ lib, stdenv, fetchFromGitHub, fetchpatch
> +{ lib, stdenv, fetchFromGitHub,

Thanks, applied!
