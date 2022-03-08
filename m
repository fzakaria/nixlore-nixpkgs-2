From: "auroraanna" <auroraanna@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_[PATCH_0/1]_ocaml-ng.ocamlPackages=5F4=5F12.ocaml:_4.12.0_?= =?utf-8?q?=E2=86=92_4.12.1?=
Date: Tue, 08 Mar 2022 17:55:09 +0000
Message-ID: <162857.c1062048649@nixpkgs.nixlore.dev>
In-Reply-To: <162857@nixpkgs.nixlore.dev>
References: <162857@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/162857#issuecomment-1062048649
X-GitHub-Login: auroraanna
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

##### Reviewed points

- [ ] package name fits guidelines
- [ ] package version fits guidelines
- [X] package build on x86_64-linux
- [X] executables tested on x86_64-linux
- [X] all depending packages build

##### Comments

It's `ocaml-ng.ocamlPackages_4_12.ocaml` and not `ocaml-ng.ocamlPackages_4_12_1.ocaml` because this is only a patch, right? So it's safe to disguise 4.12.1 as 4.12.
