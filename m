From: "r-vdp" <r-vdp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: pcloud crashes with SIGSEGV on recent nixpkgs unstable
Date: Sat, 03 Jun 2023 14:58:06 +0000
Message-ID: <226339.c1575004215@nixpkgs.nixlore.dev>
In-Reply-To: <226339@nixpkgs.nixlore.dev>
References: <226339@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/226339#issuecomment-1575004215
X-GitHub-Login: r-vdp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Ah yeah, that should have been `{ lib, pkgs, ... }` indeed.
