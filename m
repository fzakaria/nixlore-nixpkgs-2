From: "FliegendeWurst" <FliegendeWurst@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Fix for Feh's right-click buffer overflow crash
Date: Thu, 19 Oct 2023 21:17:21 +0000
Message-ID: <259649.c1771718843@nixpkgs.nixlore.dev>
In-Reply-To: <259649@nixpkgs.nixlore.dev>
References: <259649@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/259649#issuecomment-1771718843
X-GitHub-Login: FliegendeWurst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Looks good now, thank you. Please squash your commits (see [here](https://gitready.com/advanced/2009/02/10/squashing-commits-with-rebase.html) if you don't know how).

Result of nixpkgs-review on x86_64-linux: :heavy_check_mark: 
```
9 packages updated:
deco-unstable farge feh multilockscreen python3.10-pywal python3.11-pywal pywal stylish-unstable wpgtk
13 packages built:
deco farge feh feh.doc feh.man multilockscreen pywal pywal.dist python311Packages.pywal python311Packages.pywal.dist stylish wpgtk wpgtk.dist
```
