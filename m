From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] pkgsMusl.ocamlPackages.ocaml: Disable pie hardening on musl
Date: Sat, 29 May 2021 08:51:21 +0000
Message-ID: <124498.c850798260@nixpkgs.nixlore.dev>
In-Reply-To: <124498@nixpkgs.nixlore.dev>
References: <124498@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/124498#issuecomment-850798260
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I have not understand the issue yet. Is the issue that ocaml build static libraries, which do not work with pie?
