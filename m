From: "erikarvstedt" <erikarvstedt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/paperless: use toShellVars for paperless-manage
Date: Sun, 09 Jul 2023 15:32:11 +0000
Message-ID: <242275.c1627749470@nixpkgs.nixlore.dev>
In-Reply-To: <242275@nixpkgs.nixlore.dev>
References: <242275@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/242275#issuecomment-1627749470
X-GitHub-Login: erikarvstedt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> The hint about using toJSON would be a handy addition though.

Ah, that's what @leona-ya meant. Yes, this should be included. Here's the [version from my fixup](https://github.com/erikarvstedt/nixpkgs/commit/7ada032f667bc0e99045a7f51e37513b89ab3ff4).
