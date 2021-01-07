From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] graalvm-ce-20.2.0 -> 20.3.0 + darwin support.
Date: Thu, 07 Jan 2021 15:13:48 +0000
Message-ID: <105815.c756176948@nixpkgs.nixlore.dev>
In-Reply-To: <105815@nixpkgs.nixlore.dev>
References: <105815@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/105815#issuecomment-756176948
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This is a semi-automatic executed nixpkgs-review which does not build all packages (e.g. lumo, tensorflow or pytorch)
If you find some bugs or got suggestions for further things to search or run please reach out to SuperSandro2000 on IRC.

Result of `nixpkgs-review pr 105815` run on x86_64-darwin [1](https://github.com/Mic92/nixpkgs-review)

  3 packages failed to build and are new build failures:

- babashka: log was empty
- clj-kondo: log was empty
- graalvm11-ce: log https://hastebin.com/raw/dukicejubi <https://hastebin.com/raw/dukicejubi>

1 package built:

- graalvm8-ce
