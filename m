From: "blaggacao" <blaggacao@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] styx: adapt to upstream derivation, fix build function
Date: Thu, 18 May 2023 20:44:42 +0000
Message-ID: <189123.c1553621856@nixpkgs.nixlore.dev>
In-Reply-To: <189123@nixpkgs.nixlore.dev>
References: <189123@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/189123#issuecomment-1553621856
X-GitHub-Login: blaggacao
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@SuperSandro2000 if you can point me to a recommended way or guidelines on how to include flakes-based projects in `nixpkgs`, I probably could close the delta here from both sides (nixpkgs & styx). The upstream build instructions would be [probably good enough](https://github.com/styx-static/styx/blob/master/src/app/cli.nix), in principle?
