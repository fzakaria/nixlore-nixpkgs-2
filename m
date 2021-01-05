From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python37Packages.mautrix: 0.8.5 -> 0.8.6
Date: Tue, 05 Jan 2021 01:16:50 +0000
Message-ID: <108353.c754323423@nixpkgs.nixlore.dev>
In-Reply-To: <108353@nixpkgs.nixlore.dev>
References: <108353@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/108353#issuecomment-754323423
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This is a semi-automatic executed nixpkgs-review which does not build all packages (e.g. lumo, tensorflow or pytorch)
If you find some bugs or got suggestions for further things to search or run please reach out to SuperSandro2000 on IRC.

Result of `nixpkgs-review pr 108353` run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  7 packages failed to build and are new build failures:

- mautrix-telegram: log https://hastebin.com/raw/seyonawulo <https://hastebin.com/raw/seyonawulo>
- python37Packages.mautrix: log https://hastebin.com/raw/efikuxowax <https://hastebin.com/raw/efikuxowax>
- (python37Packages.mautrix-appservice): log https://hastebin.com/raw/efikuxowax <https://hastebin.com/raw/efikuxowax>
- python38Packages.mautrix: log https://hastebin.com/raw/idufeyehuc <https://hastebin.com/raw/idufeyehuc>
- (python38Packages.mautrix-appservice): log https://hastebin.com/raw/idufeyehuc <https://hastebin.com/raw/idufeyehuc>
- python39Packages.mautrix: log https://hastebin.com/raw/wamasujeku <https://hastebin.com/raw/wamasujeku>
- (python39Packages.mautrix-appservice): log https://hastebin.com/raw/wamasujeku <https://hastebin.com/raw/wamasujeku>

re-checked manually and everything builds.
