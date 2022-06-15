From: "RasmusRendal" <RasmusRendal@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] xxHash: Build with cmake and allow all platforms
Date: Wed, 15 Jun 2022 15:17:12 +0000
Message-ID: <163279.c1156605002@nixpkgs.nixlore.dev>
In-Reply-To: <163279@nixpkgs.nixlore.dev>
References: <163279@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/163279#issuecomment-1156605002
X-GitHub-Login: RasmusRendal
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Fix: [Cyan4973/xxHash#723](https://github.com/Cyan4973/xxHash/pull/723)

We should add this to the list of patches for the derivation, no? While an upstreamed version would be best, it would only be included in the next release, and we're already patching this one anyway.
