From: "ajs124" <ajs124@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [Backport release-22.05] openssl: 3.0.5 -> 3.0.6
Date: Wed, 12 Oct 2022 09:39:52 +0000
Message-ID: <195603.c1275879880@nixpkgs.nixlore.dev>
In-Reply-To: <195603@nixpkgs.nixlore.dev>
References: <195603@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/195603#issuecomment-1275879880
X-GitHub-Login: ajs124
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Ah, the boot fetchurl didn't support `hash` in 22.05 yet, it seems.
