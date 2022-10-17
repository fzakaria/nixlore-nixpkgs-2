From: "PedroHLC" <PedroHLC@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] firefox-{,bin-}unwrapped: 105.0.3 -> 106.0; firefox-esr-102-unwrapped: 102.3.0esr -> 102.4.0esr
Date: Mon, 17 Oct 2022 14:35:57 +0000
Message-ID: <196406.c1280963815@nixpkgs.nixlore.dev>
In-Reply-To: <196406@nixpkgs.nixlore.dev>
References: <196406@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/196406#issuecomment-1280963815
X-GitHub-Login: PedroHLC
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 196406` run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  7 packages built:

- adoptopenjdk-icedtea-web
- dropbox
- dropbox-cli
- firefox-esr-unwrapped (firefox-esr-102-unwrapped ,firefoxPackages.firefox-esr-102)
- xulrunner (firefox-unwrapped)
- mate.caja-dropbox
- slimerjs

**EDIT**: LOL, it didn't evaluate `firefoxPackages.firefox`
