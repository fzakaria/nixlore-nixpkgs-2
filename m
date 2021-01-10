From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] enigma: init at 1.21
Date: Sun, 10 Jan 2021 10:46:19 +0000
Message-ID: <108902.c757454726@nixpkgs.nixlore.dev>
In-Reply-To: <108902@nixpkgs.nixlore.dev>
References: <108902@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/108902#issuecomment-757454726
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This is a semi-automatic executed nixpkgs-review which does not build all packages (e.g. lumo, tensorflow or pytorch)
If you find some bugs or got suggestions for further things to search or run please reach out to SuperSandro2000 on IRC.

Result of `nixpkgs-review pr 108902` run on x86_64-darwin [1](https://github.com/Mic92/nixpkgs-review)

  1 package failed to build and are new build failure:

- enigma: log https://termbin.com/0gxqu <https://termbin.com/0gxqu>

path should be ${gettext}
