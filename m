From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.strictyaml: 1.1.1 -> 1.3.0
Date: Tue, 12 Jan 2021 16:20:58 +0000
Message-ID: <109072.c758769633@nixpkgs.nixlore.dev>
In-Reply-To: <109072@nixpkgs.nixlore.dev>
References: <109072@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/109072#issuecomment-758769633
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This is a semi-automatic executed nixpkgs-review which does not build all packages (e.g. lumo, tensorflow or pytorch)
If you find some bugs or got suggestions for further things to search or run please reach out to SuperSandro2000 on IRC.

Result of `nixpkgs-review pr 109072` run on x86_64-darwin [1](https://github.com/Mic92/nixpkgs-review)

  2 packages failed to build and are new build failures:

- devpi-client: log was empty
- devpi-server: log https://termbin.com/i0f3 <https://termbin.com/i0f3>

3 packages built:

- python37Packages.strictyaml
- python38Packages.strictyaml
- python39Packages.strictyaml
