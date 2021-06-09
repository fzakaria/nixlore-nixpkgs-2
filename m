From: "alyssais" <alyssais@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixUnstable: fix cross by disabling documentation
Date: Wed, 09 Jun 2021 13:04:03 +0000
Message-ID: <125772.c857676128@nixpkgs.nixlore.dev>
In-Reply-To: <125772@nixpkgs.nixlore.dev>
References: <125772@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/125772#issuecomment-857676128
X-GitHub-Login: alyssais
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It is possible to catch it, turns out.  It's a Nixpkgs feature, not a Nix one.  I just needed to turn on checkMeta. :)
