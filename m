From: "RaitoBezarius" <RaitoBezarius@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] listmonk: 2.2.0 -> 2.3.0
Date: Sat, 04 Mar 2023 11:13:17 +0000
Message-ID: <203558.c1454703583@nixpkgs.nixlore.dev>
In-Reply-To: <203558@nixpkgs.nixlore.dev>
References: <203558@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/203558#issuecomment-1454703583
X-GitHub-Login: RaitoBezarius
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I will block this upgrade for now as it contains a panic which will be fixed in the next release.

See https://github.com/knadh/listmonk/commit/a555fd38763b1486e2ad30ce01c7c68f557d7aa5 / https://github.com/knadh/listmonk/issues/1085
