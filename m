From: "ajs124" <ajs124@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/redis: ensure conf var and conf run dirs exist
Date: Wed, 20 Sep 2023 12:05:34 +0000
Message-ID: <255509.c1727592096@nixpkgs.nixlore.dev>
In-Reply-To: <255509@nixpkgs.nixlore.dev>
References: <255509@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/255509#issuecomment-1727592096
X-GitHub-Login: ajs124
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Shouldn't these be created by `RuntimeDirectory` and `StateDirectory`?
