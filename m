From: "sternenseemann" <sternenseemann@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/16] haskellPackages: update stackage and hackage
Date: Wed, 13 Jul 2022 19:55:40 +0000
Message-ID: <181288.c1183619088@nixpkgs.nixlore.dev>
In-Reply-To: <181288@nixpkgs.nixlore.dev>
References: <181288@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/181288#issuecomment-1183619088
X-GitHub-Login: sternenseemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> @sternenseemann what's the usual procedure here to get it merged? It seems all maintained packages pass.

Wait on scheduled builds, notify maintainers about failures, give them a week to fix them, look for any other notable regressions (seems like at least hadolint atm), update broken list etc.
