From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 000/100] Staging next 2022-03-23
Date: Tue, 05 Apr 2022 13:22:00 +0000
Message-ID: <165406.c1088697601@nixpkgs.nixlore.dev>
In-Reply-To: <165406@nixpkgs.nixlore.dev>
References: <165406@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/165406#issuecomment-1088697601
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

- [x] `coq*` [is blocked](https://hydra.nixos.org/build/172080411) due to older `ocaml` not dealing with glibc-2.34 update.  Maybe ocaml versions are too old anyway?  /cc coq maintainers: @roconnor, @thoughtpolice, @vbgl, @Zimmi48.
