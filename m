From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.strictyaml: 1.1.1 -> 1.3.0
Date: Tue, 12 Jan 2021 14:27:25 +0000
Message-ID: <109072.c758692011@nixpkgs.nixlore.dev>
In-Reply-To: <109072@nixpkgs.nixlore.dev>
References: <109072@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/109072#issuecomment-758692011
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This is a semi-automatic executed nixpkgs-review which does not build all packages (e.g. lumo, tensorflow or pytorch)
If you find some bugs or got suggestions for further things to search or run please reach out to SuperSandro2000 on IRC.

Result of `nixpkgs-review pr 109072` run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  1 package failed to build and are new build failure:

- devpi-client: log was empty

4 packages built:

- devpi-server
- python37Packages.strictyaml
- python38Packages.strictyaml
- python39Packages.strictyaml
