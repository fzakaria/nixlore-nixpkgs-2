From: "pasqui23" <pasqui23@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_Update_request:_jamesdsp_2.5.1_=E2=86=92_2.6.0?=
Date: Wed, 26 Jul 2023 08:52:04 +0000
Message-ID: <244548.c1651260760@nixpkgs.nixlore.dev>
In-Reply-To: <244548@nixpkgs.nixlore.dev>
References: <244548@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/244548#issuecomment-1651260760
X-GitHub-Login: pasqui23
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> ps: is there a way to, in effect, build a single nix file straight from nixpkgs _without pulling all of nixpkgs_?

I usually do `nix-build -A jamesdsp` to build it.
