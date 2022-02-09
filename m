From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] release.nix: fix packages.json.br for tarball
Date: Wed, 09 Feb 2022 22:42:15 +0000
Message-ID: <158548.c1034272818@nixpkgs.nixlore.dev>
In-Reply-To: <158548@nixpkgs.nixlore.dev>
References: <158548@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/158548#issuecomment-1034272818
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This is turning out to be harder than though. There's a lot of regressions between 2.5.1 and 2.6. Seem to be hitting a new error every bisect
