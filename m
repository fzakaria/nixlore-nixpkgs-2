From: "aanderse" <aanderse@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/40] [WIP] ipfs-cluster: systemd service
Date: Thu, 18 Mar 2021 23:48:16 +0000
Message-ID: <100871.c802393168@nixpkgs.nixlore.dev>
In-Reply-To: <100871@nixpkgs.nixlore.dev>
References: <100871@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/100871#issuecomment-802393168
X-GitHub-Login: aanderse
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@lordcirth I present "exhibit A": [security.acme.acceptTerms](https://search.nixos.org/options?channel=20.09&show=security.acme.acceptTerms&from=0&size=50&sort=relevance&query=security.acme.acceptTerms)... which does **absolutely nothing** at all.

Sometimes we just need the user to acknowledge that a module is implicitly doing something, by explicitly stating such :man_shrugging:
