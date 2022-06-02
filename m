From: "pennae" <pennae@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/network-interfaces: add networking.interfaces.<name>.ipv[46].routes.type
Date: Thu, 02 Jun 2022 17:58:29 +0000
Message-ID: <175743.c1145153592@nixpkgs.nixlore.dev>
In-Reply-To: <175743@nixpkgs.nixlore.dev>
References: <175743@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/175743#issuecomment-1145153592
X-GitHub-Login: pennae
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

your new `type` option doesn't seem to be used by the networkd setup, maybe a forgotten `git add`?
