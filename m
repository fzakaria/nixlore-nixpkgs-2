From: "primeos" <primeos@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] llvmPackages_11: 11.0.1 -> 11.1.0
Date: Thu, 18 Feb 2021 12:59:06 +0000
Message-ID: <110631.c781326146@nixpkgs.nixlore.dev>
In-Reply-To: <110631@nixpkgs.nixlore.dev>
References: <110631@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/110631#issuecomment-781326146
X-GitHub-Login: primeos
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> @bobrik Unfortunately this laptop doesn't quite build staging, so I am a bit lost with the rest of the hashes.

It should usually be fine if you test this on e.g. the current `nixos-unstable` channel revision ;)

> I should have them all now.

LGTM as well :) Thanks!

> If you can list the packages I should build I can check if there are more has mismatches.

Good idea. I've just posted my silly script here in case anyone ever needs to verify the hashes again: https://github.com/NixOS/nixpkgs/issues/100725#issuecomment-781323979
