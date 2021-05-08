From: "aszlig" <aszlig@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/tests: move makeWrapper to nativeBuildInputs
Date: Sat, 08 May 2021 15:40:16 +0000
Message-ID: <122204.c835406079@nixpkgs.nixlore.dev>
In-Reply-To: <122204@nixpkgs.nixlore.dev>
References: <122204@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/122204#issuecomment-835406079
X-GitHub-Login: aszlig
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This could be especially useful for ofborg, since IIRC it doesn't run VM tests without a package change with a linked test or when mentioned expliticly.
