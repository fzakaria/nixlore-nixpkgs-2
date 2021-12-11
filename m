From: "baconpaul" <baconpaul@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Surge-XT: unstable-2021-11-07 -> unstable-2021-12-11
Date: Sat, 11 Dec 2021 12:56:06 +0000
Message-ID: <149487.c991634316@nixpkgs.nixlore.dev>
In-Reply-To: <149487@nixpkgs.nixlore.dev>
References: <149487@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/149487#issuecomment-991634316
X-GitHub-Login: baconpaul
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Kott updated the lv2 branch to 6.1.3 last night. We haven't tested against 6.1.3 but it does include the standalone fix patch.

The standalone is super useful for almost everyone except your use case. Are we sure it crashes on all nixos installs vs just the one test case here?
