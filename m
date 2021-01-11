From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] lensfun: update lensfun databases
Date: Mon, 11 Jan 2021 07:55:52 +0000
Message-ID: <108991.c757685048@nixpkgs.nixlore.dev>
In-Reply-To: <108991@nixpkgs.nixlore.dev>
References: <108991@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/108991#issuecomment-757685048
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This is a semi-automatic executed nixpkgs-review which does not build all packages (e.g. lumo, tensorflow or pytorch)
If you find some bugs or got suggestions for further things to search or run please reach out to SuperSandro2000 on IRC.

Result of `nixpkgs-review pr 108991` run on x86_64-darwin [1](https://github.com/Mic92/nixpkgs-review)

2 packages marked as broken and skipped:

- gimpPlugins.ufraw
- ufraw

  3 packages failed to build and are new build failures:

- gimp: log https://termbin.com/xk98d <https://termbin.com/xk98d>
- (gimpPlugins.gimp): log was empty
- gimpPlugins.gmic: log was empty

3 packages built:

- darktable
- gegl_0_4 (gnome3.gegl_0_4)
- lensfun
