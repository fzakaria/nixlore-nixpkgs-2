From: "arkivm" <arkivm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] arc_unpacker: Move to catch2 to support aarch64-darwin
Date: Sun, 21 Nov 2021 22:18:22 +0000
Message-ID: <146843.c974907479@nixpkgs.nixlore.dev>
In-Reply-To: <146843@nixpkgs.nixlore.dev>
References: <146843@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/146843#issuecomment-974907479
X-GitHub-Login: arkivm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> ofborg is happy on all platforms (including aarch64-linux)

enabled `doCheck` for aarch64. Works on darwin, haven't tested aarch64-linux. could you please trigger an ofborg build again? @r-burns
