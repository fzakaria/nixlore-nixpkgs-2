From: "ajs124" <ajs124@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nss_latest: 3.82 -> 3.83
Date: Sun, 18 Sep 2022 23:33:18 +0000
Message-ID: <191377.c1250410982@nixpkgs.nixlore.dev>
In-Reply-To: <191377@nixpkgs.nixlore.dev>
References: <191377@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/191377#issuecomment-1250410982
X-GitHub-Login: ajs124
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 191377` run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  7 packages built:

- adoptopenjdk-icedtea-web
- firefox-esr-unwrapped (firefox-esr-102-unwrapped ,firefoxPackages.firefox-esr-102)
- xulrunner (firefox-unwrapped)
- librewolf-unwrapped
- nss_latest
- slimerjs
- thunderbird-unwrapped (thunderbirdPackages.thunderbird ,thunderbirdPackages.thunderbird-102)

Can't seem to get a bunch of them to build on aarch64-linux, but that's probably because my machine does not have enough memory.
