From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] etebase-server: init at 0.7.0
Date: Sun, 17 Jan 2021 15:45:31 +0000
Message-ID: <104003.c761832749@nixpkgs.nixlore.dev>
In-Reply-To: <104003@nixpkgs.nixlore.dev>
References: <104003@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/104003#issuecomment-761832749
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This is a semi-automatic executed nixpkgs-review which does not build all packages (e.g. lumo, tensorflow or pytorch)
If you find some bugs or got suggestions for further things to search or run please reach out to SuperSandro2000 on IRC.

Result of `nixpkgs-review pr 104003` run on x86_64-darwin [1](https://github.com/Mic92/nixpkgs-review)

  4 packages failed to build and are new build failures:

- etebase-server: log was empty
- python37Packages.etebase-server: log was empty
- (python38Packages.etebase-server: log was empty
- ,python39Packages.etebase-server): log was empty

3 packages built:

- python37Packages.drf-nested-routers
- python38Packages.drf-nested-routers
- python39Packages.drf-nested-routers
