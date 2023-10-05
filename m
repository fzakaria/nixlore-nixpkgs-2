From: "Artturin" <Artturin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] structured attrs: prefer `NIX_ATTRS_*_FILE` over `.attrs.*`
Date: Thu, 05 Oct 2023 04:02:32 +0000
Message-ID: <257919.c1747999065@nixpkgs.nixlore.dev>
In-Reply-To: <257919@nixpkgs.nixlore.dev>
References: <257919@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/257919#issuecomment-1747999065
X-GitHub-Login: Artturin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@ofborg build tests.stdenv.structuredAttrsByDefault tests.stdenv.structuredAttrsByDefault.hooks
