From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/matrix-synapse: fix type of `settings.url_preview_url_blacklist`
Date: Thu, 14 Sep 2023 17:51:54 +0000
Message-ID: <255136.c1719893219@nixpkgs.nixlore.dev>
In-Reply-To: <255136@nixpkgs.nixlore.dev>
References: <255136@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/255136#issuecomment-1719893219
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I think I'm fine with nudging our users (through eval errors), that how we handled their intent was wrong and that they have to get up and fix things, so their intent gets properly realized.

I would imagine that only a minority of users is actually manintaing a blacklist (sic!).
