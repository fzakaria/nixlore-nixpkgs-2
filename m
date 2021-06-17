From: "Melkor333" <Melkor333@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Vulnerability roundup 102: singularity-3.6.4: 1 advisory [5.5]
Date: Thu, 17 Jun 2021 15:32:28 +0000
Message-ID: <124678.c863340838@nixpkgs.nixlore.dev>
In-Reply-To: <124678@nixpkgs.nixlore.dev>
References: <124678@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/124678#issuecomment-863340838
X-GitHub-Login: Melkor333
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Might be a very simple patch to backport: https://github.com/opencontainers/umoci/commit/d9efc31daf2206f7d3fdb839863cf7a576a2eb57
