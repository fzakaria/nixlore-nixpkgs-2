From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] openssl: Rosetta Stone entry for mips32
Date: Fri, 19 Aug 2022 17:29:49 +0000
Message-ID: <185176.c1220919374@nixpkgs.nixlore.dev>
In-Reply-To: <185176@nixpkgs.nixlore.dev>
References: <185176@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/185176#issuecomment-1220919374
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Ping... we have bootstrap-files for mips32 now (#183487) so this PR (edit: and #170737) is the only thing preventing it from bootstrapping `hello` (fetchurl needs openssl).
