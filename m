From: "FRidh" <FRidh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] expo-cli: init + implement overrideNodeAttrs
Date: Sat, 29 Aug 2020 06:18:36 +0000
Message-ID: <96509.c683244401@nixpkgs.nixlore.dev>
In-Reply-To: <96509@nixpkgs.nixlore.dev>
References: <96509@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/96509#issuecomment-683244401
X-GitHub-Login: FRidh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Well, I say we should just use that PR. Having those override functions does not preclude having a common override function which I proposed (that could be say `overrideArgs`).
