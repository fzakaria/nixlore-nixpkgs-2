From: "zx2c4" <zx2c4@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] wireguard-tools: remove dependency on wireguard-go
Date: Mon, 21 Feb 2022 21:33:18 +0000
Message-ID: <160951.r889113943@nixpkgs.nixlore.dev>
In-Reply-To: <160951@nixpkgs.nixlore.dev>
References: <160951@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/160951#pullrequestreview-889113943
X-GitHub-Login: zx2c4
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

In principle this looks fine to me, though I don't know whether wireguard-go still needs to be wrapped in case it is there. I'll let somebody more nix-fluent decide this. But anyway I do like the idea of not needing wireguard-go.

Reviewed-by: zx2c4 <zx2c4@users.noreply.github.com>
