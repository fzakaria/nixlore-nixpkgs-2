From: "VuiMuich" <VuiMuich@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] citron: init at 0.15.0
Date: Fri, 25 Aug 2023 10:17:52 +0000
Message-ID: <250939.c1693131185@nixpkgs.nixlore.dev>
In-Reply-To: <250939@nixpkgs.nixlore.dev>
References: <250939@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/250939#issuecomment-1693131185
X-GitHub-Login: VuiMuich
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Built and ran binary. Seems to work fine. Nice!

Thanks for the reiew.

As per comment in #251335, I changed `sha256` to `hash` and `cargoSha256` to `cargoHash` as this seems to be preferred.
